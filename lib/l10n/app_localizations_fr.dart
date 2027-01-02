// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get onboardingSkip => 'Passer';

  @override
  String get onboardingNext => 'Suivant';

  @override
  String get onboardingStart => 'C\'est parti';

  @override
  String get onboarding1Title => 'Les échecs qui mordent';

  @override
  String get onboarding1Body =>
      'Contre le Blaireau (l\'ordinateur) ou à deux sur un même appareil – vue à plat d\'en haut ou vue de table.';

  @override
  String get onboarding2Title => 'D\'appareil à appareil';

  @override
  String get onboarding2Body =>
      'La partie en ligne et le salon privé passent directement entre deux appareils (WebRTC, chiffré de bout en bout) – pas de serveur, pas de compte. Vous échangez un code et confirmez un court code de sécurité. Ensuite, coups, messages, images, PDF, audios et vidéos ne circulent qu\'entre vous deux.';

  @override
  String get onboarding3Title => 'Message secret dans une partie';

  @override
  String get onboarding3Body =>
      'Avec un mot de passe, un message peut être transformé en une partie d\'échecs tout à fait normale – les coups sont le message. Ce n\'est pas non plus une messagerie : tu dois transmettre toi-même la suite de coups.';

  @override
  String get appTitle => 'Honey Badger Chess';

  @override
  String get sideWhite => 'Blancs';

  @override
  String get sideBlack => 'Noirs';

  @override
  String get newGame => 'Nouvelle partie';

  @override
  String get backToMenu => 'Au menu';

  @override
  String get gameOverTitle => 'Partie terminée';

  @override
  String checkmateWins(String winner) {
    return 'Échec et mat ! Les $winner gagnent.';
  }

  @override
  String get resultStalemate => 'Pat – partie nulle.';

  @override
  String get resultThreefold => 'Nulle par répétition de position.';

  @override
  String get resultInsufficientMaterial => 'Nulle – matériel insuffisant.';

  @override
  String get resultDraw => 'Partie nulle.';

  @override
  String get statusCheckmate => 'Échec et mat';

  @override
  String get statusDraw => 'Nulle';

  @override
  String get statusComputerThinking => 'L\'ordinateur réfléchit …';

  @override
  String statusToMove(String side) {
    return '$side au trait';
  }

  @override
  String statusToMoveCheck(String side) {
    return '$side au trait  –  échec !';
  }

  @override
  String get boardViewTop => 'Vue de dessus';

  @override
  String get boardViewTable => 'Vue de table';

  @override
  String get undoMove => 'Annuler le coup';

  @override
  String get difficulty => 'Difficulté';

  @override
  String get difficultyEasy => 'Facile';

  @override
  String get difficultyMedium => 'Moyen';

  @override
  String get difficultyHard => 'Difficile';

  @override
  String gameYouPlayWhite(String level) {
    return 'Tu joues les Blancs (en bas) · Niveau : $level';
  }

  @override
  String get gameLocalTwoPlayer => 'Partie locale à deux joueurs';

  @override
  String pieceWhite(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'roi blanc',
      'queen': 'dame blanche',
      'rook': 'tour blanche',
      'bishop': 'fou blanc',
      'knight': 'cavalier blanc',
      'pawn': 'pion blanc',
      'other': 'pièce blanche',
    });
    return '$_temp0';
  }

  @override
  String pieceBlack(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'roi noir',
      'queen': 'dame noire',
      'rook': 'tour noire',
      'bishop': 'fou noir',
      'knight': 'cavalier noir',
      'pawn': 'pion noir',
      'other': 'pièce noire',
    });
    return '$_temp0';
  }

  @override
  String get squareEmpty => 'vide';

  @override
  String get squareSelected => 'sélectionné';

  @override
  String get squareMovePossible => 'coup possible';

  @override
  String get squareCapturePossible => 'prise possible';

  @override
  String get squareLastMove => 'dernier coup';

  @override
  String get listSeparator => ', ';

  @override
  String get boardRotateLeft => 'Tourner l\'échiquier à gauche';

  @override
  String get boardRotateReset => 'Redresser l\'échiquier';

  @override
  String get boardRotateRight => 'Tourner l\'échiquier à droite';

  @override
  String get cipherTitle => 'Message secret';

  @override
  String get cipherHelpTooltip => 'Qu\'est-ce que c\'est ?';

  @override
  String get cipherTabEncode => 'Chiffrer';

  @override
  String get cipherTabDecode => 'Déchiffrer';

  @override
  String get cipherHelpTitle => 'Les coups sont le message';

  @override
  String get cipherHelpBody1 =>
      'Ce n\'est pas une messagerie. Il n\'y a ni serveur, ni envoi, ni contacts – seulement une suite de coups que tu copies toi-même et que tu fais parvenir à l\'autre personne d\'une manière ou d\'une autre (chat, e-mail, bout de papier, comme vous voulez). Qui voit la suite de coups sans connaître le mot de passe ne voit qu\'une partie d\'échecs tout à fait normale.';

  @override
  String get cipherHelpBody2 =>
      'Les messages courts (environ ~200 caractères au maximum) sont les plus fiables – avec des messages plus longs, le chemin aléatoire sur l\'échiquier peut se terminer trop tôt par un mat ou un pat ; il est alors relancé automatiquement.';

  @override
  String get cipherHelpWarning =>
      'Mot de passe perdu = message perdu à jamais. Il n\'y a aucune récupération, aucune option « Mot de passe oublié ».';

  @override
  String cipherPasswordTooShort(int min) {
    return 'Mot de passe trop court (au moins $min caractères).';
  }

  @override
  String get cipherMovesCopied => 'Suite de coups copiée';

  @override
  String get cipherEncodeIntro =>
      'Chiffrer un texte avec un mot de passe – le résultat ressemble à une partie d\'échecs tout à fait normale. Les messages courts (environ ~200 caractères au maximum) fonctionnent le mieux : avec des messages plus longs, le chemin aléatoire sur l\'échiquier peut se terminer trop tôt par un mat ou un pat.';

  @override
  String get cipherMessageLabel => 'Message';

  @override
  String get passwordLabel => 'Mot de passe';

  @override
  String get cipherEncodeButton => 'Chiffrer et afficher en partie';

  @override
  String cipherHalfMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count demi-coups',
      one: '$count demi-coup',
    );
    return '$_temp0';
  }

  @override
  String get cipherCopyMoves => 'Copier les coups';

  @override
  String get cipherPlayback => 'Lecture :';

  @override
  String cipherLengthOk(int length) {
    return '$length caractères – dans la zone fiable.';
  }

  @override
  String cipherLengthRisky(int length) {
    return '$length caractères – peut marcher, les nouvelles tentatives deviennent plus probables.';
  }

  @override
  String cipherLengthTooLong(int length) {
    return '$length caractères – bien au-delà de la zone recommandée.';
  }

  @override
  String get cipherNoValidMoves => 'Aucun coup valide trouvé dans la saisie.';

  @override
  String get cipherDecodeIntro =>
      'Colle la suite de coups (de l\'onglet Chiffrer) et le mot de passe pour retrouver le message.';

  @override
  String get cipherPasteMovesLabel => 'Coller la suite de coups';

  @override
  String get cipherDecodeButton => 'Déchiffrer le message';

  @override
  String get cipherDecodedMessage => 'Message déchiffré :';

  @override
  String cipherMoveCounter(int ply, int total) {
    return 'Coup $ply / $total';
  }

  @override
  String get cipherPause => 'Pause';

  @override
  String get cipherPlay => 'Lire';

  @override
  String get cipherStopReset => 'Arrêter et réinitialiser';

  @override
  String get cipherSpeedFast => 'Rapide';

  @override
  String get cipherSpeedNormal => 'Normal';

  @override
  String cipherErrorTooLong(int limit) {
    return 'Message trop long pour le chiffre visuel (limite : $limit demi-coups). Utilise un message plus court ou un mot de passe plus court.';
  }

  @override
  String get cipherErrorTerminal =>
      'Le chiffre est arrivé à une position finale (mat/pat) en plein codage. Modifie le message ou le mot de passe.';

  @override
  String cipherErrorInvalidMove(String move) {
    return 'Coup invalide ou impossible à cet endroit de la suite : « $move ».';
  }

  @override
  String get cipherErrorUnknown => 'Erreur inconnue lors du codage du chiffre.';

  @override
  String cipherErrorTooManyMoves(int limit) {
    return 'Trop de coups pour le chiffre visuel (limite : $limit demi-coups).';
  }

  @override
  String get cipherErrorNoHeader =>
      'Suite de coups chiffrée non valide (en-tête manquant ou incorrect).';

  @override
  String get cipherErrorCorrupt =>
      'Données chiffrées endommagées (la longueur ne correspond pas à l\'en-tête).';

  @override
  String get cipherErrorWrongPassword =>
      'Mot de passe incorrect ou données endommagées.';

  @override
  String get connNotConnected => 'Pas encore connecté';

  @override
  String get connDisconnected => 'Connexion interrompue';

  @override
  String connChatFriend(String text) {
    return 'Ami :  $text';
  }

  @override
  String connChatMe(String text) {
    return 'Moi :  $text';
  }

  @override
  String get connNotDecryptable => '[impossible à déchiffrer]';

  @override
  String get connConnectedE2e => 'Connecté et chiffré de bout en bout.';

  @override
  String get connConnectedNoKey => 'Connecté (pas de clé !).';

  @override
  String get connCreatingInvite => 'Création de l\'invitation …';

  @override
  String get connInviteReady => 'Code d\'invitation prêt. Envoie-le à ton ami.';

  @override
  String get connConnecting => 'Connexion …';

  @override
  String get connKeysExchanged => 'Clés échangées, connexion …';

  @override
  String get connErrorAnswerInvalid => 'Erreur : code de réponse non valide';

  @override
  String get connCreatingAnswer => 'Création de la réponse …';

  @override
  String get connAnswerReady => 'Code de réponse prêt. Renvoie-le.';

  @override
  String get connErrorInviteInvalid => 'Erreur : code d\'invitation non valide';

  @override
  String get codeCopied => 'Code copié';

  @override
  String get connAbortedMismatch =>
      'Connexion annulée – le code de sécurité ne correspondait pas.';

  @override
  String get connTitle => 'Connexion en ligne (chiffrée)';

  @override
  String get connStartChess => 'LANCER LA PARTIE';

  @override
  String get fingerprintCompareTitle => 'Comparer le code de sécurité';

  @override
  String get fingerprintCompareBody =>
      'Lis ce code à voix haute à ton ami – en personne ou par un autre canal que le code d\'invitation. La connexion n\'est protégée contre une attaque de l\'homme du milieu que si les deux côtés voient le même code.';

  @override
  String get fingerprintNoMatch => 'Ne correspond PAS';

  @override
  String get fingerprintMatch => 'Correspond';

  @override
  String get connRoleIntro =>
      'L\'un invite, l\'autre rejoint. Les clés voyagent dans le code – dès la poignée de main, tout est chiffré de bout en bout.';

  @override
  String get connInviteButton => 'Inviter (créer un code)';

  @override
  String get connJoinButton => 'Rejoindre (saisir un code)';

  @override
  String get copyCode => 'Copier le code';

  @override
  String get connCodeNetworkInfo =>
      'Ce code contient aussi des informations réseau (dont les adresses IP locales de ton appareil) et utilise un serveur STUN public de Google (stun.l.google.com) pour établir la connexion – pas seulement la clé. Ne le partage qu\'avec la personne avec qui tu veux vraiment jouer.';

  @override
  String get connHostStep1 => '1. Envoie ce code d\'invitation à ton ami :';

  @override
  String get connHostStep2 => '2. Colle ici le code de réponse de ton ami :';

  @override
  String get connPasteAnswerHint => 'Coller le code de réponse …';

  @override
  String get connConnectButton => 'Connecter';

  @override
  String get connGuestStep1 => '1. Colle le code d\'invitation de ton ami :';

  @override
  String get connPasteInviteHint => 'Coller le code d\'invitation …';

  @override
  String get connCreateAnswerButton => 'Créer la réponse';

  @override
  String get connGuestStep2 => '2. Renvoie ce code de réponse à ton ami :';

  @override
  String get connTestChat => 'Chat de test chiffré :';

  @override
  String get messageHint => 'Message …';

  @override
  String get send => 'Envoyer';

  @override
  String get connWireCiphertext =>
      'Voici ce qui est VRAIMENT passé sur la ligne (texte chiffré) :';

  @override
  String onlineDisconnectedReason(String reason) {
    return 'Connexion interrompue : $reason.';
  }

  @override
  String get onlineOpponentResigned =>
      'Ton adversaire a abandonné – tu gagnes !';

  @override
  String get onlineConnectionLost => 'Connexion avec l\'adversaire perdue.';

  @override
  String get onlineResignQuestion => 'Abandonner ?';

  @override
  String get onlineResignConfirm => 'Veux-tu vraiment abandonner la partie ?';

  @override
  String get cancel => 'Annuler';

  @override
  String get onlineResign => 'Abandonner';

  @override
  String get onlineYouResigned => 'Tu as abandonné.';

  @override
  String get back => 'Retour';

  @override
  String get onlineCheckmateWin => 'Échec et mat – tu gagnes !';

  @override
  String get onlineCheckmateLose => 'Échec et mat – tu perds.';

  @override
  String get onlineDrawResult => 'Nulle.';

  @override
  String get onlineStatusConnectionLost => 'Connexion perdue';

  @override
  String get onlineYourTurn => 'À toi de jouer';

  @override
  String get onlineOpponentsTurn => 'À l\'adversaire de jouer';

  @override
  String get onlineYourTurnCheck => 'À toi de jouer  –  échec !';

  @override
  String get onlineOpponentsTurnCheck => 'À l\'adversaire de jouer  –  échec !';

  @override
  String onlineTitle(String side) {
    return 'Échecs en ligne ($side)';
  }

  @override
  String get onlineRoomTooltip => 'Salon privé (messages et fichiers)';

  @override
  String get onlineFooter =>
      'Partie chiffrée – chaque coup passe sur la ligne, chiffré de bout en bout.';

  @override
  String get lineErrorFlood => 'l\'autre côté envoie trop de données à la fois';

  @override
  String get lineErrorUndecryptable => 'un message n\'a pas pu être déchiffré';

  @override
  String get lineErrorSendFailed => 'échec de l\'envoi';

  @override
  String get roomErrorEvicted => 'Retiré de la mémoire (trop de fichiers)';

  @override
  String roomErrorMaxChars(int max) {
    return '$max caractères au maximum.';
  }

  @override
  String get roomErrorNotSent => 'Non envoyé';

  @override
  String get roomErrorMaxFileSize => '100 Mo au maximum par fichier.';

  @override
  String get roomErrorTooManyTransfers =>
      'Trop de fichiers en cours d\'envoi – attends qu\'ils soient arrivés.';

  @override
  String get roomErrorTransferAborted => 'Transfert interrompu';

  @override
  String get roomErrorCancelled => 'Annulé';

  @override
  String get roomErrorCancelledBySender => 'Annulé par l\'expéditeur';

  @override
  String get roomErrorWrongOrder => 'Parties dans le mauvais ordre';

  @override
  String get roomErrorCorrupt => 'Données endommagées';

  @override
  String get roomErrorWrongLength => 'Partie de longueur incorrecte';

  @override
  String get roomErrorTornOff => 'Transfert coupé';

  @override
  String get roomErrorIncomplete => 'Fichier incomplet';

  @override
  String get roomErrorChecksum =>
      'Somme de contrôle incorrecte – fichier rejeté';

  @override
  String voiceFileName(String time) {
    return 'Message-vocal-$time';
  }

  @override
  String get roomFriend => 'Ami·e';

  @override
  String get roomYou => 'Toi';

  @override
  String get roomRecordingDiscarded => 'Enregistrement supprimé.';

  @override
  String get roomRecordingDiscardedOffline =>
      'Connexion perdue – enregistrement supprimé.';

  @override
  String get roomNoMicrophone =>
      'Pas de micro : autorise l\'accès au micro (navigateur : icône de cadenas à côté de l\'adresse).';

  @override
  String get roomRecordingTooShort =>
      'Enregistrement trop court ou illisible – rien n\'a été envoyé.';

  @override
  String get roomVoiceNotSent => 'Message vocal non envoyé.';

  @override
  String roomFileTooBig(String name) {
    return '$name : plus de 100 Mo – non envoyé.';
  }

  @override
  String get roomFileNotSent => 'Fichier non envoyé.';

  @override
  String get roomFileUnreadable => 'Le fichier n\'a pas pu être lu.';

  @override
  String get roomTitle => 'Salon privé';

  @override
  String get roomSubtitle => 'Chiffré de bout en bout · sans serveur';

  @override
  String get roomSaveFailed => 'Enregistrement impossible.';

  @override
  String get roomEmptyTitle => 'Rien que vous deux';

  @override
  String get roomEmptyBody =>
      'Messages, images, enregistrements vocaux, PDF et vidéos vont directement d\'appareil à appareil – chiffrés, sans serveur, sans compte. Rien n\'est stocké nulle part : dès que vous fermez le salon, l\'historique disparaît.';

  @override
  String get roomSendFileTooltip =>
      'Envoyer un fichier (image, PDF, audio, vidéo …)';

  @override
  String get roomMessageHint => 'Message';

  @override
  String get roomRecordVoiceTooltip => 'Enregistrer un message vocal';

  @override
  String get roomDiscardRecordingTooltip => 'Supprimer l\'enregistrement';

  @override
  String roomRecordingSemantics(int minutes, String seconds) {
    return 'Enregistrement en cours, $minutes minutes $seconds secondes';
  }

  @override
  String roomRecordingRemaining(int seconds) {
    return 'Encore $seconds s';
  }

  @override
  String get roomRecordingRunning => 'Enregistrement …';

  @override
  String get roomSendVoiceTooltip => 'Envoyer le message vocal';

  @override
  String roomFileSemantics(String name, String size) {
    return 'Fichier $name, $size';
  }

  @override
  String get roomDelivered => 'reçu';

  @override
  String get roomSent => 'envoyé';

  @override
  String roomBubbleSemantics(String sender, String time, String content) {
    return '$sender, $time : $content';
  }

  @override
  String get save => 'Enregistrer';

  @override
  String get roomNoPreview =>
      'Pas d\'aperçu (image trop grande ou format inconnu) – enregistre-la pour la voir.';

  @override
  String get roomImageCannotShow => 'L\'image ne peut pas être affichée ici';

  @override
  String get shareMessage =>
      'Honey Badger Chess – des échecs contre l\'ordinateur, à deux sur un appareil ou en ligne directement d\'appareil à appareil, sans compte :';

  @override
  String get shareOpenFailed =>
      'Ouverture impossible – tu peux copier le lien.';

  @override
  String get shareMenuUnavailable =>
      'Menu de partage indisponible – tu peux copier le lien.';

  @override
  String get linkCopied => 'Lien copié';

  @override
  String get shareTitle => 'Partager Honey Badger Chess';

  @override
  String get shareIntro =>
      'Envoie l\'appli à tes amis – ou fais-leur scanner le code QR. L\'appli choisie ne s\'ouvre que lorsque tu touches.';

  @override
  String get shareMoreApps => 'Autres applis (menu de partage)';

  @override
  String get shareNoLinkApps =>
      'Instagram, TikTok et Telegram n\'ont pas de lien de partage propre. Ils n\'apparaissent dans le menu de partage que s\'ils sont installés sur l\'appareil.';

  @override
  String get copyLink => 'Copier le lien';

  @override
  String get shareQrHint =>
      'Scanne avec l\'appareil photo du téléphone pour ouvrir l\'appli.\nLe code QR est généré sur ton appareil.';

  @override
  String qrCodeSemantics(String data) {
    return 'Code QR : $data';
  }

  @override
  String get getOnPhoneTitle => 'Sur ton téléphone';

  @override
  String get getOnPhoneHint => 'Appli Android ou en appli sur iPhone';

  @override
  String get androidDownload => 'Télécharger l\'appli Android';

  @override
  String get androidInstallHelp =>
      'Ouvre le fichier, puis « Installer ». Android demande une fois si le navigateur peut installer des applis – c\'est normal pour les applis hors du Play Store. Pas de compte, pas de pub.';

  @override
  String get androidOld32bit =>
      'Téléphone plus ancien (32 bits) ? Prends cette version';

  @override
  String get allVersionsChecksums =>
      'Toutes les versions + sommes de contrôle (SHA-256)';

  @override
  String get iosHeading => 'iPhone et iPad';

  @override
  String get iosInstallHelp =>
      'Ouvre cette page dans Safari → icône Partager (carré avec une flèche) → « Sur l\'écran d\'accueil ». L\'appli démarre alors comme une appli normale, sans barre d\'adresse.';

  @override
  String get noDownloadHeading => 'Sans téléchargement (tout téléphone)';

  @override
  String get noDownloadHelp =>
      'Android/Chrome : menu ⋮ → « Installer l\'application » ou « Ajouter à l\'écran d\'accueil ».';

  @override
  String get laptopToPhoneHeading => 'De l\'ordinateur au téléphone';

  @override
  String get scanWithCamera => 'Scanne avec l\'appareil photo du téléphone :';

  @override
  String qrToAppAddress(String url) {
    return 'Code QR vers l\'adresse de l\'appli $url';
  }

  @override
  String get legalTitle => 'Mentions';

  @override
  String get legalPrivacy => 'Confidentialité';

  @override
  String get legalImprint => 'Mentions légales (Impressum)';

  @override
  String get legalLicenses => 'Licences open source';

  @override
  String get legalGermanBinding =>
      'Ce texte n\'existe qu\'en allemand. Seule la version allemande fait foi juridiquement.';

  @override
  String get languageTitle => 'Langue';

  @override
  String get languageDevice => 'Langue de l\'appareil';

  @override
  String get languageSearchHint => 'Rechercher une langue …';

  @override
  String get languageNoMatch => 'Aucune langue trouvée';

  @override
  String get supportTitle => 'Soutenir Honey Badger Chess';

  @override
  String get supportBody =>
      'L\'appli est gratuite et sans pub. Les parties en ligne passent directement entre les appareils. Si tu veux quand même laisser quelque chose, tu peux faire un don volontaire via PayPal :';

  @override
  String get copyFailedSelectLink => 'Copie impossible – sélectionne le lien';

  @override
  String get startVsBadger => 'Contre le Blaireau';

  @override
  String get startVsBadgerHint => 'Contre l\'ordinateur · 3 niveaux';

  @override
  String get startTwoPlayers => 'À deux';

  @override
  String get startTwoPlayersHint => 'Un appareil, chacun son tour';

  @override
  String get startOnline => 'En ligne – direct';

  @override
  String get startOnlineHint =>
      'Sans serveur ni compte, chiffré de bout en bout';

  @override
  String get startCipherHint => 'Cacher un texte dans une partie';

  @override
  String get startShare => 'Partager';

  @override
  String get startSupport => 'Soutenir';

  @override
  String get themeDark => 'Sombre';

  @override
  String get themeLight => 'Clair';

  @override
  String get soundOn => 'Son activé';

  @override
  String get soundOff => 'Son coupé';

  @override
  String get startTagline => 'Les échecs qui mordent. D\'appareil à appareil.';

  @override
  String get logoSemantics =>
      'Logo : ratel (blaireau à miel) devant un cavalier d\'échecs';

  @override
  String updateTitel(String version) {
    return 'Nouvelle version $version disponible';
  }

  @override
  String get updateText =>
      'Le navigateur télécharge le fichier. Ouvre-le ensuite et touche « Installer ».';

  @override
  String get updateJetzt => 'Mettre à jour maintenant';

  @override
  String get updateSpaeter => 'Plus tard';

  @override
  String get onlineWaitingPeer => 'En attente de l\'app de ton adversaire…';

  @override
  String get onlineStatusUpdateBoth => 'Mettez tous les deux l\'app à jour';

  @override
  String get onlineUpdateBothTitle => 'Versions de l\'app différentes';

  @override
  String get onlineUpdateBothBody =>
      'L\'autre app a une version plus ancienne ou plus récente. Pour éviter des coups erronés, la partie n\'est pas lancée. Mettez tous les deux l\'app à jour, puis reconnectez-vous.';

  @override
  String get onlineDesync =>
      'Les deux échiquiers ne concordent plus. La partie a été arrêtée pour éviter des coups erronés.';

  @override
  String get onlineMoreActions => 'Plus d\'actions';

  @override
  String get onlineOfferDraw => 'Proposer la nulle';

  @override
  String get onlineDrawOfferPending =>
      'Nulle proposée – en attente de réponse…';

  @override
  String get onlineDrawOfferTitle => 'Proposition de nulle';

  @override
  String get onlineDrawOfferBody =>
      'Ton adversaire propose la nulle. Accepter ?';

  @override
  String get onlineAccept => 'Accepter';

  @override
  String get onlineDecline => 'Refuser';

  @override
  String get onlineDrawAgreed => 'Nulle par accord mutuel.';

  @override
  String get onlineDrawDeclined => 'Ta proposition de nulle a été refusée.';

  @override
  String get onlineRequestUndo => 'Demander à reprendre';

  @override
  String get onlineUndoPending => 'Reprise demandée – en attente de réponse…';

  @override
  String get onlineUndoRequestTitle => 'Reprise de coup';

  @override
  String get onlineUndoRequestBody =>
      'Ton adversaire veut reprendre son dernier coup. D\'accord ?';

  @override
  String get onlineUndoDone => 'Coup repris.';

  @override
  String get onlineUndoDeclined => 'Ta demande de reprise a été refusée.';

  @override
  String get onlineOfferExpired => 'L\'offre n\'est plus valable.';

  @override
  String get promotionTitle => 'Promouvoir en…';

  @override
  String get aiColorChoice => 'Choisir la couleur';

  @override
  String get aiColorWhite => 'Jouer les Blancs';

  @override
  String get aiColorBlack => 'Jouer les Noirs';

  @override
  String get aiColorRandom => 'Couleur au hasard';

  @override
  String gameYouPlayBlack(String level) {
    return 'Tu joues les Noirs (en bas) · Niveau : $level';
  }

  @override
  String get shareCode => 'Partager le code';

  @override
  String announceMove(String piece, String square) {
    return '$piece en $square';
  }

  @override
  String announceCapture(String piece, String square) {
    return '$piece prend en $square';
  }

  @override
  String announceCastleShort(String side) {
    return '$side : petit roque';
  }

  @override
  String announceCastleLong(String side) {
    return '$side : grand roque';
  }

  @override
  String announcePromotion(String move, String piece) {
    return '$move, promotion : $piece';
  }

  @override
  String announceCheck(String move) {
    return '$move. Échec !';
  }

  @override
  String announceCheckmate(String move) {
    return '$move. Échec et mat.';
  }

  @override
  String announceStalemate(String move) {
    return '$move. Pat – nulle.';
  }

  @override
  String get connHelpTitle => 'Comment se connecter';

  @override
  String get connHelpStep1 =>
      '1. L\'un invite et envoie son code d\'invitation à l\'autre, par exemple en le partageant ou en le copiant.';

  @override
  String get connHelpStep2 =>
      '2. L\'autre rejoint, colle le code et renvoie le code de réponse.';

  @override
  String get connHelpStep3 =>
      '3. Celui qui a invité colle le code de réponse et se connecte.';

  @override
  String get connHelpStep4 =>
      '4. Comparez tous les deux le code de sécurité, idéalement au téléphone ou en personne. Ne confirmez que s\'il est identique.';

  @override
  String get connHelpNetwork =>
      'Bon à savoir : pour établir la connexion, l\'app utilise le service STUN de Google. Celui-ci voit vos adresses IP, mais pas les coups ni les messages. Sur certains réseaux (p. ex. d\'entreprise ou mobiles), la connexion ne s\'établit pas ; un autre réseau aide alors souvent, par exemple le Wi-Fi au lieu des données mobiles.';

  @override
  String get close => 'Fermer';
}
