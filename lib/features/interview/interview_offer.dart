import 'package:dio/dio.dart';

import 'package:safini/core/utils/constants/api_const.dart';

/// The day-3 interview offer: a month of Safini Pro (a month more when the
/// family has it) for a 5-minute WhatsApp call with the team.
///
/// The server decides who sees it and when (safini-api `interview_offer`):
/// asking on launch is also what makes this parent eligible for the day-3
/// push, because it proves this build has the form.
class InterviewOffer {
  const InterviewOffer({
    this.show = false,
    this.submitted = false,
    this.hasPro = false,
    this.name,
  });

  /// Open the form now, once.
  final bool show;

  /// A number is already in; the form only says thanks.
  final bool submitted;

  /// Words it as a month more instead of a free month.
  final bool hasPro;
  final String? name;

  factory InterviewOffer.fromJson(Map<String, dynamic> json) {
    final name = '${json['name'] ?? ''}'.trim();
    return InterviewOffer(
      show: json['show'] == true,
      submitted: json['submitted'] == true,
      hasPro: json['has_pro'] == true,
      name: name.isEmpty ? null : name,
    );
  }
}

/// Why a number was not saved.
enum InterviewSendError { badNumber, network }

class InterviewOfferService {
  const InterviewOfferService(this._dio);

  final Dio _dio;

  Future<InterviewOffer> fetch() async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiConst.interviewOffer,
    );
    return InterviewOffer.fromJson(response.data ?? const {});
  }

  /// Null when saved.
  Future<InterviewSendError?> submit(String whatsapp) async {
    try {
      await _dio.post<Map<String, dynamic>>(
        ApiConst.interviewLead,
        data: {'whatsapp': whatsapp.trim()},
      );
      return null;
    } on DioException catch (error) {
      final status = error.response?.statusCode;
      return status == 400 || status == 422
          ? InterviewSendError.badNumber
          : InterviewSendError.network;
    }
  }

  Future<void> dismiss() async {
    try {
      await _dio.post<Map<String, dynamic>>(ApiConst.interviewOfferDismiss);
    } catch (_) {}
  }
}
