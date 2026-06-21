import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';

String firebaseAuthErrorMessage(FirebaseAuthException error) {
  switch (error.code) {
    case 'invalid-email':
      return 'E-mail inválido.';
    case 'user-disabled':
      return 'Esta conta foi desativada.';
    case 'user-not-found':
      return 'Usuário não encontrado.';
    case 'wrong-password':
      return 'Senha incorreta.';
    case 'invalid-credential':
      return 'E-mail ou senha incorretos.';
    case 'email-already-in-use':
      return 'Este e-mail já está cadastrado.';
    case 'weak-password':
      return 'A senha deve ter pelo menos 6 caracteres.';
    case 'operation-not-allowed':
      return 'Operação não permitida.';
    case 'network-request-failed':
      return 'Falha de conexão. Verifique sua internet.';
    case 'configuration-not-found':
      return 'Autenticação não configurada no Firebase. Ative E-mail/Senha no console.';
    case 'internal-error':
      if (error.message?.contains('CONFIGURATION_NOT_FOUND') ?? false) {
        return 'Autenticação não configurada no Firebase. Ative E-mail/Senha no console.';
      }
      return 'Erro interno do Firebase. Tente novamente.';
    default:
      return 'Não foi possível concluir a operação. Tente novamente.';
  }
}

String firebaseErrorMessage(Object error) {
  if (error is FirebaseAuthException) {
    return firebaseAuthErrorMessage(error);
  }
  if (error is FirebaseException) {
    switch (error.code) {
      case 'permission-denied':
        return 'Sem permissão no Firestore. Publique as regras de segurança.';
      case 'unauthenticated':
        return 'Faça login para salvar tarefas.';
      case 'unavailable':
        return 'Firestore indisponível. Tente novamente.';
      default:
        return 'Erro do Firebase: ${error.message ?? error.code}';
    }
  }
  return 'Ocorreu um erro inesperado. Tente novamente.';
}
