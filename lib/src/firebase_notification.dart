import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:googleapis_auth/auth_io.dart';

Future<void> sendFcmNotification({
  String? title,
  String? body,
  String? token,
  String? topicPath,
  bool? sendToTopic,
  Map<String, dynamic>? serviceAccountJson,
  Map<String, String>? data,
  bool? isDebug,
}) async {
  if (isDebug == true) {
    debugPrint('🔐 Starting Firebase V1 FCM Notification Process...');
    debugPrint('title: $title');
    debugPrint('body: $body');
    debugPrint('token: $token');
    debugPrint('topicPath: ${topicPath ?? 'No topic provided'}');
    debugPrint('sendToTopic: $sendToTopic');
    debugPrint('serviceAccountJson: $serviceAccountJson');
    debugPrint('data: $data');
    debugPrint('isDebug: $isDebug');
  }

  // Parameter Validation
  if (serviceAccountJson == null || serviceAccountJson.isEmpty) {
    throw ArgumentError('serviceAccountJson cannot be null or empty.');
  }
  if (sendToTopic == true && (topicPath == null || topicPath.isEmpty)) {
    throw ArgumentError('topicPath is required when sendToTopic is true.');
  }
  if (sendToTopic != true && (token == null || token.isEmpty)) {
    throw ArgumentError('token is required when sending to a single device.');
  }

  final credentials = ServiceAccountCredentials.fromJson(serviceAccountJson);
  final projectId = serviceAccountJson['project_id'];

  if (projectId == null || projectId.toString().isEmpty) {
    throw ArgumentError('project_id must be specified in the serviceAccountJson.');
  }

  final scopes = [
    'https://www.googleapis.com/auth/cloud-platform',
    'https://www.googleapis.com/auth/firebase.messaging',
  ];

  if (isDebug == true) {
    debugPrint('🔑 Fetching OAuth2 access token...');
  }

  final authClient = await clientViaServiceAccount(credentials, scopes);

  try {
    final accessToken = authClient.credentials.accessToken.data;
    if (isDebug == true) {
      debugPrint('✅ Access Token Received');
    }

    final String fcmUrl =
        'https://fcm.googleapis.com/v1/projects/$projectId/messages:send';

    final Map<String, dynamic> messageData = {
      "notification": {"title": title, "body": body},
    };

    if (data != null) {
      messageData["data"] = data;
    } else {
      messageData["data"] = {
        "type": "chat",
        "chatType": "seller",
        "extraInfo": "You have a new message from the seller",
      };
    }

    if (sendToTopic == true) {
      messageData["topic"] = topicPath;
    } else {
      messageData["token"] = token ?? "";
    }

    final payload = {"message": messageData};

    final response = await authClient.post(
      Uri.parse(fcmUrl),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $accessToken',
      },
      body: jsonEncode(payload),
    );

    if (isDebug == true) {
      debugPrint('📬 Response Status: ${response.statusCode}');
      debugPrint('📨 Response Body: ${response.body}');
    }
  } finally {
    authClient.close(); // Prevent resource leaks by closing the client
  }
}
