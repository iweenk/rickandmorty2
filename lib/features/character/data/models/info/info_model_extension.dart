import 'info_model.dart';

extension InfoModelExtension on InfoModel {
  bool get hasNext => next != null && next!.isNotEmpty;

  bool get hasPrev => prev != null && prev!.isNotEmpty;

  int? get nextPage {
    if (next == null) return null;
    try {
      final uri = Uri.parse(next!);
      final pageParam = uri.queryParameters['page'];
      return pageParam != null ? int.tryParse(pageParam) : null;
    } catch (_) {
      return null;
    }
  }

  int? get prevPage {
    if (prev == null) return null;
    try {
      final uri = Uri.parse(prev!);
      final pageParam = uri.queryParameters['page'];
      return pageParam != null ? int.tryParse(pageParam) : null;
    } catch (_) {
      return null;
    }
  }
}