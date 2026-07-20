/// ⚠️ Base Failure Class
abstract class Failure {
  final String message;
  final String? code;

  const Failure(this.message, {this.code});

  @override
  String toString() => message;
}

/// 🌐 Server Failure
class ServerFailure extends Failure {
  const ServerFailure(super.message, {super.code});
}

/// 📡 Network Failure
class NetworkFailure extends Failure {
  const NetworkFailure(super.message, {super.code});
}

/// 💾 Cache Failure
class CacheFailure extends Failure {
  const CacheFailure(super.message, {super.code});
}

/// 🔐 Auth Failure
class AuthFailure extends Failure {
  const AuthFailure(super.message, {super.code});

  factory AuthFailure.fromFirebaseCode(String code) {
    switch (code) {
      case 'user-not-found':
        return const AuthFailure('المستخدم غير موجود');
      case 'wrong-password':
        return const AuthFailure('كلمة المرور غير صحيحة');
      case 'email-already-in-use':
        return const AuthFailure('البريد الإلكتروني مستخدم بالفعل');
      case 'invalid-email':
        return const AuthFailure('بريد إلكتروني غير صالح');
      case 'weak-password':
        return const AuthFailure('كلمة المرور ضعيفة');
      case 'user-disabled':
        return const AuthFailure('الحساب معطل');
      default:
        return const AuthFailure('حدث خطأ في المصادقة');
    }
  }
}

/// 🚫 Permission Failure
class PermissionFailure extends Failure {
  const PermissionFailure(super.message, {super.code});
}

/// ❌ Validation Failure
class ValidationFailure extends Failure {
  const ValidationFailure(super.message, {super.code});
}
