import 'package:equatable/equatable.dart';

enum TransactionType { income, expense }

class TransactionEntity extends Equatable {
  final String id;
  final String uploadId;
  final DateTime transactionDate;
  final String description;
  final double amount;
  final TransactionType type;
  final String category;
  final String? originalLine;

  const TransactionEntity({
    required this.id,
    required this.uploadId,
    required this.transactionDate,
    required this.description,
    required this.amount,
    required this.type,
    required this.category,
    this.originalLine,
  });

  @override
  List<Object?> get props => [
        id,
        uploadId,
        transactionDate,
        description,
        amount,
        type,
        category,
      ];
}
