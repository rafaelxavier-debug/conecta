import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:open_filex/open_filex.dart';

class DownloadFile {
	static Future<void> downloadAndOpenFile(String url) async {
		try {
			final Directory docs = await getApplicationDocumentsDirectory();

			final Uri uri = Uri.parse(url);

			final String decodedPath = Uri.decodeFull(uri.path),
				fileName = decodedPath.split('/').last,
				filePath = '${docs.path}/$fileName';

			await Dio().download(url, filePath);
			await OpenFilex.open(filePath);
		} catch (e) {
			if (kDebugMode) {
				print('Error downloading file: $e');
			}
		}
	}
}
