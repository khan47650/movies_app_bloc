import 'package:movies_bloc_flutter/utils/app_enums.dart';

class ApiResponse<T> {
  final AppStatus? statuses;
  final T? data;
  final String? message;

  const ApiResponse(this.statuses, this.data, this.message);

  const ApiResponse.initial()
      : statuses = AppStatus.INITIAL,
        data = null,
        message = null;

  const ApiResponse.loading()
      : statuses = AppStatus.LOADING,
        data = null,
        message = null;

  const ApiResponse.completed(this.data)
      : statuses = AppStatus.SUCCESS,
        message = null;

  const ApiResponse.error(this.message)
      : statuses = AppStatus.FAILURE,
        data = null;

  @override
  String toString() {
    return "Status : $statuses \n Message : $message \n Data : $data";
  }
}
