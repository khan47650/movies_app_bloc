import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:movies_bloc_flutter/data/exceptions/app_exceptions.dart';
import 'package:movies_bloc_flutter/data/networks/base_api_services.dart';
import 'package:movies_bloc_flutter/models/movies_model.dart';
import 'package:movies_bloc_flutter/utils/app_urls.dart';

class NetworkServices extends BaseApiServices {
  @override
  Future postApi(MoviesModel moviesModel) async {
    try {
      var uri = Uri.parse(AppUrls.baseUrl + AppUrls.movies);

      var request = http.MultipartRequest("POST", uri);
      request.fields['title'] = moviesModel.title;
      request.fields['description'] = moviesModel.description;
      request.fields['category'] = moviesModel.category;
      if (moviesModel.image.isNotEmpty) {
        request.files.add(await http.MultipartFile.fromPath("image", moviesModel.image,));
      }

      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);

      print("Raw Response Body: ${response.body}");
      print("Status Code: ${response.statusCode}");

      return _returnJsonResponse(response);
    } on SocketException {
      throw NoInternetExceptions();
    } on RequestTimeOutException {
      throw RequestTimeOutException();
    }
  }


  @override
  Future getApi()async {
    dynamic jsonResponse;
    try{
      dynamic response=await http.get(Uri.parse(AppUrls.baseUrl+AppUrls.movies),
        headers: {
          "Accept": "application/json",
        }
      );

      print("Raw Response Body: ${response.body}");
      print("Status Code: ${response.statusCode}");
      jsonResponse=_returnJsonResponse(response);
      return jsonResponse;


    }on SocketException {
      throw NoInternetExceptions();
    } on RequestTimeOutException {
      throw RequestTimeOutException();
    }

  }

  @override
  Future deleteApi(String id)async {
    dynamic jsonResponse;
    try{
      final response=await http.delete(Uri.parse(AppUrls.baseUrl+AppUrls.deleteMovie(id)),
          headers: {
            "Accept": "application/json",
          }
      );
      print("Raw Response Body: ${response.body}");
      print("Status Code: ${response.statusCode}");
      jsonResponse=_returnJsonResponse(response);
      return jsonResponse;
    }on SocketException{
      throw NoInternetExceptions();
    }on BadRequestException{
      throw BadRequestException();
    }
  }
  @override
  Future putApi(MoviesModel moviesModel)async {
   try{
     var uri = Uri.parse(AppUrls.baseUrl + AppUrls.updateMovie(moviesModel.id));

     var request = http.MultipartRequest("PUT", uri);
     request.fields['title'] = moviesModel.title;
     request.fields['description'] = moviesModel.description;
     request.fields['category'] = moviesModel.category;
     if (moviesModel.image.isNotEmpty && File(moviesModel.image).existsSync()) {
       request.files.add(await http.MultipartFile.fromPath("image", moviesModel.image,));
     }

     var streamedResponse = await request.send();
     var response = await http.Response.fromStream(streamedResponse);

     print("Raw Response Body: ${response.body}");
     print("Status Code: ${response.statusCode}");

     return _returnJsonResponse(response);

   }on SocketException{
     throw NoInternetExceptions();
   }on BadRequestException{
     throw BadRequestException();
   }
  }

  dynamic _returnJsonResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
        if (response.body.isEmpty) return null;
        final decoded = jsonDecode(response.body);
        if (decoded is List) {
          return decoded;
        } else if (decoded is Map<String, dynamic>) {
          return decoded;
        } else {
          throw Exception("Unexpected response format");
        }
      case 400:
        return jsonDecode(response.body);
      case 500:
        throw BadRequestException();
      default:
        throw Exception("Error occurred: ${response.statusCode}");
    }
  }



}
