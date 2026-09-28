import 'package:aride/data/models/request/disable_anchor_request.dart';
import 'package:aride/data/models/request/enable_anchor_request.dart';

abstract class RuleRepository {
	Future<bool> enableAnchor(EnableAnchorRequest request);
	Future<bool> disableAnchor(DisableAnchorRequest request);
}
