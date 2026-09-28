import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:credit_card_flag_detector/credit_card_flag_detector.dart';

import 'package:aride/app/config/app_config.dart';

import 'package:aride/core/errors/error_handler.dart';
import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/state/app_state.dart';

import 'package:aride/domain/entities/address.dart';
import 'package:aride/domain/entities/zipcode_address.dart';
import 'package:aride/domain/usecases/credit_card/add_credit_card_pagarme_usecase.dart';
import 'package:aride/domain/usecases/credit_card/save_credit_card_usecase.dart';
import 'package:aride/domain/usecases/get_zipcode_usecase.dart';

class CreditAddCardViewModel extends BaseViewModel {
	final AddCreditCardPagarMeUseCase _addOnPagarMeUseCase;
	final SaveCreditCardUseCase _saveCreditCardUseCase;
	final GetZipCodeUseCase _getZipCodeUseCase;

	final TextEditingController _cardNumberController = TextEditingController();
	TextEditingController get cardNumberController => _cardNumberController;

	final TextEditingController _cardNameController = TextEditingController();
	TextEditingController get cardNameController => _cardNameController;

	final TextEditingController _validityController = TextEditingController();
	TextEditingController get validityController => _validityController;

	final TextEditingController _zipCodeController = TextEditingController();
	TextEditingController get zipCodeController => _zipCodeController;
	
	final TextEditingController _streetController = TextEditingController();
	TextEditingController get streetController => _streetController;

	final TextEditingController _cityController = TextEditingController();
	TextEditingController get cityController => _cityController;

	final TextEditingController _numberController = TextEditingController();
	TextEditingController get numberController => _numberController;

	final TextEditingController _complementController = TextEditingController();
	TextEditingController get complementController => _complementController;

	final TextEditingController _ufController = TextEditingController();
	TextEditingController get ufController => _ufController;

	final TextEditingController _neighborhoodController = TextEditingController();
	TextEditingController get neighborhoodController => _neighborhoodController;
	
	final TextEditingController _cvvController = TextEditingController();
	TextEditingController get cvvController => _cvvController;

	final ReactiveValue<AppState<Unit>> _addCardState =
  		ReactiveValue<AppState<Unit>>(AppState.initial());

	ReactiveValue<AppState<Unit>> get addCardState => _addCardState;

	final ReactiveValue<String> _brand = ReactiveValue<String>('');
	String get brand => _brand.value;

	final ReactiveValue<bool> _useTaxAddress = ReactiveValue<bool>(true);
	bool get useTaxAddress => _useTaxAddress.value;

	final ReactiveValue<AppState<ZipCodeAddress>> _zipCodeState =
		ReactiveValue<AppState<ZipCodeAddress>>(AppState.initial());
	ReactiveValue<AppState<ZipCodeAddress>> get zipCodeState => _zipCodeState;

	Timer? _zipDebounce;
	String _lastZipQueried = '';

	@override
	void dispose() {
		_zipDebounce?.cancel();
		super.dispose();
	}

	void setUseTaxAddress(bool? value) {
		_useTaxAddress.value = value ?? true;
  		notifyListeners();
	}

	CreditAddCardViewModel({
		required AddCreditCardPagarMeUseCase addOnPagarMeUseCase,
		required SaveCreditCardUseCase saveCreditCardUseCase,
		required GetZipCodeUseCase getZipCodeUseCase
	}) : _addOnPagarMeUseCase = addOnPagarMeUseCase,
		_saveCreditCardUseCase = saveCreditCardUseCase,
		_getZipCodeUseCase = getZipCodeUseCase {
		_cardNumberController.addListener(_detectBrand);
		_cardNameController.addListener(notifyListeners);
		_validityController.addListener(notifyListeners);
		_cvvController.addListener(notifyListeners);
		_zipCodeController.addListener(_onZipChanged);
	}

	Future<void> addCreditCard(AppConfig appConfig) async {
		_addCardState.value = AppState.loading();

		try {
			const String kValiditySeparator = '/';
			const int kExpMonthIndex = 0;
			const int kExpYearIndex = 1;
			const String kCountryBR = 'BR';

			final validityParts = _validityController.text.split(kValiditySeparator);

			final name = _cardNameController.text.trim();
			final number = _cardNumberController.text
				.replaceAll(' ', '')
				.replaceAll('-', '')
				.trim();
			final cvv = _cvvController.text.trim();

			final expMonth = validityParts.isNotEmpty
				? validityParts[kExpMonthIndex].trim()
				: '';
			final expYear = validityParts.length > kExpYearIndex
				? validityParts[kExpYearIndex].trim()
				: '';

			final Address? address = useTaxAddress
				? null
				: Address(
					street: _streetController.text.trim(),
					number: _numberController.text.trim(),
					additionalDetails: _complementController.text.trim(),
					zipcode: _zipCodeController.text.trim(),
					neighborhood: _neighborhoodController.text.trim(),
					city: _cityController.text.trim(),
					state: _ufController.text.trim(),
					country: kCountryBR,
				);

			final pagarMeResult = await _addOnPagarMeUseCase.run(
				AddCreditCardOnPagarMeParams(
					appId: appConfig.pagarMeAppId,
					number: number,
					holderName: name,
					expMonth: expMonth,
					expYear: expYear,
					cvv: cvv,
				),
			);

			final Either<Failure, Unit> finalResult = await pagarMeResult.fold(
				(failure) => Left(failure),
				(added) => _saveCreditCardUseCase.run(
					SaveCreditCardParams(
						cardToken: added.id,
						address: address,
					),
				),
			);

			finalResult.fold(
				(failure) => _addCardState.value = AppState.error(failure),
				(_) => _addCardState.value = AppState.success(unit),
			);
		} catch (error) {
			_addCardState.value = AppState.error(ErrorHandler.handle(error));
		}
	}

	void _detectBrand() {
		final String number = _cardNumberController.text
			.replaceAll(' ', '')
			.replaceAll('-', '');

		final List<CreditCardFlag> flags = CreditCardFlagDetector.detectCCType(number);

		if (flags.isEmpty) {
			_brand.value = '';
		} else {
			_brand.value = flags.first.name;
		}

		notifyListeners();
	}

	String get brandAsset {
		final String brandName = brand.toLowerCase().trim();

		if (brandName.contains('visa')) return 'assets/credit_card/visa.png';
		if (brandName.contains('master')) return 'assets/credit_card/mastercard.png';

		return 'assets/credit_card/visa.png';
	}

	void _onZipChanged() {
		if (useTaxAddress) return;

		_zipDebounce?.cancel();
		_zipDebounce = Timer(const Duration(milliseconds: 450), _tryLookupZipcode);
	}

	void _tryLookupZipcode() {
		final String zipDigits = _zipCodeController.text.replaceAll(RegExp(r'[^0-9]'), '');

		if (zipDigits.length != 8) return;
		if (_lastZipQueried == zipDigits) return;

		_lastZipQueried = zipDigits;
		lookupZipCode(zipDigits);
	}

	Future<void> lookupZipCode(String zipcode) async {
		_zipCodeState.value = AppState.loading();

		final result = await _getZipCodeUseCase.run(GetZipCodeParams(zipcode: zipcode));

		result.fold(
			(failure) {
				_zipCodeState.value = AppState.error(failure);
			},
			(address) {
				_zipCodeState.value = AppState.success(address);

				_streetController.text = address.street;
				_neighborhoodController.text = address.neighborhood;
				_cityController.text = address.city;
				_ufController.text = address.state;
			},
		);
	}
}
