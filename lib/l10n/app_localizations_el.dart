// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Modern Greek (`el`).
class AppLocalizationsEl extends AppLocalizations {
  AppLocalizationsEl([String locale = 'el']) : super(locale);

  @override
  String get onboardingSkip => 'Παράλειψη';

  @override
  String get onboardingNext => 'Επόμενο';

  @override
  String get onboardingStart => 'Πάμε!';

  @override
  String get onboarding1Title => 'Σκάκι με δόντια';

  @override
  String get onboarding1Body =>
      'Παίξε με τον Ασβό (τον υπολογιστή) ή με δύο παίκτες σε μία συσκευή – επίπεδα από πάνω ή σε προβολή τραπεζιού.';

  @override
  String get onboarding2Title => 'Από συσκευή σε συσκευή';

  @override
  String get onboarding2Body =>
      'Η online παρτίδα και το ιδιωτικό δωμάτιο λειτουργούν απευθείας μεταξύ δύο συσκευών (WebRTC, κρυπτογράφηση από άκρο σε άκρο) – χωρίς διακομιστή, χωρίς λογαριασμό. Ανταλλάσσετε έναν κωδικό και επιβεβαιώνετε έναν σύντομο κωδικό ασφαλείας. Μετά οι κινήσεις, τα μηνύματα, οι εικόνες, τα PDF, ο ήχος και τα βίντεο πηγαίνουν μόνο ανάμεσα σε εσάς τους δύο.';

  @override
  String get onboarding3Title => 'Μυστικό μήνυμα στην παρτίδα';

  @override
  String get onboarding3Body =>
      'Ένα μήνυμα μπορεί, με έναν κωδικό πρόσβασης, να γίνει μια εντελώς κανονική παρτίδα σκάκι – οι κινήσεις είναι το μήνυμα. Ούτε αυτό είναι messenger: πρέπει να δώσεις μόνος σου τη σειρά κινήσεων.';

  @override
  String get appTitle => 'Honey Badger Chess';

  @override
  String get sideWhite => 'Λευκά';

  @override
  String get sideBlack => 'Μαύρα';

  @override
  String get newGame => 'Νέα παρτίδα';

  @override
  String get backToMenu => 'Πίσω στο μενού';

  @override
  String get gameOverTitle => 'Τέλος παρτίδας';

  @override
  String checkmateWins(String winner) {
    return 'Ματ! Κερδίζουν τα $winner.';
  }

  @override
  String get resultStalemate => 'Πατ – ισοπαλία.';

  @override
  String get resultThreefold => 'Ισοπαλία λόγω τριπλής επανάληψης θέσης.';

  @override
  String get resultInsufficientMaterial => 'Ισοπαλία – ανεπαρκές υλικό.';

  @override
  String get resultDraw => 'Ισοπαλία.';

  @override
  String get statusCheckmate => 'Ματ';

  @override
  String get statusDraw => 'Ισοπαλία';

  @override
  String get statusComputerThinking => 'Ο υπολογιστής σκέφτεται …';

  @override
  String statusToMove(String side) {
    return 'Παίζουν τα $side';
  }

  @override
  String statusToMoveCheck(String side) {
    return 'Παίζουν τα $side  –  σαχ!';
  }

  @override
  String get boardViewTop => 'Προβολή από πάνω';

  @override
  String get boardViewTable => 'Προβολή τραπεζιού';

  @override
  String get undoMove => 'Αναίρεση κίνησης';

  @override
  String get difficulty => 'Δυσκολία';

  @override
  String get difficultyEasy => 'Εύκολο';

  @override
  String get difficultyMedium => 'Μέτριο';

  @override
  String get difficultyHard => 'Δύσκολο';

  @override
  String gameYouPlayWhite(String level) {
    return 'Παίζεις με τα Λευκά (κάτω) · Επίπεδο: $level';
  }

  @override
  String get gameLocalTwoPlayer => 'Τοπική παρτίδα δύο παικτών';

