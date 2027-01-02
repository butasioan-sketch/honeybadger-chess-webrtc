// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get onboardingSkip => 'Pular';

  @override
  String get onboardingNext => 'Avançar';

  @override
  String get onboardingStart => 'Vamos lá';

  @override
  String get onboarding1Title => 'Xadrez com mordida';

  @override
  String get onboarding1Body =>
      'Contra o Texugo (o computador) ou a dois no mesmo aparelho – em vista plana de cima ou em vista de mesa.';

  @override
  String get onboarding2Title => 'De aparelho para aparelho';

  @override
  String get onboarding2Body =>
      'A partida online e a sala privada funcionam diretamente entre dois aparelhos (WebRTC, criptografia de ponta a ponta) – sem servidor, sem conta. Vocês trocam um código e confirmam um código de segurança curto. Depois disso, lances, mensagens, imagens, PDFs, áudios e vídeos circulam só entre vocês dois.';

  @override
  String get onboarding3Title => 'Mensagem secreta no jogo';

  @override
  String get onboarding3Body =>
      'Com uma senha, uma mensagem pode virar uma partida de xadrez totalmente normal – os lances são a mensagem. Isso também não é um mensageiro: você mesmo precisa repassar a sequência de lances.';

  @override
  String get appTitle => 'Honey Badger Chess';

  @override
  String get sideWhite => 'Brancas';

  @override
  String get sideBlack => 'Pretas';

  @override
  String get newGame => 'Nova partida';

  @override
  String get backToMenu => 'Ao menu';

  @override
  String get gameOverTitle => 'Fim de jogo';

  @override
  String checkmateWins(String winner) {
    return 'Xeque-mate! As $winner vencem.';
  }

  @override
  String get resultStalemate => 'Afogamento – empate.';

  @override
  String get resultThreefold => 'Empate por repetição de posição.';

  @override
  String get resultInsufficientMaterial => 'Empate – material insuficiente.';

  @override
  String get resultDraw => 'Empate.';

  @override
  String get statusCheckmate => 'Xeque-mate';

  @override
  String get statusDraw => 'Empate';

  @override
  String get statusComputerThinking => 'O computador está pensando …';

  @override
  String statusToMove(String side) {
    return '$side jogam';
  }

  @override
  String statusToMoveCheck(String side) {
    return '$side jogam  –  xeque!';
  }

  @override
  String get boardViewTop => 'Vista de cima';

  @override
  String get boardViewTable => 'Vista de mesa';

  @override
  String get undoMove => 'Desfazer lance';

  @override
  String get difficulty => 'Dificuldade';

  @override
  String get difficultyEasy => 'Fácil';

  @override
  String get difficultyMedium => 'Médio';

  @override
  String get difficultyHard => 'Difícil';

  @override
  String gameYouPlayWhite(String level) {
    return 'Você joga de brancas (embaixo) · Nível: $level';
  }

  @override
  String get gameLocalTwoPlayer => 'Partida local para dois jogadores';

  @override
  String pieceWhite(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'rei branco',
      'queen': 'dama branca',
      'rook': 'torre branca',
      'bishop': 'bispo branco',
      'knight': 'cavalo branco',
      'pawn': 'peão branco',
      'other': 'peça branca',
    });
    return '$_temp0';
  }

  @override
  String pieceBlack(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'rei preto',
      'queen': 'dama preta',
      'rook': 'torre preta',
      'bishop': 'bispo preto',
      'knight': 'cavalo preto',
      'pawn': 'peão preto',
      'other': 'peça preta',
    });
    return '$_temp0';
  }

  @override
  String get squareEmpty => 'vazia';

  @override
  String get squareSelected => 'selecionado';

  @override
  String get squareMovePossible => 'lance possível';

  @override
  String get squareCapturePossible => 'captura possível';

  @override
  String get squareLastMove => 'último lance';

  @override
  String get listSeparator => ', ';

  @override
  String get boardRotateLeft => 'Girar tabuleiro para a esquerda';

  @override
  String get boardRotateReset => 'Endireitar tabuleiro';

  @override
  String get boardRotateRight => 'Girar tabuleiro para a direita';

  @override
  String get cipherTitle => 'Mensagem secreta';

  @override
  String get cipherHelpTooltip => 'O que é isto?';

  @override
  String get cipherTabEncode => 'Criptografar';

  @override
  String get cipherTabDecode => 'Descriptografar';

  @override
  String get cipherHelpTitle => 'Os lances são a mensagem';

  @override
  String get cipherHelpBody1 =>
      'Isto não é um mensageiro. Não há servidores, nem entrega, nem contatos – só uma sequência de lances que você mesmo copia e faz chegar de algum jeito à outra pessoa (chat, e-mail, um papelzinho, como vocês quiserem). Quem vê a sequência sem saber a senha vê apenas uma partida de xadrez totalmente normal.';

  @override
  String get cipherHelpBody2 =>
      'Mensagens curtas (até uns ~200 caracteres) são as mais confiáveis – com mensagens mais longas, o caminho aleatório pelo tabuleiro pode terminar antes da hora em mate ou afogamento e então é tentado de novo automaticamente.';

  @override
  String get cipherHelpWarning =>
      'Senha perdida = mensagem perdida para sempre. Não há recuperação nem opção \"Esqueci a senha\".';

  @override
  String cipherPasswordTooShort(int min) {
    return 'Senha curta demais (mín. $min caracteres).';
  }

  @override
  String get cipherMovesCopied => 'Lances copiados';

  @override
  String get cipherEncodeIntro =>
      'Criptografe um texto com uma senha – o resultado parece uma partida de xadrez totalmente normal. Mensagens curtas (até uns ~200 caracteres) funcionam de forma mais confiável: com mensagens mais longas, o caminho aleatório pelo tabuleiro pode terminar antes da hora em mate ou afogamento.';

  @override
  String get cipherMessageLabel => 'Mensagem';

  @override
  String get passwordLabel => 'Senha';

  @override
  String get cipherEncodeButton => 'Criptografar e mostrar como partida';

  @override
  String cipherHalfMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meios-lances',
      one: '$count meio-lance',
    );
    return '$_temp0';
  }

  @override
  String get cipherCopyMoves => 'Copiar lances';

  @override
  String get cipherPlayback => 'Reprodução:';

  @override
  String cipherLengthOk(int length) {
    return '$length caracteres – dentro da faixa confiável.';
  }

  @override
  String cipherLengthRisky(int length) {
    return '$length caracteres – pode funcionar, novas tentativas ficam mais prováveis.';
  }

  @override
  String cipherLengthTooLong(int length) {
    return '$length caracteres – bem acima da faixa recomendada.';
  }

  @override
  String get cipherNoValidMoves => 'Nenhum lance válido encontrado na entrada.';

  @override
  String get cipherDecodeIntro =>
      'Cole a sequência de lances (da aba Criptografar) e a senha para recuperar a mensagem.';

  @override
  String get cipherPasteMovesLabel => 'Colar lances';

  @override
  String get cipherDecodeButton => 'Descriptografar mensagem';

  @override
  String get cipherDecodedMessage => 'Mensagem descriptografada:';

  @override
  String cipherMoveCounter(int ply, int total) {
    return 'Lance $ply / $total';
  }

  @override
  String get cipherPause => 'Pausar';

  @override
  String get cipherPlay => 'Reproduzir';

  @override
  String get cipherStopReset => 'Parar e redefinir';

  @override
  String get cipherSpeedFast => 'Rápido';

  @override
  String get cipherSpeedNormal => 'Normal';

  @override
  String cipherErrorTooLong(int limit) {
    return 'Mensagem longa demais para a cifra visual (limite: $limit meios-lances). Use uma mensagem ou uma senha mais curta.';
  }

  @override
  String get cipherErrorTerminal =>
      'A cifra chegou a uma posição final (mate/afogamento) no meio da codificação. Altere a mensagem ou a senha.';

  @override
  String cipherErrorInvalidMove(String move) {
    return 'Lance inválido ou impossível neste ponto da sequência: \"$move\".';
  }

  @override
  String get cipherErrorUnknown => 'Erro desconhecido ao codificar a cifra.';

  @override
  String cipherErrorTooManyMoves(int limit) {
    return 'Lances demais para a cifra visual (limite: $limit meios-lances).';
  }

  @override
  String get cipherErrorNoHeader =>
      'Sequência cifrada inválida (cabeçalho ausente ou incorreto).';

  @override
  String get cipherErrorCorrupt =>
      'Dados cifrados danificados (o comprimento não corresponde ao cabeçalho).';

  @override
  String get cipherErrorWrongPassword => 'Senha errada ou dados danificados.';

  @override
  String get connNotConnected => 'Ainda não conectado';

  @override
  String get connDisconnected => 'Conexão encerrada';

  @override
  String connChatFriend(String text) {
    return 'Amigo:  $text';
  }

  @override
  String connChatMe(String text) {
    return 'Eu:  $text';
  }

  @override
  String get connNotDecryptable => '[não foi possível descriptografar]';

  @override
  String get connConnectedE2e => 'Conectado e criptografado de ponta a ponta.';

  @override
  String get connConnectedNoKey => 'Conectado (sem chave!).';

  @override
  String get connCreatingInvite => 'Criando convite …';

  @override
  String get connInviteReady =>
      'Código de convite pronto. Envie para seu amigo.';

  @override
  String get connConnecting => 'Conectando …';

  @override
  String get connKeysExchanged => 'Chaves trocadas, conectando …';

  @override
  String get connErrorAnswerInvalid => 'Erro: código de resposta inválido';

  @override
  String get connCreatingAnswer => 'Criando resposta …';

  @override
  String get connAnswerReady => 'Código de resposta pronto. Envie de volta.';

  @override
  String get connErrorInviteInvalid => 'Erro: código de convite inválido';

  @override
  String get codeCopied => 'Código copiado';

  @override
  String get connAbortedMismatch =>
      'Conexão cancelada – o código de segurança não coincidiu.';

  @override
  String get connTitle => 'Conectar online (criptografado)';

  @override
  String get connStartChess => 'INICIAR PARTIDA';

  @override
  String get fingerprintCompareTitle => 'Comparar código de segurança';

  @override
  String get fingerprintCompareBody =>
      'Leia este código em voz alta para seu amigo – pessoalmente ou por um canal diferente do código de convite. Só se os dois lados virem o mesmo código a conexão está protegida contra um ataque man-in-the-middle.';

  @override
  String get fingerprintNoMatch => 'NÃO coincide';

  @override
  String get fingerprintMatch => 'Coincide';

  @override
  String get connRoleIntro =>
      'Um convida, o outro entra. As chaves viajam dentro do código – a partir do handshake, tudo é criptografado de ponta a ponta.';

  @override
  String get connInviteButton => 'Convidar (criar código)';

  @override
  String get connJoinButton => 'Entrar (inserir código)';

  @override
  String get copyCode => 'Copiar código';

  @override
  String get connCodeNetworkInfo =>
      'Este código também contém informações de rede (entre elas, endereços IP locais do seu aparelho) e usa um servidor STUN público do Google (stun.l.google.com) para estabelecer a conexão – não apenas a chave. Compartilhe só com a pessoa com quem você realmente quer jogar.';

  @override
  String get connHostStep1 => '1. Envie este código de convite para seu amigo:';

  @override
  String get connHostStep2 => '2. Cole aqui o código de resposta do seu amigo:';

  @override
  String get connPasteAnswerHint => 'Colar código de resposta …';

  @override
  String get connConnectButton => 'Conectar';

  @override
  String get connGuestStep1 => '1. Cole o código de convite do seu amigo:';

  @override
  String get connPasteInviteHint => 'Colar código de convite …';

  @override
  String get connCreateAnswerButton => 'Criar resposta';

  @override
  String get connGuestStep2 =>
      '2. Envie este código de resposta de volta para seu amigo:';

  @override
  String get connTestChat => 'Chat de teste criptografado:';

  @override
  String get messageHint => 'Mensagem …';

  @override
  String get send => 'Enviar';

  @override
  String get connWireCiphertext =>
      'Isto é o que REALMENTE passou pela linha (texto cifrado):';

  @override
  String onlineDisconnectedReason(String reason) {
    return 'Conexão encerrada: $reason.';
  }

  @override
  String get onlineOpponentResigned =>
      'Seu adversário abandonou – você venceu!';

  @override
  String get onlineConnectionLost => 'Conexão com o adversário perdida.';

  @override
  String get onlineResignQuestion => 'Abandonar?';

  @override
  String get onlineResignConfirm => 'Quer mesmo abandonar a partida?';

  @override
  String get cancel => 'Cancelar';

  @override
  String get onlineResign => 'Abandonar';

  @override
  String get onlineYouResigned => 'Você abandonou.';

  @override
  String get back => 'Voltar';

  @override
  String get onlineCheckmateWin => 'Xeque-mate – você venceu!';

  @override
  String get onlineCheckmateLose => 'Xeque-mate – você perdeu.';

  @override
  String get onlineDrawResult => 'Empate.';

  @override
  String get onlineStatusConnectionLost => 'Conexão perdida';

  @override
  String get onlineYourTurn => 'Sua vez';

  @override
  String get onlineOpponentsTurn => 'Vez do adversário';

  @override
  String get onlineYourTurnCheck => 'Sua vez  –  xeque!';

  @override
  String get onlineOpponentsTurnCheck => 'Vez do adversário  –  xeque!';

  @override
  String onlineTitle(String side) {
    return 'Xadrez online ($side)';
  }

  @override
  String get onlineRoomTooltip => 'Sala privada (mensagens e arquivos)';

  @override
  String get onlineFooter =>
      'Partida criptografada – cada lance passa pela linha com criptografia de ponta a ponta.';

  @override
  String get lineErrorFlood => 'o outro lado está enviando demais de uma vez';

  @override
  String get lineErrorUndecryptable =>
      'não foi possível descriptografar uma mensagem';

  @override
  String get lineErrorSendFailed => 'falha no envio';

  @override
  String get roomErrorEvicted => 'Removido da memória (arquivos demais)';

  @override
  String roomErrorMaxChars(int max) {
    return 'No máximo $max caracteres.';
  }

  @override
  String get roomErrorNotSent => 'Não enviado';

  @override
  String get roomErrorMaxFileSize => 'No máximo 100 MB por arquivo.';

  @override
  String get roomErrorTooManyTransfers =>
      'Há arquivos demais em trânsito agora – espere até que cheguem.';

  @override
  String get roomErrorTransferAborted => 'Transferência interrompida';

  @override
  String get roomErrorCancelled => 'Cancelado';

  @override
  String get roomErrorCancelledBySender => 'Cancelado pelo remetente';

  @override
  String get roomErrorWrongOrder => 'Partes na ordem errada';

  @override
  String get roomErrorCorrupt => 'Dados danificados';

  @override
  String get roomErrorWrongLength => 'Parte com comprimento errado';

  @override
  String get roomErrorTornOff => 'Transferência cortada';

  @override
  String get roomErrorIncomplete => 'Arquivo incompleto';

  @override
  String get roomErrorChecksum =>
      'Soma de verificação errada – arquivo descartado';

  @override
  String voiceFileName(String time) {
    return 'Mensagem-de-voz-$time';
  }

  @override
  String get roomFriend => 'Amigo';

  @override
  String get roomYou => 'Você';

  @override
  String get roomRecordingDiscarded => 'Gravação descartada.';

  @override
  String get roomRecordingDiscardedOffline =>
      'Sem conexão – gravação descartada.';

  @override
  String get roomNoMicrophone =>
      'Sem microfone: permita o acesso ao microfone (navegador: ícone de cadeado ao lado do endereço).';

  @override
  String get roomRecordingTooShort =>
      'Gravação curta demais ou ilegível – nada foi enviado.';

  @override
  String get roomVoiceNotSent => 'Mensagem de voz não enviada.';

  @override
  String roomFileTooBig(String name) {
    return '$name: maior que 100 MB – não enviado.';
  }

  @override
  String get roomFileNotSent => 'Arquivo não enviado.';

  @override
  String get roomFileUnreadable => 'Não foi possível ler o arquivo.';

  @override
  String get roomTitle => 'Sala privada';

  @override
  String get roomSubtitle => 'Criptografia de ponta a ponta · sem servidor';

  @override
  String get roomSaveFailed => 'Não foi possível salvar.';

  @override
  String get roomEmptyTitle => 'Só vocês dois';

  @override
  String get roomEmptyBody =>
      'Mensagens, imagens, gravações de voz, PDFs e vídeos vão direto de aparelho para aparelho – criptografados, sem servidor, sem conta. Nada é salvo em lugar nenhum: quando vocês fecham a sala, o histórico some.';

  @override
  String get roomSendFileTooltip =>
      'Enviar arquivo (imagem, PDF, áudio, vídeo …)';

  @override
  String get roomMessageHint => 'Mensagem';

  @override
  String get roomRecordVoiceTooltip => 'Gravar mensagem de voz';

  @override
  String get roomDiscardRecordingTooltip => 'Descartar gravação';

  @override
  String roomRecordingSemantics(int minutes, String seconds) {
    return 'Gravando, $minutes minutos $seconds segundos';
  }

  @override
  String roomRecordingRemaining(int seconds) {
    return 'Faltam $seconds s';
  }

  @override
  String get roomRecordingRunning => 'Gravando …';

  @override
  String get roomSendVoiceTooltip => 'Enviar mensagem de voz';

  @override
  String roomFileSemantics(String name, String size) {
    return 'Arquivo $name, $size';
  }

  @override
  String get roomDelivered => 'entregue';

  @override
  String get roomSent => 'enviada';

  @override
  String roomBubbleSemantics(String sender, String time, String content) {
    return '$sender, $time: $content';
  }

  @override
  String get save => 'Salvar';

  @override
  String get roomNoPreview =>
      'Sem pré-visualização (imagem grande demais ou formato desconhecido) – salve para ver.';

  @override
  String get roomImageCannotShow => 'A imagem não pode ser exibida aqui';

  @override
  String get shareMessage =>
      'Honey Badger Chess – xadrez contra o computador, a dois no mesmo aparelho ou online direto de aparelho para aparelho, sem conta:';

  @override
  String get shareOpenFailed =>
      'Não foi possível abrir – copiar o link funciona.';

  @override
  String get shareMenuUnavailable =>
      'Menu de compartilhamento indisponível – copiar o link funciona.';

  @override
  String get linkCopied => 'Link copiado';

  @override
  String get shareTitle => 'Compartilhar Honey Badger Chess';

  @override
  String get shareIntro =>
      'Envie o app para os amigos – ou deixe que escaneiem o QR code. O app escolhido só abre quando você toca.';

  @override
  String get shareMoreApps => 'Mais apps (menu de compartilhamento)';

  @override
  String get shareNoLinkApps =>
      'Instagram, TikTok e Telegram não têm link de compartilhamento próprio. Eles só aparecem no menu de compartilhamento se estiverem instalados no aparelho.';

  @override
  String get copyLink => 'Copiar link';

  @override
  String get shareQrHint =>
      'Escaneie com a câmera do celular para abrir o app.\nO QR code é gerado no seu aparelho.';

  @override
  String qrCodeSemantics(String data) {
    return 'QR code: $data';
  }

  @override
  String get getOnPhoneTitle => 'Leve para o celular';

  @override
  String get getOnPhoneHint => 'App Android ou como app no iPhone';

  @override
  String get androidDownload => 'Baixar app Android';

  @override
  String get androidInstallHelp =>
      'Abra o arquivo e depois toque em \"Instalar\". O Android pergunta uma vez se o navegador pode instalar apps – isso é normal para apps de fora da Play Store. Sem conta, sem anúncios.';

  @override
  String get androidOld32bit =>
      'Celular mais antigo (32 bits)? Use esta versão';

  @override
  String get allVersionsChecksums =>
      'Todas as versões + somas de verificação (SHA-256)';

  @override
  String get iosHeading => 'iPhone e iPad';

  @override
  String get iosInstallHelp =>
      'Abra esta página no Safari → ícone Compartilhar (quadrado com seta) → \"Adicionar à Tela de Início\". O app então abre como um app normal, sem barra de endereço.';

  @override
  String get noDownloadHeading => 'Sem download (qualquer celular)';

  @override
  String get noDownloadHelp =>
      'Android/Chrome: menu ⋮ → \"Instalar app\" ou \"Adicionar à tela inicial\".';

  @override
  String get laptopToPhoneHeading => 'Do notebook para o celular';

  @override
  String get scanWithCamera => 'Escaneie com a câmera do celular:';

  @override
  String qrToAppAddress(String url) {
    return 'QR code para o endereço do app $url';
  }

  @override
  String get legalTitle => 'Jurídico';

  @override
  String get legalPrivacy => 'Privacidade';

  @override
  String get legalImprint => 'Aviso legal (Impressum)';

  @override
  String get legalLicenses => 'Licenças de código aberto';

  @override
  String get legalGermanBinding =>
      'Este texto está disponível apenas em alemão. A versão alemã é a juridicamente vinculativa.';

  @override
  String get languageTitle => 'Idioma';

  @override
  String get languageDevice => 'Idioma do aparelho';

  @override
  String get languageSearchHint => 'Buscar idioma …';

  @override
  String get languageNoMatch => 'Nenhum idioma encontrado';

  @override
  String get supportTitle => 'Apoiar Honey Badger Chess';

  @override
  String get supportBody =>
      'O app é gratuito e sem anúncios. As partidas online funcionam diretamente entre os aparelhos. Se mesmo assim você quiser deixar algo, pode fazer uma doação voluntária pelo PayPal:';

  @override
  String get copyFailedSelectLink =>
      'Não foi possível copiar – selecione o link';

  @override
  String get startVsBadger => 'Contra o Texugo';

  @override
  String get startVsBadgerHint => 'Contra o computador · 3 níveis';

  @override
  String get startTwoPlayers => 'A dois';

  @override
  String get startTwoPlayersHint => 'Um aparelho, jogando por vez';

  @override
  String get startOnline => 'Online – direto';

  @override
  String get startOnlineHint =>
      'Sem servidor nem conta, criptografado ponta a ponta';

  @override
  String get startCipherHint => 'Esconder texto numa partida';

  @override
  String get startShare => 'Compartilhar';

  @override
  String get startSupport => 'Apoiar';

  @override
  String get themeDark => 'Escuro';

  @override
  String get themeLight => 'Claro';

  @override
  String get soundOn => 'Som ligado';

  @override
  String get soundOff => 'Som desligado';

  @override
  String get startTagline => 'Xadrez com mordida. De aparelho para aparelho.';

  @override
  String get logoSemantics =>
      'Logo: texugo-do-mel diante de um cavalo de xadrez';

  @override
  String updateTitel(String version) {
    return 'Nova versão $version disponível';
  }

  @override
  String get updateText =>
      'O navegador baixa o arquivo. Depois abra-o e toque em “Instalar”.';

  @override
  String get updateJetzt => 'Atualizar agora';

  @override
  String get updateSpaeter => 'Mais tarde';

  @override
  String get onlineWaitingPeer => 'Aguardando o app do outro jogador …';

  @override
  String get onlineStatusUpdateBoth => 'Os dois precisam atualizar o app';

  @override
  String get onlineUpdateBothTitle => 'Versões diferentes do app';

  @override
  String get onlineUpdateBothBody =>
      'O outro app tem uma versão mais antiga ou mais nova. Para evitar lances errados, a partida não é jogada. Os dois devem atualizar o app e conectar de novo.';

  @override
  String get onlineDesync =>
      'Os dois tabuleiros não coincidem mais. A partida foi encerrada para evitar lances errados.';

  @override
  String get onlineMoreActions => 'Mais ações';

  @override
  String get onlineOfferDraw => 'Propor empate';

  @override
  String get onlineDrawOfferPending =>
      'Empate proposto – aguardando resposta …';

  @override
  String get onlineDrawOfferTitle => 'Proposta de empate';

  @override
  String get onlineDrawOfferBody => 'O outro jogador propõe empate. Aceitar?';

  @override
  String get onlineAccept => 'Aceitar';

  @override
  String get onlineDecline => 'Recusar';

  @override
  String get onlineDrawAgreed => 'Empate acordado.';

  @override
  String get onlineDrawDeclined => 'Sua proposta de empate foi recusada.';

  @override
  String get onlineRequestUndo => 'Pedir para desfazer lance';

  @override
  String get onlineUndoPending => 'Pedido enviado – aguardando resposta …';

  @override
  String get onlineUndoRequestTitle => 'Pedido para desfazer';

  @override
  String get onlineUndoRequestBody =>
      'O outro jogador quer desfazer o último lance dele. Você concorda?';

  @override
  String get onlineUndoDone => 'Lance desfeito.';

  @override
  String get onlineUndoDeclined =>
      'Seu pedido para desfazer o lance foi recusado.';

  @override
  String get onlineOfferExpired => 'A proposta não vale mais.';

  @override
  String get promotionTitle => 'Promover a …';

  @override
  String get aiColorChoice => 'Escolher cor';

  @override
  String get aiColorWhite => 'Jogar de brancas';

  @override
  String get aiColorBlack => 'Jogar de pretas';

  @override
  String get aiColorRandom => 'Cor aleatória';

  @override
  String gameYouPlayBlack(String level) {
    return 'Você joga de pretas (embaixo) · Nível: $level';
  }

  @override
  String get shareCode => 'Compartilhar código';

  @override
  String announceMove(String piece, String square) {
    return '$piece para $square';
  }

  @override
  String announceCapture(String piece, String square) {
    return '$piece captura em $square';
  }

  @override
  String announceCastleShort(String side) {
    return '$side: roque pequeno';
  }

  @override
  String announceCastleLong(String side) {
    return '$side: roque grande';
  }

  @override
  String announcePromotion(String move, String piece) {
    return '$move, promoção a $piece';
  }

  @override
  String announceCheck(String move) {
    return '$move. Xeque!';
  }

  @override
  String announceCheckmate(String move) {
    return '$move. Xeque-mate.';
  }

  @override
  String announceStalemate(String move) {
    return '$move. Afogamento – empate.';
  }

  @override
  String get connHelpTitle => 'Como se conectar';

  @override
  String get connHelpStep1 =>
      '1. Uma pessoa convida e envia seu código de convite para a outra, por exemplo usando Compartilhar ou Copiar.';

  @override
  String get connHelpStep2 =>
      '2. A outra pessoa entra, cola o código e envia de volta o código de resposta.';

  @override
  String get connHelpStep3 =>
      '3. Quem convidou cola o código de resposta e conecta.';

  @override
  String get connHelpStep4 =>
      '4. Os dois comparam o código de segurança, de preferência por telefone ou pessoalmente. Confirmem só se for igual.';

  @override
  String get connHelpNetwork =>
      'Bom saber: para estabelecer a conexão, o app usa o serviço STUN do Google. Ele vê os endereços IP de vocês, mas não os lances nem as mensagens. Em algumas redes (por exemplo, corporativas ou móveis) a conexão não se estabelece; nesse caso, outra rede costuma ajudar, como Wi-Fi em vez de dados móveis.';

  @override
  String get close => 'Fechar';
}
