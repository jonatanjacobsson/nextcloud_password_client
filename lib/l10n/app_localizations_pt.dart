// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get saveLocalCopy => 'salvar senhas localmente?';

  @override
  String get saveViewState => 'Save view state?';

  @override
  String get ignore => 'Ignore';

  @override
  String get relogin => 'Relogin';

  @override
  String get saveConfig => 'Save configuration?';

  @override
  String get userName => 'nome de usuário';

  @override
  String get enterCredentials => 'Por favor, insira suas credenciais';

  @override
  String get password => 'senha';

  @override
  String get serverReached => 'o servidor pode ser acessado.';

  @override
  String get serverNotReached => 'o servidor não pôde ser acessado.';

  @override
  String get checkURLReachability => 'Verifique se o servidor está acessível.';

  @override
  String get enterURL => 'Digite o endereço do servidor!';

  @override
  String get saveCredentials => 'salvar credenciais localmente?';

  @override
  String get continueText => 'Continuar';

  @override
  String get enterMasterPassword => 'Por favor, insira sua senha mestre';

  @override
  String get saveMasterPassword => 'salvar senha mestre?';

  @override
  String get masterPasswordException => 'A senha mestre está incorreta';

  @override
  String get clientPassword => 'senha do cliente';

  @override
  String get enterClientPassword => 'Por favor, insira sua senha de cliente';

  @override
  String get clientPasswordException => 'A senha do cliente está incorreta';

  @override
  String get ignoreMissingCredentials => 'Não mostrar esta mensagem novamente?';

  @override
  String get nameColumn => 'Nome';

  @override
  String get usernameColumn => 'Usuário';

  @override
  String get passwordColumn => 'Senha';

  @override
  String get urlColumn => 'URL';

  @override
  String get detailsColumn => 'Detalhes';

  @override
  String get notesColumn => 'Notas';

  @override
  String get revisionColumn => 'Revisões';

  @override
  String get sharedColumn => 'Compartilhado';

  @override
  String get statusColumn => 'Status';

  @override
  String get systemMenu => 'Sistema';

  @override
  String get systemMenuTooltip => 'Menu para tópicos relacionados ao sistema';

  @override
  String get settingsMenuItem => 'Configurações';

  @override
  String get helpMenu => 'Ajuda';

  @override
  String get helpMenuTooltip => 'Obter ajuda e mais informações';

  @override
  String get onlineHelpMenuItem => 'Ajuda Online';

  @override
  String get donationMenuItem => 'Doar';

  @override
  String get reportIssueMenuItem => 'Reportar um problema';

  @override
  String get aboutMenuItem => 'Sobre';

  @override
  String get accept => 'aceitar';

  @override
  String get logout => 'sair';

  @override
  String get syncRate => 'intervalo de sincronização';

  @override
  String get save => 'salvar';

  @override
  String get about => 'sobre';

  @override
  String get recent => 'recentemente usadas';

  @override
  String get all => 'todas';

  @override
  String get favorites => 'favoritos';

  @override
  String get shared => 'compartilhado';

  @override
  String get tags => 'tags';

  @override
  String get security => 'segurança';

  @override
  String get secure => 'seguro';

  @override
  String get weak => 'fraco';

  @override
  String get breached => 'comprometida';

  @override
  String get sharedWithYou => 'compartilhado com você';

  @override
  String get sharedByYou => 'compartilhado por você';

  @override
  String get passwords => 'senhas';

  @override
  String get folder => 'pasta';

  @override
  String get subfolder => 'subpasta';

  @override
  String get dark => 'Escuro';

  @override
  String get light => 'Claro';

  @override
  String get custom => 'Personalizado';

  @override
  String get addTag => 'adicionar tag';

  @override
  String get expired => 'não seguro (expirado)';

  @override
  String get duplicate => 'não seguro (duplicado)';

  @override
  String get sse1r1 => 'SSEv1r1 Criptografia simples (Gen. 1)';

  @override
  String get ssev1r2 => 'SSEv1r2 Criptografia simples (Gen. 2)';

  @override
  String get ssev2 => 'SSEv2 Criptografia avançada (SSE V2)';

  @override
  String get noEncryption => 'Sem criptografia';

  @override
  String get serverEncryption => 'criptografia do servidor';

  @override
  String get clientEncryption => 'criptografia do cliente';

  @override
  String get id => 'ID';

  @override
  String get lastEdited => 'última edição';

  @override
  String get created => 'criado';

  @override
  String get statistics => 'estatísticas';

  @override
  String get themes => 'Temas';

  @override
  String get login => 'Entrar';

  @override
  String get general => 'Geral';

  @override
  String get share => 'Compartilhar (apenas online)';

  @override
  String get localChangesOverwriteHint =>
      'As alterações são salvas localmente e podem ser sobrescritas pelo servidor novamente em algum momento!';

  @override
  String get passwordRemoteUpdateError =>
      'A senha não pôde ser atualizada remotamente.';

  @override
  String get folderRemoteUpdateError =>
      'A pasta não pôde ser atualizada remotamente.';

  @override
  String get passwordMenu => 'Opções de senha';

  @override
  String get folderMenu => 'Opções de pasta';

  @override
  String get tagMenu => 'Opções de tag';

  @override
  String get createPassword => 'criar senha';

  @override
  String get editPassword => 'editar senha';

  @override
  String get deletePassword => 'excluir senha';

  @override
  String get createFolder => 'criar pasta';

  @override
  String get editFolder => 'editar pasta';

  @override
  String get deleteFolder => 'excluir pasta';

  @override
  String get tag => 'tag';

  @override
  String get deleteTag => 'excluir tag';

  @override
  String get editTag => 'editar tag';

  @override
  String get createTag => 'criar tag';

  @override
  String get initError => 'Ocorreu um erro ao inicializar o aplicativo!';

  @override
  String get installationInstructionGeneral =>
      'Por favor, siga as instruções de instalação!';

  @override
  String get installationInstructionWindows =>
      'Instale o libsodium em C:\\Windows\\System32';

  @override
  String get installationInstructionLinux =>
      'Instale libsodium, libsecret, libjsoncpp e asecret-service!';

  @override
  String get installationInstructionMacOS => 'Instale libsodium!';

  @override
  String get confirmRevisionTitle => 'Restaurar versão?';

  @override
  String get confirmRevisionText => 'Deseja restaurar esta revisão?';

  @override
  String get restore => 'restaurar';

  @override
  String get cancel => 'cancelar';

  @override
  String get create => 'criar';

  @override
  String get folderName => 'nome da pasta';

  @override
  String get languageSelection => 'Escolha um idioma';

  @override
  String get searchPassword => 'pesquisar senha';

  @override
  String get searchUser => 'pesquisar usuário';

  @override
  String get passwordSharedWithYou => 'compartilhou esta senha com você';

  @override
  String get parentFolder => 'pasta pai';

  @override
  String get folderNotEditable => 'A pasta raiz não pode ser editada.';

  @override
  String get folderNotDeletable => 'A pasta raiz não pode ser excluída.';

  @override
  String get notYetImplemented => 'ainda não implementado.';

  @override
  String get folderRemoteDeletionError =>
      'A pasta não pôde ser eliminada remotamente. ';

  @override
  String get rootFolderDeletionError => 'A pasta raiz não pode ser deletada.';

  @override
  String get passwordShareAllowEditing =>
      'Permitir que o usuário receptor edite a senha (atualmente negado).';

  @override
  String get passwordShareDenyEditing =>
      'Negar ao usuário receptor a edição da senha (atualmente permitido).';

  @override
  String get passwordShareAllowSharing =>
      'Permitir que o usuário receptor compartilhe a senha (atualmente negado).';

  @override
  String get passwordShareDenySharing =>
      'Negar ao usuário receptor o compartilhamento da senha (atualmente permitido).';

  @override
  String get deletePasswordShare => 'Excluir o compartilhamento';

  @override
  String get passwordShareExpiration => 'Definir data de expiração';

  @override
  String get loginFlowTimeout => 'The login took too long and is expired';

  @override
  String get sharePasswordWithUserTitle => 'Share password with user';

  @override
  String get sharePasswordWithUserDescription =>
      'Are you sure, you want to share this password with the selected user';

  @override
  String get deleteShareWithUserTitle => 'Delete share with user';

  @override
  String get deleteShareWithUserDescription =>
      'Are you sure, you want to delete the share with the selected user';

  @override
  String get searchUserInShareNotUnique => 'There is no (unique) user.';

  @override
  String get passwordGenerator => 'Password generator';

  @override
  String get generatePassword => 'generate password';

  @override
  String get regeneratePassword => 'generate new password';

  @override
  String get passwordLength => 'length';

  @override
  String get includeLowerCaseLetters => 'lowercase letters (a-z)';

  @override
  String get includeUpperCaseLetters => 'uppercase letters (A-Z)';

  @override
  String get includeNumbers => 'numbers (0-9)';

  @override
  String get includeSpecialCharacters => 'special characters (!?&%...)';

  @override
  String get avoidAmbiguousCharacters =>
      'avoid ambiguous characters (l, 1, O, 0)';

  @override
  String get usePassword => 'use password';

  @override
  String get customThemeColor => 'theme color';

  @override
  String get customThemeDarkMode => 'use dark colors';

  @override
  String get fetchingPasswords => 'fetching passwords...';

  @override
  String get copiedToClipboard => 'Copied!';
}

/// The translations for Portuguese, as used in Brazil (`pt_BR`).
class AppLocalizationsPtBr extends AppLocalizationsPt {
  AppLocalizationsPtBr() : super('pt_BR');

  @override
  String get saveLocalCopy => 'salvar as senhas localmente?';
}
