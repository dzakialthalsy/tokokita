import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:tokokita/helpers/user_info.dart';
import 'app_exception.dart';

class Api {
  Future<dynamic> post(dynamic url, dynamic data) async {
    var token = await UserInfo().getToken();
    final headers = <String, String>{};
    if (token != null && token.toString().isNotEmpty) {
      headers[HttpHeaders.authorizationHeader] = "Bearer $token";
    }
    dynamic responseJson;
    try {
      final response = await http.post(
        Uri.parse(url),
        body: data,
        headers: headers,
      );
      responseJson = _returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet connection');
    } on http.ClientException catch (e) {
      if (kIsWeb && e.message.contains('XMLHttpRequest error')) {
        throw FetchDataException(
          'Request diblokir browser (CORS) atau API tidak bisa dijangkau dari Web.',
        );
      }
      throw FetchDataException(e.message);
    }
    return responseJson;
  }

  Future<dynamic> put(dynamic url, dynamic data) async {
    var token = await UserInfo().getToken();
    final headers = <String, String>{};
    headers[HttpHeaders.contentTypeHeader] = 'application/json';
    if (token != null && token.toString().isNotEmpty) {
      headers[HttpHeaders.authorizationHeader] = "Bearer $token";
    }
    dynamic responseJson;
    try {
      final response = await http.put(
        Uri.parse(url),
        body: jsonEncode(data),
        headers: headers,
      );
      responseJson = _returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet connection');
    } on http.ClientException catch (e) {
      if (kIsWeb && e.message.contains('XMLHttpRequest error')) {
        throw FetchDataException(
          'Request diblokir browser (CORS) atau API tidak bisa dijangkau dari Web.',
        );
      }
      throw FetchDataException(e.message);
    }
    return responseJson;
  }

  Future<dynamic> get(dynamic url) async {
    var token = await UserInfo().getToken();
    final headers = <String, String>{};
    if (token != null && token.toString().isNotEmpty) {
      headers[HttpHeaders.authorizationHeader] = "Bearer $token";
    }
    dynamic responseJson;
    try {
      final response = await http.get(
        Uri.parse(url.toString()),
        headers: headers,
      );
      responseJson = _returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet connection');
    } on http.ClientException catch (e) {
      if (kIsWeb && e.message.contains('XMLHttpRequest error')) {
        throw FetchDataException(
          'Request diblokir browser (CORS) atau API tidak bisa dijangkau dari Web.',
        );
      }
      throw FetchDataException(e.message);
    }
    return responseJson;
  }

  Future<dynamic> delete(dynamic url) async {
    var token = await UserInfo().getToken();
    final headers = <String, String>{};
    if (token != null && token.toString().isNotEmpty) {
      headers[HttpHeaders.authorizationHeader] = "Bearer $token";
    }
    dynamic responseJson;
    try {
      final response = await http.delete(
        Uri.parse(url.toString()),
        headers: headers,
      );
      responseJson = _returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet connection');
    } on http.ClientException catch (e) {
      if (kIsWeb && e.message.contains('XMLHttpRequest error')) {
        throw FetchDataException(
          'Request diblokir browser (CORS) atau API tidak bisa dijangkau dari Web.',
        );
      }
      throw FetchDataException(e.message);
    }
    return responseJson;
  }

  dynamic _returnResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
      case 201:
        return response;
      case 400:
        throw BadRequestException(response.body.toString());
      case 401:
      case 403:
        throw UnauthorisedException(response.body.toString());
      case 422:
        throw InvalidInputException(response.body.toString());
      case 500:
      default:
        throw FetchDataException(
          'Error occured while Communication with Server with StatusCode : ${response.statusCode}',
        );
    }
  }
}
