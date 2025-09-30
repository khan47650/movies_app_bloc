

class AppExceptions implements Exception{
  final _message;
  final _prefix;

  AppExceptions([this._message,this._prefix]);

  @override
  String toString() {
    return'$_message$_prefix';
  }
}

class NoInternetExceptions extends AppExceptions{
  NoInternetExceptions([String? message]):super(message,"Not Internet");
}

class RequestTimeOutException extends AppExceptions{
  RequestTimeOutException([String? message]):super(message,"Request Failed");
}
class BadRequestException extends AppExceptions{
  BadRequestException([String? message]):super(message,"Bad Request Exception");
}
