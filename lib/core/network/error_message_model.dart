import 'package:equatable/equatable.dart';

class ErrorMessageModel extends Equatable {
  final int statusCode;
  final String statusMessage;
  final bool? success; //edit later if needed

  const ErrorMessageModel({
    required this.statusCode,
    required this.statusMessage,
    this.success,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'statusCode': statusCode,
      'statusMessage': statusMessage,
      'success': success,
    };
  }

  factory ErrorMessageModel.fromMap(Map<String, dynamic> map) {
    return ErrorMessageModel(
      statusCode: map['status_code'] as int,
      statusMessage: map['status_message'] as String,
      success: map['success'] ?? false, //edit later if needed
    );
  }

  @override
  List<Object?> get props => [statusCode, statusMessage, success];
}
