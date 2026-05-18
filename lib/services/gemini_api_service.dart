import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

import '../constants.dart';

class GeminiApiService {
  static Future<String> chat(String prompt) async {
    final response = await http.post(
      Uri.parse('${AppConstants.baseUrl}/chat'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'prompt': prompt}),
    );

    final bodyText = utf8.decode(response.bodyBytes);

    if (response.statusCode == 200) {
      final data = jsonDecode(bodyText) as Map<String, dynamic>;
      return data['reply'] as String? ?? '응답이 비어 있습니다.';
    }

    throw Exception(_extractErrorMessage(bodyText, response.statusCode));
  }

  static Future<String> analyzeImage(
      XFile image, {
        String prompt = '이 이미지를 한국어로 자세히 설명해주세요.',
      }) async {
    final request = http.MultipartRequest(
      'POST',
      Uri.parse('${AppConstants.baseUrl}/analyze-image'),
    );

    request.fields['prompt'] = prompt;
    request.files.add(
      await http.MultipartFile.fromPath('image', image.path),
    );

    final streamed = await request.send();
    final bodyText = await _readStreamedResponse(streamed);

    if (streamed.statusCode == 200) {
      final data = jsonDecode(bodyText) as Map<String, dynamic>;
      return data['description'] as String? ?? '이미지 설명이 비어 있습니다.';
    }

    throw Exception(_extractErrorMessage(bodyText, streamed.statusCode));
  }

  static Future<String> multimodal(XFile image, String question) async {
    final request = http.MultipartRequest(
      'POST',
      Uri.parse('${AppConstants.baseUrl}/multimodal'),
    );

    request.fields['question'] = question;
    request.files.add(
      await http.MultipartFile.fromPath('image', image.path),
    );

    final streamed = await request.send();
    final bodyText = await _readStreamedResponse(streamed);

    if (streamed.statusCode == 200) {
      final data = jsonDecode(bodyText) as Map<String, dynamic>;
      return data['answer'] as String? ?? '답변이 비어 있습니다.';
    }

    throw Exception(_extractErrorMessage(bodyText, streamed.statusCode));
  }

  static Future<String> _readStreamedResponse(
      http.StreamedResponse response,
      ) async {
    final bytes = await response.stream.toBytes();
    return utf8.decode(bytes);
  }

  static String _extractErrorMessage(String bodyText, int statusCode) {
    try {
      final data = jsonDecode(bodyText) as Map<String, dynamic>;
      final message = data['message'];
      if (message is String && message.isNotEmpty) {
        return message;
      }
    } catch (_) {
      // JSON 에러 응답이 아닐 수 있으므로 상태코드만 보여준다.
    }

    return '요청 실패: HTTP $statusCode';
  }
}