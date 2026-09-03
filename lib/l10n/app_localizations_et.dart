// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Estonian (`et`).
class AppLocalizationsEt extends AppLocalizations {
  AppLocalizationsEt([String locale = 'et']) : super(locale);

  @override
  String get saveLocalCopy =>
      'Kas salvestame salasõnad ka kohalikku arvutisse/seadmesse?';

  @override
  String get saveViewState => 'Kas salvestame vaate oleku?';

  @override
  String get ignore => 'Eira';

  @override
  String get relogin => 'Logi uuesti sisse';

  @override
  String get saveConfig => 'Kas salvestame seadistuse?';

  @override
  String get userName => 'Kasutajanimi';

  @override
  String get enterCredentials => 'Palun sisesta oma kasutajanimi ja salasõna';

  @override
  String get password => 'salasõna';

  @override
  String get serverReached => 'Ühenduse loomine serveriga õnnestus.';

  @override
  String get serverNotReached => 'Ühenduse loomine serveriga ei õnnestunud.';

  @override
  String get checkURLReachability =>
      'Palun kontrolli, kas server töötab ja on võrgust leitav.';

  @override
  String get enterURL => 'Palun sisesta serveri aadress!';

  @override
  String get saveCredentials =>
      'Kas soovid salvestada kasutajanime ja salasõna kohalikul andmekandjal?';

  @override
  String get continueText => 'Jätka';

  @override
  String get enterMasterPassword => 'Palun sisesta üldsalasõna';

  @override
  String get saveMasterPassword => 'Kas salvestame üldsalasõna?';

  @override
  String get masterPasswordException => 'Üldsalasõna on vale';

  @override
  String get clientPassword => 'Kliendi salasõna';

  @override
  String get enterClientPassword => 'Palun sisesta oma kliendi salasõna';

  @override
  String get clientPasswordException => 'Kliendi salasõna on vale';

  @override
  String get ignoreMissingCredentials =>
      'Kas enam ei näita seda sõnumit uuesti?';

  @override
  String get nameColumn => 'Nimi';

  @override
  String get usernameColumn => 'Kasutaja';

  @override
  String get passwordColumn => 'Salasõna';

  @override
  String get urlColumn => 'Võrguaadress';

  @override
  String get detailsColumn => 'Üksikasjad';

  @override
  String get notesColumn => 'Märkused';

  @override
  String get revisionColumn => 'Versioonid';

  @override
  String get sharedColumn => 'Jagatud';

  @override
  String get statusColumn => 'Olek';

  @override
  String get systemMenu => 'Süsteem';

  @override
  String get systemMenuTooltip => 'Menüü süsteemikohase teabe jaoks';

  @override
  String get settingsMenuItem => 'Seadistused';

  @override
  String get helpMenu => 'Abiteave';

  @override
  String get helpMenuTooltip => 'Abiteave ja lisainfo';

  @override
  String get onlineHelpMenuItem => 'Abiteave võrgus';

  @override
  String get donationMenuItem => 'Toeta meid rahaliselt';

  @override
  String get reportIssueMenuItem => 'Teata veast või problemist';

  @override
  String get aboutMenuItem => 'Rakenduse teave';

  @override
  String get accept => 'Nõustu';

  @override
  String get logout => 'Logi välja';

  @override
  String get syncRate => 'Sünkroniseerimise välp';

  @override
  String get save => 'Salvesta';

  @override
  String get about => 'Rakenduse teave';

  @override
  String get recent => 'Hiljuti kasutatud';

  @override
  String get all => 'Kõik';

  @override
  String get favorites => 'Lemmikud';

  @override
  String get shared => 'Jagatud';

  @override
  String get tags => 'Sildid';

  @override
  String get security => 'Turvalisus';

  @override
  String get secure => 'Turvaline';

  @override
  String get weak => 'Nõrk';

  @override
  String get breached => 'Rääderdatud';

  @override
  String get sharedWithYou => 'Jagatud sinuga';

  @override
  String get sharedByYou => 'Jagatud sinu poolt';

  @override
  String get passwords => 'Salasõnad';

  @override
  String get folder => 'Kaust';

  @override
  String get subfolder => 'Alamkaust';

  @override
  String get dark => 'Tume kujundus';

  @override
  String get light => 'Hele kujundus';

  @override
  String get custom => 'Kohandatud';

  @override
  String get addTag => 'Lisa silt';

  @override
  String get expired => 'Ebaturvaline (aegunud)';

  @override
  String get duplicate => 'Ebaturvaline (leidub mitmes kohas)';

  @override
  String get sse1r1 => 'SSEv1r1 lihtkrüptimine (Gen. 1)';

  @override
  String get ssev1r2 => 'SSEv1r2 lihtkrüptimine (Gen. 2)';

  @override
  String get ssev2 => 'SSEv2 täiustatud krüptimine (SSE V2)';

  @override
  String get noEncryption => 'Krüptimata';