  @override
  String pieceWhite(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'λευκός βασιλιάς',
      'queen': 'λευκή βασίλισσα',
      'rook': 'λευκός πύργος',
      'bishop': 'λευκός αξιωματικός',
      'knight': 'λευκός ίππος',
      'pawn': 'λευκό πιόνι',
      'other': 'λευκό κομμάτι',
    });
    return '$_temp0';
  }

  @override
  String pieceBlack(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'μαύρος βασιλιάς',
      'queen': 'μαύρη βασίλισσα',
      'rook': 'μαύρος πύργος',
      'bishop': 'μαύρος αξιωματικός',
      'knight': 'μαύρος ίππος',
      'pawn': 'μαύρο πιόνι',
      'other': 'μαύρο κομμάτι',
    });
    return '$_temp0';
  }

  @override
  String get squareEmpty => 'κενό';

  @override
  String get squareSelected => 'επιλεγμένο';

  @override
  String get squareMovePossible => 'δυνατή κίνηση';

  @override
  String get squareCapturePossible => 'δυνατή αιχμαλωσία';

  @override
  String get squareLastMove => 'τελευταία κίνηση';

  @override
  String get listSeparator => ', ';

  @override
  String get boardRotateLeft => 'Περιστροφή σκακιέρας αριστερά';

  @override
  String get boardRotateReset => 'Ίσιωμα σκακιέρας';

  @override
  String get boardRotateRight => 'Περιστροφή σκακιέρας δεξιά';

  @override
  String get cipherTitle => 'Μυστικό μήνυμα';

  @override
  String get cipherHelpTooltip => 'Τι είναι αυτό;';

  @override
  String get cipherTabEncode => 'Κρυπτογράφηση';

  @override
  String get cipherTabDecode => 'Αποκρυπτογρ.';

  @override
  String get cipherHelpTitle => 'Οι κινήσεις είναι το μήνυμα';

  @override
  String get cipherHelpBody1 =>
      'Αυτό δεν είναι messenger. Δεν υπάρχουν διακομιστές, παράδοση ή επαφές – μόνο μια σειρά κινήσεων που αντιγράφεις μόνος σου και τη φέρνεις με κάποιον τρόπο στον άλλον (chat, email, ένα χαρτάκι, ό,τι θέλεις). Όποιος βλέπει τις κινήσεις χωρίς να ξέρει τον κωδικό πρόσβασης, βλέπει μόνο μια συνηθισμένη παρτίδα σκάκι.';

  @override
  String get cipherHelpBody2 =>
      'Τα σύντομα μηνύματα (περίπου έως ~200 χαρακτήρες) είναι τα πιο αξιόπιστα – στα μεγαλύτερα, η τυχαία διαδρομή στη σκακιέρα μπορεί να τελειώσει νωρίς σε ματ/πατ και τότε επαναλαμβάνεται αυτόματα.';

  @override
  String get cipherHelpWarning =>
      'Χαμένος κωδικός = χαμένο μήνυμα για πάντα. Δεν υπάρχει ανάκτηση ούτε επιλογή «Ξέχασα τον κωδικό».';

  @override
  String cipherPasswordTooShort(int min) {
    return 'Ο κωδικός πρόσβασης είναι πολύ σύντομος (τουλάχιστον $min χαρακτήρες).';
  }

  @override
  String get cipherMovesCopied => 'Οι κινήσεις αντιγράφηκαν';

  @override
  String get cipherEncodeIntro =>
      'Κρυπτογράφησε κείμενο με κωδικό πρόσβασης – το αποτέλεσμα μοιάζει με μια συνηθισμένη παρτίδα σκάκι. Τα σύντομα μηνύματα (περίπου έως ~200 χαρακτήρες) λειτουργούν πιο αξιόπιστα: στα μεγαλύτερα, η τυχαία διαδρομή στη σκακιέρα μπορεί να τελειώσει νωρίς σε ματ/πατ.';

  @override
  String get cipherMessageLabel => 'Μήνυμα';

  @override
  String get passwordLabel => 'Κωδικός πρόσβασης';

  @override
  String get cipherEncodeButton => 'Κρυπτογράφηση ως παρτίδα σκάκι';

  @override
  String cipherHalfMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ημικινήσεις',
      one: '$count ημικίνηση',
    );
    return '$_temp0';
  }

  @override
  String get cipherCopyMoves => 'Αντιγραφή κινήσεων';

  @override
  String get cipherPlayback => 'Αναπαραγωγή:';

  @override
  String cipherLengthOk(int length) {
    return '$length χαρακτήρες – εντός του αξιόπιστου εύρους.';
  }

  @override
  String cipherLengthRisky(int length) {
    return '$length χαρακτήρες – μπορεί να λειτουργήσει, οι επαναλήψεις γίνονται πιθανότερες.';
  }

  @override
  String cipherLengthTooLong(int length) {
    return '$length χαρακτήρες – πολύ πάνω από το προτεινόμενο εύρος.';
  }

  @override
  String get cipherNoValidMoves => 'Δεν βρέθηκαν έγκυρες κινήσεις στην είσοδο.';

  @override
  String get cipherDecodeIntro =>
      'Επικόλλησε τις κινήσεις (από την καρτέλα Κρυπτογράφηση) και τον κωδικό πρόσβασης για να πάρεις πίσω το μήνυμα.';

  @override
  String get cipherPasteMovesLabel => 'Επικόλληση κινήσεων';

  @override
  String get cipherDecodeButton => 'Αποκρυπτογράφηση μηνύματος';

  @override
  String get cipherDecodedMessage => 'Αποκρυπτογραφημένο μήνυμα:';

  @override
  String cipherMoveCounter(int ply, int total) {
    return 'Κίνηση $ply / $total';
  }

  @override
  String get cipherPause => 'Παύση';

  @override
  String get cipherPlay => 'Αναπαραγωγή';

  @override
  String get cipherStopReset => 'Διακοπή & επαναφορά';

  @override
  String get cipherSpeedFast => 'Γρήγορα';

  @override
  String get cipherSpeedNormal => 'Κανονικά';

  @override
  String cipherErrorTooLong(int limit) {
    return 'Το μήνυμα είναι πολύ μεγάλο για την οπτική κρυπτογράφηση (όριο: $limit ημικινήσεις). Χρησιμοποίησε συντομότερο μήνυμα ή συντομότερο κωδικό πρόσβασης.';
  }

  @override
  String get cipherErrorTerminal =>
      'Η κρυπτογράφηση έφτασε σε τελική θέση (ματ/πατ) στη μέση της κωδικοποίησης. Άλλαξε το μήνυμα ή τον κωδικό πρόσβασης.';

  @override
  String cipherErrorInvalidMove(String move) {
    return 'Μη έγκυρη ή αδύνατη κίνηση σε αυτό το σημείο της σειράς: «$move».';
  }

  @override
  String get cipherErrorUnknown => 'Άγνωστο σφάλμα κατά την κωδικοποίηση.';

  @override
  String cipherErrorTooManyMoves(int limit) {
    return 'Πάρα πολλές κινήσεις για την οπτική κρυπτογράφηση (όριο: $limit ημικινήσεις).';
  }

  @override
  String get cipherErrorNoHeader =>
      'Δεν είναι έγκυρη κρυπτογραφημένη σειρά κινήσεων (η κεφαλίδα λείπει ή είναι λάθος).';

  @override
  String get cipherErrorCorrupt =>
      'Κατεστραμμένα κρυπτογραφημένα δεδομένα (το μήκος δεν ταιριάζει με την κεφαλίδα).';

  @override
  String get cipherErrorWrongPassword =>
      'Λάθος κωδικός πρόσβασης ή κατεστραμμένα δεδομένα.';

  @override
  String get connNotConnected => 'Δεν έχει συνδεθεί ακόμα';

  @override
  String get connDisconnected => 'Η σύνδεση χάθηκε';

  @override
  String connChatFriend(String text) {
    return 'Φίλος:  $text';
  }

  @override
  String connChatMe(String text) {
    return 'Εγώ:  $text';
  }

  @override
  String get connNotDecryptable => '[δεν μπορεί να αποκρυπτογραφηθεί]';

  @override
  String get connConnectedE2e => 'Συνδέθηκε & κρυπτογράφηση από άκρο σε άκρο.';

  @override
  String get connConnectedNoKey => 'Συνδέθηκε (χωρίς κλειδί!).';

  @override
  String get connCreatingInvite => 'Δημιουργία πρόσκλησης …';

  @override
  String get connInviteReady =>
      'Ο κωδικός πρόσκλησης είναι έτοιμος. Στείλ\' τον στον φίλο σου.';

  @override
  String get connConnecting => 'Σύνδεση …';

  @override
  String get connKeysExchanged => 'Τα κλειδιά ανταλλάχθηκαν, σύνδεση …';

  @override
  String get connErrorAnswerInvalid => 'Σφάλμα: μη έγκυρος κωδικός απάντησης';

  @override
  String get connCreatingAnswer => 'Δημιουργία απάντησης …';

  @override
  String get connAnswerReady =>
      'Ο κωδικός απάντησης είναι έτοιμος. Στείλ\' τον πίσω.';

  @override
  String get connErrorInviteInvalid => 'Σφάλμα: μη έγκυρος κωδικός πρόσκλησης';

  @override
  String get codeCopied => 'Ο κωδικός αντιγράφηκε';

  @override
  String get connAbortedMismatch =>
      'Η σύνδεση ακυρώθηκε – ο κωδικός ασφαλείας δεν ταίριαζε.';

  @override
  String get connTitle => 'Online σύνδεση (κρυπτογραφημένη)';

  @override
  String get connStartChess => 'ΕΝΑΡΞΗ ΣΚΑΚΙΟΥ';

  @override
  String get fingerprintCompareTitle => 'Σύγκρινε τον κωδικό ασφαλείας';

  @override
  String get fingerprintCompareBody =>
      'Διάβασε αυτόν τον κωδικό στον φίλο σου – από κοντά ή μέσα από άλλο κανάλι από αυτό του κωδικού πρόσκλησης. Μόνο αν και οι δύο πλευρές βλέπουν τον ίδιο κωδικό, η σύνδεση είναι ασφαλής από ενδιάμεσο (man-in-the-middle).';

  @override
  String get fingerprintNoMatch => 'ΔΕΝ ταιριάζει';

  @override
  String get fingerprintMatch => 'Ταιριάζει';

  @override
  String get connRoleIntro =>
      'Ένα άτομο προσκαλεί, το άλλο συνδέεται. Τα κλειδιά ταξιδεύουν μέσα στον κωδικό – από τη χειραψία και μετά, όλα είναι κρυπτογραφημένα από άκρο σε άκρο.';

  @override
  String get connInviteButton => 'Πρόσκληση (νέος κωδικός)';

  @override
  String get connJoinButton => 'Συμμετοχή (εισαγωγή κωδικού)';

  @override
  String get copyCode => 'Αντιγραφή κωδικού';

  @override
  String get connCodeNetworkInfo =>
      'Αυτός ο κωδικός περιέχει επίσης πληροφορίες δικτύου (μεταξύ άλλων τοπικές διευθύνσεις IP της συσκευής σου) και χρησιμοποιεί έναν δημόσιο διακομιστή STUN της Google (stun.l.google.com) για τη δημιουργία της σύνδεσης – όχι μόνο το κλειδί. Μοιράσου τον μόνο με το άτομο με το οποίο θέλεις πραγματικά να παίξεις.';

  @override
  String get connHostStep1 =>
      '1. Στείλε αυτόν τον κωδικό πρόσκλησης στον φίλο σου:';

  @override
  String get connHostStep2 =>
      '2. Επικόλλησε εδώ τον κωδικό απάντησης του φίλου σου:';

  @override
  String get connPasteAnswerHint => 'Επικόλληση κωδικού απάντησης …';

  @override
  String get connConnectButton => 'Σύνδεση';

  @override
  String get connGuestStep1 =>
      '1. Επικόλλησε τον κωδικό πρόσκλησης του φίλου σου:';

  @override
  String get connPasteInviteHint => 'Επικόλληση κωδικού πρόσκλησης …';

  @override
  String get connCreateAnswerButton => 'Δημιουργία απάντησης';

  @override
  String get connGuestStep2 =>
      '2. Στείλε αυτόν τον κωδικό απάντησης πίσω στον φίλο σου:';

  @override
  String get connTestChat => 'Κρυπτογραφημένη δοκιμαστική συνομιλία:';

  @override
  String get messageHint => 'Μήνυμα …';

  @override
  String get send => 'Αποστολή';

  @override
  String get connWireCiphertext =>
      'Αυτό πέρασε ΠΡΑΓΜΑΤΙΚΑ από τη γραμμή (κρυπτοκείμενο):';

  @override
  String onlineDisconnectedReason(String reason) {
    return 'Η σύνδεση διακόπηκε: $reason.';
  }

  @override
  String get onlineOpponentResigned => 'Ο αντίπαλος εγκατέλειψε – κέρδισες!';

  @override
  String get onlineConnectionLost => 'Η σύνδεση με τον αντίπαλο χάθηκε.';

  @override
  String get onlineResignQuestion => 'Εγκατάλειψη;';

  @override
  String get onlineResignConfirm =>
      'Θέλεις πραγματικά να εγκαταλείψεις την παρτίδα;';

  @override
  String get cancel => 'Ακύρωση';

  @override
  String get onlineResign => 'Εγκατάλειψη';

  @override
  String get onlineYouResigned => 'Εγκατέλειψες.';

  @override
  String get back => 'Πίσω';

  @override
  String get onlineCheckmateWin => 'Ματ – κέρδισες!';

  @override
  String get onlineCheckmateLose => 'Ματ – έχασες.';

  @override
  String get onlineDrawResult => 'Ισοπαλία.';

  @override
  String get onlineStatusConnectionLost => 'Η σύνδεση χάθηκε';

  @override
  String get onlineYourTurn => 'Παίζεις εσύ';

  @override
  String get onlineOpponentsTurn => 'Παίζει ο αντίπαλος';

  @override
  String get onlineYourTurnCheck => 'Παίζεις εσύ  –  σαχ!';

  @override
  String get onlineOpponentsTurnCheck => 'Παίζει ο αντίπαλος  –  σαχ!';

  @override
  String onlineTitle(String side) {
    return 'Online σκάκι ($side)';
  }

  @override
  String get onlineRoomTooltip => 'Ιδιωτικό δωμάτιο (μηνύματα & αρχεία)';

  @override
  String get onlineFooter =>
      'Κρυπτογραφημένη παρτίδα – κάθε κίνηση περνά από τη γραμμή με κρυπτογράφηση από άκρο σε άκρο.';

  @override
  String get lineErrorFlood => 'η άλλη πλευρά στέλνει πάρα πολλά ταυτόχρονα';

  @override
  String get lineErrorUndecryptable =>
      'ένα μήνυμα δεν μπόρεσε να αποκρυπτογραφηθεί';

  @override
  String get lineErrorSendFailed => 'η αποστολή απέτυχε';

  @override
  String get roomErrorEvicted => 'Αφαιρέθηκε από τη μνήμη (πάρα πολλά αρχεία)';

  @override
  String roomErrorMaxChars(int max) {
    return 'Έως $max χαρακτήρες.';
  }

  @override
  String get roomErrorNotSent => 'Δεν στάλθηκε';

  @override
  String get roomErrorMaxFileSize => 'Έως 100 MB ανά αρχείο.';

  @override
  String get roomErrorTooManyTransfers =>
      'Αυτή τη στιγμή μεταφέρονται πάρα πολλά αρχεία – περίμενε μέχρι να φτάσουν.';

  @override
  String get roomErrorTransferAborted => 'Η μεταφορά διακόπηκε';

  @override
  String get roomErrorCancelled => 'Ακυρώθηκε';

  @override
  String get roomErrorCancelledBySender => 'Ακυρώθηκε από τον αποστολέα';

  @override
  String get roomErrorWrongOrder => 'Τμήματα σε λάθος σειρά';

  @override
  String get roomErrorCorrupt => 'Κατεστραμμένα δεδομένα';

  @override
  String get roomErrorWrongLength => 'Τμήμα με λάθος μήκος';

  @override
  String get roomErrorTornOff => 'Η μεταφορά διακόπηκε απότομα';

  @override
  String get roomErrorIncomplete => 'Ελλιπές αρχείο';

  @override
  String get roomErrorChecksum =>
      'Λάθος άθροισμα ελέγχου – το αρχείο απορρίφθηκε';

  @override
  String voiceFileName(String time) {
    return 'Φωνητικό-μήνυμα-$time';
  }

  @override
  String get roomFriend => 'Φίλος';

  @override
  String get roomYou => 'Εσύ';

  @override
  String get roomRecordingDiscarded => 'Η ηχογράφηση απορρίφθηκε.';

  @override
  String get roomRecordingDiscardedOffline =>
      'Η σύνδεση χάθηκε – η ηχογράφηση απορρίφθηκε.';

  @override
  String get roomNoMicrophone =>
      'Χωρίς μικρόφωνο: επίτρεψε την πρόσβαση στο μικρόφωνο (πρόγραμμα περιήγησης: εικονίδιο λουκέτου δίπλα στη διεύθυνση).';

  @override
  String get roomRecordingTooShort =>
      'Η ηχογράφηση είναι πολύ σύντομη ή δεν διαβάζεται – δεν στάλθηκε τίποτα.';

  @override
  String get roomVoiceNotSent => 'Το φωνητικό μήνυμα δεν στάλθηκε.';

  @override
  String roomFileTooBig(String name) {
    return '$name: μεγαλύτερο από 100 MB – δεν στάλθηκε.';
  }

  @override
  String get roomFileNotSent => 'Το αρχείο δεν στάλθηκε.';

  @override
  String get roomFileUnreadable => 'Το αρχείο δεν μπόρεσε να διαβαστεί.';

  @override
  String get roomTitle => 'Ιδιωτικό δωμάτιο';

  @override
  String get roomSubtitle =>
      'Κρυπτογράφηση από άκρο σε άκρο · χωρίς διακομιστή';

  @override
  String get roomSaveFailed => 'Η αποθήκευση δεν είναι δυνατή.';

  @override
  String get roomEmptyTitle => 'Μόνο εσείς οι δύο';

  @override
  String get roomEmptyBody =>
      'Μηνύματα, εικόνες, ηχογραφήσεις, PDF και βίντεο πηγαίνουν απευθείας από συσκευή σε συσκευή – κρυπτογραφημένα, χωρίς διακομιστή, χωρίς λογαριασμό. Τίποτα δεν αποθηκεύεται πουθενά: μόλις κλείσετε το δωμάτιο, το ιστορικό χάνεται.';

  @override
  String get roomSendFileTooltip =>
      'Αποστολή αρχείου (εικόνα, PDF, ήχος, βίντεο …)';

  @override
  String get roomMessageHint => 'Μήνυμα';

  @override
  String get roomRecordVoiceTooltip => 'Ηχογράφηση φωνητικού μηνύματος';

  @override
  String get roomDiscardRecordingTooltip => 'Απόρριψη ηχογράφησης';

  @override
  String roomRecordingSemantics(int minutes, String seconds) {
    return 'Ηχογράφηση, $minutes λεπτά $seconds δευτερόλεπτα';
  }

  @override
  String roomRecordingRemaining(int seconds) {
    return 'απομένουν $seconds δ';
  }

  @override
  String get roomRecordingRunning => 'Ηχογράφηση …';

  @override
  String get roomSendVoiceTooltip => 'Αποστολή φωνητικού μηνύματος';

  @override
  String roomFileSemantics(String name, String size) {
    return 'Αρχείο $name, $size';
  }

  @override
  String get roomDelivered => 'παραδόθηκε';

  @override
  String get roomSent => 'στάλθηκε';

  @override
  String roomBubbleSemantics(String sender, String time, String content) {
    return '$sender, $time: $content';
  }

  @override
  String get save => 'Αποθήκευση';

  @override
  String get roomNoPreview =>
      'Χωρίς προεπισκόπηση (πολύ μεγάλη εικόνα ή άγνωστη μορφή) – αποθήκευσέ την για να τη δεις.';

  @override
  String get roomImageCannotShow => 'Η εικόνα δεν μπορεί να εμφανιστεί εδώ';

  @override
  String get shareMessage =>
      'Honey Badger Chess – σκάκι με τον υπολογιστή, με δύο άτομα σε μία συσκευή ή online απευθείας από συσκευή σε συσκευή, χωρίς λογαριασμό:';

  @override
  String get shareOpenFailed =>
      'Δεν ήταν δυνατό το άνοιγμα – η αντιγραφή του συνδέσμου λειτουργεί.';

  @override
  String get shareMenuUnavailable =>
      'Το μενού κοινοποίησης δεν είναι διαθέσιμο – η αντιγραφή του συνδέσμου λειτουργεί.';

  @override
  String get linkCopied => 'Ο σύνδεσμος αντιγράφηκε';

  @override
  String get shareTitle => 'Κοινοποίηση του Honey Badger Chess';

  @override
  String get shareIntro =>
      'Στείλε την εφαρμογή σε φίλους – ή άφησέ τους να σαρώσουν τον κωδικό QR. Η επιλεγμένη εφαρμογή ανοίγει μόνο όταν πατήσεις.';

  @override
  String get shareMoreApps => 'Άλλες εφαρμογές (μενού κοινοποίησης)';

  @override
  String get shareNoLinkApps =>
      'Τα Instagram, TikTok και Telegram δεν έχουν δικό τους σύνδεσμο κοινοποίησης. Εμφανίζονται στο μενού κοινοποίησης μόνο αν είναι εγκατεστημένα στη συσκευή.';

  @override
  String get copyLink => 'Αντιγραφή συνδέσμου';

  @override
  String get shareQrHint =>
      'Σάρωσε με την κάμερα του κινητού για να ανοίξεις την εφαρμογή.\nΟ κωδικός QR δημιουργείται στη συσκευή σου.';

  @override
  String qrCodeSemantics(String data) {
    return 'Κωδικός QR: $data';
  }

  @override
  String get getOnPhoneTitle => 'Στο κινητό σου';

  @override
  String get getOnPhoneHint => 'Εφαρμογή Android ή ως εφαρμογή στο iPhone';

  @override
  String get androidDownload => 'Λήψη εφαρμογής Android';

  @override
  String get androidInstallHelp =>
      'Άνοιξε το αρχείο και πάτησε «Εγκατάσταση». Το Android ρωτά μία φορά αν το πρόγραμμα περιήγησης μπορεί να εγκαθιστά εφαρμογές – αυτό είναι φυσιολογικό για εφαρμογές εκτός Play Store. Χωρίς λογαριασμό, χωρίς διαφημίσεις.';

  @override
  String get androidOld32bit =>
      'Παλαιότερο κινητό (32-bit); Χρησιμοποίησε αυτή την έκδοση';

  @override
  String get allVersionsChecksums =>
      'Όλες οι εκδόσεις + αθροίσματα ελέγχου (SHA-256)';

  @override
  String get iosHeading => 'iPhone & iPad';

  @override
  String get iosInstallHelp =>
      'Άνοιξε αυτή τη σελίδα στο Safari → εικονίδιο Κοινοποίησης (τετράγωνο με βέλος) → «Προσθήκη στην οθόνη Αφετηρίας». Η εφαρμογή ξεκινά μετά σαν κανονική εφαρμογή, χωρίς γραμμή διευθύνσεων.';

  @override
  String get noDownloadHeading => 'Χωρίς λήψη (κάθε κινητό)';

  @override
  String get noDownloadHelp =>
      'Android/Chrome: μενού ⋮ → «Εγκατάσταση εφαρμογής» ή «Προσθήκη στην αρχική οθόνη».';

  @override
  String get laptopToPhoneHeading => 'Από το laptop στο κινητό';

  @override
  String get scanWithCamera => 'Σάρωσε με την κάμερα του κινητού:';

  @override
  String qrToAppAddress(String url) {
    return 'Κωδικός QR για τη διεύθυνση της εφαρμογής $url';
  }

  @override
  String get legalTitle => 'Νομικά';

  @override
  String get legalPrivacy => 'Πολιτική απορρήτου';

  @override
  String get legalImprint => 'Στοιχεία παρόχου (Impressum)';

  @override
  String get legalLicenses => 'Άδειες ανοιχτού κώδικα';

  @override
  String get legalGermanBinding =>
      'Αυτό το κείμενο είναι διαθέσιμο μόνο στα γερμανικά. Νομικά δεσμευτική είναι η γερμανική έκδοση.';

  @override
  String get languageTitle => 'Γλώσσα';

  @override
  String get languageDevice => 'Γλώσσα συσκευής';

  @override
  String get languageSearchHint => 'Αναζήτηση γλώσσας …';

  @override
  String get languageNoMatch => 'Δεν βρέθηκε γλώσσα';

  @override
  String get supportTitle => 'Υποστήριξε το Honey Badger Chess';

  @override
  String get supportBody =>
      'Η εφαρμογή είναι δωρεάν και χωρίς διαφημίσεις. Οι online παρτίδες γίνονται απευθείας μεταξύ συσκευών. Αν θέλεις παρ\' όλα αυτά να αφήσεις κάτι, μπορείς να κάνεις μια εθελοντική δωρεά μέσω PayPal:';

  @override
  String get copyFailedSelectLink =>
      'Η αντιγραφή δεν είναι δυνατή – επίλεξε τον σύνδεσμο';

  @override
  String get startVsBadger => 'Με τον Ασβό';

  @override
  String get startVsBadgerHint => 'Με τον υπολογιστή · 3 επίπεδα';

  @override
  String get startTwoPlayers => 'Δύο παίκτες';

  @override
  String get startTwoPlayersHint => 'Μία συσκευή, εναλλάξ';

  @override
  String get startOnline => 'Online – απευθείας';

  @override
  String get startOnlineHint =>
      'Χωρίς διακομιστή ή λογαριασμό, κρυπτογράφηση E2E';

  @override
  String get startCipherHint => 'Κρύψε κείμενο σε παρτίδα σκάκι';

  @override
  String get startShare => 'Κοινοποίηση';

  @override
  String get startSupport => 'Υποστήριξη';

  @override
  String get themeDark => 'Σκούρο';

  @override
  String get themeLight => 'Ανοιχτό';

  @override
  String get soundOn => 'Με ήχο';

  @override
  String get soundOff => 'Χωρίς ήχο';

  @override
  String get startTagline => 'Σκάκι με δόντια. Από συσκευή σε συσκευή.';

  @override
  String get logoSemantics =>
      'Λογότυπο: μελισσοφάγος ασβός μπροστά σε έναν ίππο του σκακιού';

  @override
  String updateTitel(String version) {
    return 'Νέα έκδοση $version διαθέσιμη';
  }

  @override
  String get updateText =>
      'Το πρόγραμμα περιήγησης κατεβάζει το αρχείο. Μετά άνοιξέ το και πάτησε «Εγκατάσταση».';

  @override
  String get updateJetzt => 'Ενημέρωση τώρα';

  @override
  String get updateSpaeter => 'Αργότερα';

  @override
  String get onlineWaitingPeer => 'Αναμονή για την εφαρμογή του αντιπάλου…';

  @override
  String get onlineStatusUpdateBoth => 'Ενημερώστε και οι δύο την εφαρμογή';

  @override
  String get onlineUpdateBothTitle => 'Διαφορετικές εκδόσεις εφαρμογής';

  @override
  String get onlineUpdateBothBody =>
      'Η άλλη εφαρμογή έχει παλαιότερη ή νεότερη έκδοση. Για να μη γίνουν λάθος κινήσεις, η παρτίδα δεν ξεκινά. Ενημερώστε και οι δύο την εφαρμογή και συνδεθείτε ξανά.';

  @override
  String get onlineDesync =>
      'Οι δύο σκακιέρες δεν ταιριάζουν πια. Η παρτίδα τερματίστηκε, για να μη γίνουν λάθος κινήσεις.';

  @override
  String get onlineMoreActions => 'Περισσότερες ενέργειες';

  @override
  String get onlineOfferDraw => 'Πρότεινε ισοπαλία';

  @override
  String get onlineDrawOfferPending =>
      'Προτάθηκε ισοπαλία – αναμονή απάντησης…';

  @override
  String get onlineDrawOfferTitle => 'Πρόταση ισοπαλίας';

  @override
  String get onlineDrawOfferBody => 'Ο αντίπαλος προτείνει ισοπαλία. Δέχεσαι;';

  @override
  String get onlineAccept => 'Αποδοχή';

  @override
  String get onlineDecline => 'Απόρριψη';

  @override
  String get onlineDrawAgreed => 'Συμφωνήθηκε ισοπαλία.';

  @override
  String get onlineDrawDeclined => 'Η πρότασή σου για ισοπαλία απορρίφθηκε.';

  @override
  String get onlineRequestUndo => 'Ζήτα αναίρεση κίνησης';

  @override
  String get onlineUndoPending => 'Ζητήθηκε αναίρεση – αναμονή απάντησης…';

  @override
  String get onlineUndoRequestTitle => 'Αναίρεση κίνησης';

  @override
  String get onlineUndoRequestBody =>
      'Ο αντίπαλος θέλει να πάρει πίσω την τελευταία του κίνηση. Συμφωνείς;';

  @override
  String get onlineUndoDone => 'Η κίνηση αναιρέθηκε.';

  @override
  String get onlineUndoDeclined =>
      'Το αίτημά σου για αναίρεση κίνησης απορρίφθηκε.';

  @override
  String get onlineOfferExpired => 'Η πρόταση δεν ισχύει πια.';

  @override
  String get promotionTitle => 'Προαγωγή σε…';

  @override
  String get aiColorChoice => 'Επιλογή χρώματος';

  @override
  String get aiColorWhite => 'Παίξε με τα Λευκά';

  @override
  String get aiColorBlack => 'Παίξε με τα Μαύρα';

  @override
  String get aiColorRandom => 'Τυχαίο χρώμα';

  @override
  String gameYouPlayBlack(String level) {
    return 'Παίζεις με τα Μαύρα (κάτω) · Επίπεδο: $level';
  }

  @override
  String get shareCode => 'Κοινοποίηση κωδικού';

  @override
  String announceMove(String piece, String square) {
    return '$piece στο $square';
  }

  @override
  String announceCapture(String piece, String square) {
    return '$piece παίρνει στο $square';
  }

  @override
  String announceCastleShort(String side) {
    return '$side: μικρό ροκέ';
  }

  @override
  String announceCastleLong(String side) {
    return '$side: μεγάλο ροκέ';
  }

  @override
  String announcePromotion(String move, String piece) {
    return '$move, προαγωγή: $piece';
  }

  @override
  String announceCheck(String move) {
    return '$move. Σαχ!';
  }

  @override
  String announceCheckmate(String move) {
    return '$move. Ματ.';
  }

  @override
  String announceStalemate(String move) {
    return '$move. Πατ – ισοπαλία.';
  }

  @override
  String get connHelpTitle => 'Πώς να συνδεθείς';

  @override
  String get connHelpStep1 =>
      '1. Ο ένας στέλνει πρόσκληση και δίνει τον κωδικό πρόσκλησής του στον άλλον, π.χ. με κοινοποίηση ή αντιγραφή.';

  @override
  String get connHelpStep2 =>
      '2. Ο άλλος συμμετέχει, επικολλά τον κωδικό και στέλνει πίσω τον κωδικό απάντησης.';

  @override
  String get connHelpStep3 =>
      '3. Αυτός που έστειλε την πρόσκληση επικολλά τον κωδικό απάντησης και συνδέεται.';

  @override
  String get connHelpStep4 =>
      '4. Συγκρίνετε και οι δύο τον κωδικό ασφαλείας, ιδανικά στο τηλέφωνο ή από κοντά. Επιβεβαιώστε μόνο αν είναι ίδιος.';

  @override
  String get connHelpNetwork =>
      'Καλό να ξέρεις: Για τη δημιουργία της σύνδεσης η εφαρμογή χρησιμοποιεί την υπηρεσία STUN της Google. Αυτή βλέπει τις διευθύνσεις IP σας, αλλά όχι τις κινήσεις ή τα μηνύματα. Σε ορισμένα δίκτυα (π.χ. εταιρικά ή δίκτυα κινητής) η σύνδεση δεν γίνεται· τότε συχνά βοηθά ένα άλλο δίκτυο, π.χ. Wi-Fi αντί για δεδομένα κινητής.';

  @override
  String get close => 'Κλείσιμο';
}
