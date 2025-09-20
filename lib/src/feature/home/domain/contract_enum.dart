import 'package:flutter/material.dart';

enum ContactType {
  family,
  friend,
  work;

  String get name {
    switch (this) {
      case ContactType.family:
        return "Nguyễn Văn A";
      case ContactType.friend:
        return "Trần Thị B";
      case ContactType.work:
        return "Phạm Văn C";
    }
  }

  String get phone {
    switch (this) {
      case ContactType.family:
        return "0901234567";
      case ContactType.friend:
        return "0912345678";
      case ContactType.work:
        return "0987654321";
    }
  }

  String get email {
    switch (this) {
      case ContactType.family:
        return "a.family@example.com";
      case ContactType.friend:
        return "b.friend@example.com";
      case ContactType.work:
        return "c.work@example.com";
    }
  }

  String get createdAt {
    switch (this) {
      case ContactType.family:
        return "2025-09-19";
      case ContactType.friend:
        return "2025-09-15";
      case ContactType.work:
        return "2025-08-10";
    }
  }

  Color get color {
    switch (this) {
      case ContactType.family:
        return Colors.blue;
      case ContactType.friend:
        return Colors.green;
      case ContactType.work:
        return Colors.orange;
    }
  }
}