  @override
  String get serverEncryption => 'Serveripoolne krüptimine';

  @override
  String get clientEncryption => 'Kliendipoolne krüptimine';

  @override
  String get id => 'Tunnus';

  @override
  String get lastEdited => 'Viimati muudetud';

  @override
  String get created => 'Loodud';

  @override
  String get statistics => 'Statistika';

  @override
  String get themes => 'Kujundused';

  @override
  String get login => 'Logi sisse';

  @override
  String get general => 'Üldist';

  @override
  String get share => 'Jaga (võrguühenduse olemasolul)';

  @override
  String get localChangesOverwriteHint =>
      'Andmed salvestatakse kohalikus andmekogus, mida võidakse serveris leiduvade andmetega vahetevahel üle kirjutada!';

  @override
  String get passwordRemoteUpdateError =>
      'Salasõna uuendamine eemalt ei õnnestunud.';

  @override
  String get folderRemoteUpdateError =>
      'Kausta uuendamine eemalt ei õnnestunud.';

  @override
  String get passwordMenu => 'Salasõna eelistused';

  @override
  String get folderMenu => 'Kausta valikud';

  @override
  String get tagMenu => 'Sildi valikud';

  @override
  String get createPassword => 'Loo salasõna';

  @override
  String get editPassword => 'Muuda salasõna';

  @override
  String get deletePassword => 'Kustuta salasõna';

  @override
  String get createFolder => 'Loo kaust';

  @override
  String get editFolder => 'Muuda kausta';

  @override
  String get deleteFolder => 'Kustuta kaust';

  @override
  String get tag => 'Silt';

  @override
  String get deleteTag => 'Kustuta silt';

  @override
  String get editTag => 'Muuda silti';

  @override
  String get createTag => 'Lisa silt';

  @override
  String get initError =>
      'Rakenduse ettevalmistamisel käivitamiseks tekkis viga!';

  @override
  String get installationInstructionGeneral => 'Palun järgi paigaldusjuhendit!';

  @override
  String get installationInstructionWindows =>
      'Windowsis palun paigalda libsodium teek C:\\Windows\\System32 kausta';

  @override
  String get installationInstructionLinux =>
      'Linuxis palun paigalda libsodium, libsecret, libjsoncpp ja asecret-service teegid!';

  @override
  String get installationInstructionMacOS =>
      'MacOS-is palun paigalda libsodium teek!';

  @override
  String get confirmRevisionTitle => 'Kas taastame selle versiooni?';

  @override
  String get confirmRevisionText => 'Kas sa soovid selle versiooni taastada?';

  @override
  String get restore => 'Taasta';

  @override
  String get cancel => 'Katkesta';

  @override
  String get create => 'Loo';

  @override
  String get folderName => 'Kausta nimi';

  @override
  String get languageSelection => 'Vali keel';

  @override
  String get searchPassword => 'otsi salasõna';

  @override
  String get searchUser => 'otsi kasutajanime';

  @override
  String get passwordSharedWithYou => 'jagas seda salasõna sinuga';

  @override
  String get parentFolder => 'ülemkaust';

  @override
  String get folderNotEditable => 'Juurkausta ei saa muuta.';

  @override
  String get folderNotDeletable => 'Juurkausta ei saa kustutada.';

  @override
  String get notYetImplemented => 'Pole veel implementeeritud.';

  @override
  String get folderRemoteDeletionError =>
      'Kausta eemalt kustutamine ei õnnestunud. ';

  @override
  String get rootFolderDeletionError => 'Juurkausta ei saa kustutada.';

  @override
  String get passwordShareAllowEditing =>
      'Luba salasõna saajal seda muuta (hetkel pole lubatud).';

  @override
  String get passwordShareDenyEditing =>
      'Keela salasõna saajal seda muuta (hetkel on lubatud).';

  @override
  String get passwordShareAllowSharing =>
      'Luba salasõna saajal seda jagada (hetkel pole lubatud).';

  @override
  String get passwordShareDenySharing =>
      'Keela salasõna saajal seda jagada (hetkel on lubatud).';

  @override
  String get deletePasswordShare => 'Lõpeta jagamine';

  @override
  String get passwordShareExpiration => 'Määra aegumiskuupäev';

  @override
  String get loginFlowTimeout =>
      'Sisselogimine kestis liiga kaua ja on nüüd aegunud';

  @override
  String get sharePasswordWithUserTitle => 'Salasõna jagamine muu kasutajaga';

  @override
  String get sharePasswordWithUserDescription =>
      'Kas oled kindel, et soovid seda salasõna jagada valitud kasutajaga';

  @override
  String get deleteShareWithUserTitle => 'Kasutajale jagamise kustutamine';

  @override
  String get deleteShareWithUserDescription =>
      'Kas oled kindel, et soovid selle salasõna jagamise valitud kasutajale lõpetada';

  @override
  String get searchUserInShareNotUnique => 'Pole (unikaalset) kasutajat.';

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
