import 'package:evently2/core/utils/firebase_utils.dart';
import 'package:evently2/l10n/app_localizations.dart';
import 'package:evently2/features/providers/events_provider.dart';

String authErrorText(AppLocalizations l10n, AuthErrorCode code) {
  switch (code) {
    case AuthErrorCode.wrongCredentials:
      return l10n.authWrongCredentials;
    case AuthErrorCode.invalidEmail:
      return l10n.authInvalidEmail;
    case AuthErrorCode.emailInUse:
      return l10n.authEmailInUse;
    case AuthErrorCode.weakPassword:
      return l10n.authWeakPassword;
    case AuthErrorCode.userDisabled:
      return l10n.authUserDisabled;
    case AuthErrorCode.tooManyRequests:
      return l10n.authTooManyRequests;
    case AuthErrorCode.network:
      return l10n.authNetwork;
    case AuthErrorCode.notAllowed:
      return l10n.authNotAllowed;
    case AuthErrorCode.unknown:
      return l10n.somethingWentWrong;
  }
}

String eventsErrorText(AppLocalizations l10n, EventsErrorCode code) {
  switch (code) {
    case EventsErrorCode.couldNotLoad:
      return l10n.couldNotLoadEvents;
    case EventsErrorCode.couldNotSave:
      return l10n.couldNotSaveChanges;
  }
}
