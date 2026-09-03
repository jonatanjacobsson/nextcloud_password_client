import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_br.dart';
import 'app_localizations_cs.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_et.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_gl.dart';
import 'app_localizations_hr.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_nb.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_sl.dart';
import 'app_localizations_ta.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('br'),
    Locale('cs'),
    Locale('de'),
    Locale('en'),
    Locale('et'),
    Locale('fr'),
    Locale('gl'),
    Locale('hr'),
    Locale('it'),
    Locale('ja'),
    Locale('nb'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('pt', 'BR'),
    Locale('sl'),
    Locale('ta'),
    Locale('tr'),
    Locale('uk'),
    Locale('zh'),
  ];

  /// Check if a local copy shall be created (as fallback in case the server is not reachable).
  ///
  /// In en, this message translates to:
  /// **'save passwords locally?'**
  String get saveLocalCopy;

  /// Check if a the view state (selected node, box size) shall be saved.
  ///
  /// In en, this message translates to:
  /// **'Save view state?'**
  String get saveViewState;

  /// ignore
  ///
  /// In en, this message translates to:
  /// **'Ignore'**
  String get ignore;

  /// Relogin
  ///
  /// In en, this message translates to:
  /// **'Relogin'**
  String get relogin;

  /// Check if a the configuration shall be saved.
  ///
  /// In en, this message translates to:
  /// **'Save configuration?'**
  String get saveConfig;

  /// name of the login user
  ///
  /// In en, this message translates to:
  /// **'username'**
  String get userName;

  /// title for popup to enter the credentials
  ///
  /// In en, this message translates to:
  /// **'Please enter your credentials'**
  String get enterCredentials;

  /// password
  ///
  /// In en, this message translates to:
  /// **'password'**
  String get password;

  /// status message when the given URL could be reached.
  ///
  /// In en, this message translates to:
  /// **'the server could be reached.'**
  String get serverReached;

  /// status message when the given URL could not be reached.
  ///
  /// In en, this message translates to:
  /// **'the server could not be reached.'**
  String get serverNotReached;

  /// check wether the server can be reached or not.
  ///
  /// In en, this message translates to:
  /// **'Check if the server is reachable.'**
  String get checkURLReachability;

  /// prompt that the user hast to enter the server URL.
  ///
  /// In en, this message translates to:
  /// **'Enter server address!'**
  String get enterURL;

  /// checkbox if the user wants to save the credentials on local hard drive
  ///
  /// In en, this message translates to:
  /// **'save credentials locally?'**
  String get saveCredentials;

  /// No description provided for @continueText.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueText;

  /// title for popup to enter the masterpassword
  ///
  /// In en, this message translates to:
  /// **'Please enter your masterpassword'**
  String get enterMasterPassword;

  /// label for the checkbox if the master password shall be saved
  ///
  /// In en, this message translates to:
  /// **'save master password?'**
  String get saveMasterPassword;

  /// the entered masterpassword is not valid
  ///
  /// In en, this message translates to:
  /// **'The masterpassword is wrong'**
  String get masterPasswordException;

  /// password to secure the client itself
  ///
  /// In en, this message translates to:
  /// **'client password'**
  String get clientPassword;

  /// title for popup to enter the client password
  ///
  /// In en, this message translates to:
  /// **'Please enter your client password'**
  String get enterClientPassword;

  /// the entered client password is not valid
  ///
  /// In en, this message translates to:
  /// **'The client password is wrong'**
  String get clientPasswordException;

  /// ignore missing credentials and work with local data if available
  ///
  /// In en, this message translates to:
  /// **'Do not show this message again?'**
  String get ignoreMissingCredentials;

  /// No description provided for @nameColumn.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get nameColumn;

  /// User for the password
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get usernameColumn;

  /// the password itself
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordColumn;

  /// Url to the website of the password
  ///
  /// In en, this message translates to:
  /// **'URL'**
  String get urlColumn;

  /// Details to the password
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get detailsColumn;

  /// Notes to the password
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notesColumn;

  /// Revisions to the password
  ///
  /// In en, this message translates to:
  /// **'Revisions'**
  String get revisionColumn;

  /// Is the password shared with other users
  ///
  /// In en, this message translates to:
  /// **'Shared'**
  String get sharedColumn;

  /// The passwords security status (secure, unsecure...)
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get statusColumn;

  /// String for the menu bar to display system
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get systemMenu;

  /// Tooltip for menuButton for system related topics
  ///
  /// In en, this message translates to:
  /// **'Menu for system related topics'**
  String get systemMenuTooltip;

  /// String for the menu item to display settings
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsMenuItem;

  /// No description provided for @helpMenu.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get helpMenu;

  /// Tooltip for menuButton for help and further information
  ///
  /// In en, this message translates to:
  /// **'Get help and further information'**
  String get helpMenuTooltip;

  /// String for the menu item to display Online-Help
  ///
  /// In en, this message translates to:
  /// **'Online-Help'**
  String get onlineHelpMenuItem;

  /// String for the menu item to display Donate
  ///
  /// In en, this message translates to:
  /// **'Donate'**
  String get donationMenuItem;

  /// String for the menu item to display Report an issue
  ///
  /// In en, this message translates to:
  /// **'Report an issue'**
  String get reportIssueMenuItem;

  /// String for the menu item to display About
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get aboutMenuItem;

  /// accept
  ///
  /// In en, this message translates to:
  /// **'accept'**
  String get accept;

  /// logout from server
  ///
  /// In en, this message translates to:
  /// **'logout'**
  String get logout;

  /// time between object retrieval from server
  ///
  /// In en, this message translates to:
  /// **'synchronisation interval'**
  String get syncRate;

  /// save
  ///
  /// In en, this message translates to:
  /// **'save'**
  String get save;

  /// about the app
  ///
  /// In en, this message translates to:
  /// **'about'**
  String get about;

  /// recently used passwords
  ///
  /// In en, this message translates to:
  /// **'recently used'**
  String get recent;

  /// all passwords
  ///
  /// In en, this message translates to:
  /// **'all'**
  String get all;

  /// favorites passwords
  ///
  /// In en, this message translates to:
  /// **'favorites'**
  String get favorites;

  /// shared passwords
  ///
  /// In en, this message translates to:
  /// **'shared'**
  String get shared;

  /// tags of passwords
  ///
  /// In en, this message translates to:
  /// **'tags'**
  String get tags;

  /// security level of passwords
  ///
  /// In en, this message translates to:
  /// **'security'**
  String get security;

  /// security level 'secure' of passwords
  ///
  /// In en, this message translates to:
  /// **'secure'**
  String get secure;

  /// security level 'weak' of passwords
  ///
  /// In en, this message translates to:
  /// **'weak'**
  String get weak;

  /// security level 'breached' of passwords
  ///
  /// In en, this message translates to:
  /// **'breached'**
  String get breached;

  /// passwords someone shared with you
  ///
  /// In en, this message translates to:
  /// **'shared with you'**
  String get sharedWithYou;

  /// passwords you shared with someone
  ///
  /// In en, this message translates to:
  /// **'shared by you'**
  String get sharedByYou;

  /// passwords
  ///
  /// In en, this message translates to:
  /// **'passwords'**
  String get passwords;

  /// folder
  ///
  /// In en, this message translates to:
  /// **'folder'**
  String get folder;

  /// subfolder
  ///
  /// In en, this message translates to:
  /// **'subfolder'**
  String get subfolder;

  /// dark theme
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get dark;

  /// light theme
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get light;

  /// custom theme
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get custom;

  /// add tag to password
  ///
  /// In en, this message translates to:
  /// **'add tag'**
  String get addTag;

  /// the password is unsecure because it has not been changed in a long time
  ///
  /// In en, this message translates to:
  /// **'unsecure (expired)'**
  String get expired;

  /// the password is unsecure because it already use elsewhere
  ///
  /// In en, this message translates to:
  /// **'unsecure (duplicate)'**
  String get duplicate;

  /// SSEv1r1 Simple encryption (Gen. 1)
  ///
  /// In en, this message translates to:
  /// **'SSEv1r1 Simple encryption (Gen. 1)'**
  String get sse1r1;

  /// SSEv1r2 Simple encryption (Gen. 2)
  ///
  /// In en, this message translates to:
  /// **'SSEv1r2 Simple encryption (Gen. 2)'**
  String get ssev1r2;

  /// SSEv2 Advanced encryption (SSE V2)
  ///
  /// In en, this message translates to:
  /// **'SSEv2 Advanced encryption (SSE V2)'**
  String get ssev2;

  /// No description provided for @noEncryption.
  ///
  /// In en, this message translates to:
  /// **'No encryption'**
  String get noEncryption;

  /// server encryption
  ///
  /// In en, this message translates to:
  /// **'server encryption'**
  String get serverEncryption;

  /// client encryption
  ///
  /// In en, this message translates to:
  /// **'client encryption'**
  String get clientEncryption;

  /// ID
  ///
  /// In en, this message translates to:
  /// **'ID'**
  String get id;

  /// last edited
  ///
  /// In en, this message translates to:
  /// **'last edited'**
  String get lastEdited;

  /// created
  ///
  /// In en, this message translates to:
  /// **'created'**
  String get created;

  /// statistical password details
  ///
  /// In en, this message translates to:
  /// **'statistics'**
  String get statistics;

  /// themes
  ///
  /// In en, this message translates to:
  /// **'Themes'**
  String get themes;

  /// login
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// general password details
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get general;

  /// manage password shares
  ///
  /// In en, this message translates to:
  /// **'Share (only online)'**
  String get share;

  /// the change could not be processed by the api. Eventually the local changes will be overwritten when data is received from server in background process
  ///
  /// In en, this message translates to:
  /// **'The changes are saved locally and might be overwritten from server again at some time!'**
  String get localChangesOverwriteHint;

  /// the password could not be updated by the api.
  ///
  /// In en, this message translates to:
  /// **'The password could not be updated remotely.'**
  String get passwordRemoteUpdateError;

  /// the folder could not be updated by the api.
  ///
  /// In en, this message translates to:
  /// **'The folder could not be updated remotely.'**
  String get folderRemoteUpdateError;

  /// menu for password options
  ///
  /// In en, this message translates to:
  /// **'Password options'**
  String get passwordMenu;

  /// menu for folder options
  ///
  /// In en, this message translates to:
  /// **'Folder options'**
  String get folderMenu;

  /// menu for tag options
  ///
  /// In en, this message translates to:
  /// **'Tag options'**
  String get tagMenu;

  /// menu entry for creating a password
  ///
  /// In en, this message translates to:
  /// **'create password'**
  String get createPassword;

  /// menu entry for editing a password
  ///
  /// In en, this message translates to:
  /// **'edit password'**
  String get editPassword;

  /// menu entry for deleting a password
  ///
  /// In en, this message translates to:
  /// **'delete password'**
  String get deletePassword;

  /// menu entry for creating a folder
  ///
  /// In en, this message translates to:
  /// **'create folder'**
  String get createFolder;

  /// menu entry for editing a folder
  ///
  /// In en, this message translates to:
  /// **'edit folder'**
  String get editFolder;

  /// menu entry for deleting a folder
  ///
  /// In en, this message translates to:
  /// **'delete folder'**
  String get deleteFolder;

  /// tag
  ///
  /// In en, this message translates to:
  /// **'tag'**
  String get tag;

  /// menu entry for deleting a tag
  ///
  /// In en, this message translates to:
  /// **'delete tag'**
  String get deleteTag;

  /// menu entry for editing a tag
  ///
  /// In en, this message translates to:
  /// **'edit tag'**
  String get editTag;

  /// menu entry for creating a tag
  ///
  /// In en, this message translates to:
  /// **'create tg'**
  String get createTag;

  /// There was an error initializing the app. Mostly because of missing dependencies.
  ///
  /// In en, this message translates to:
  /// **'There was an error initializing the app!'**
  String get initError;

  /// Follow installation instruction to get the app running
  ///
  /// In en, this message translates to:
  /// **'Please follow the installation instruction!'**
  String get installationInstructionGeneral;

  /// Install libsodium in C:\Windows\System32
  ///
  /// In en, this message translates to:
  /// **'Install libsodium in C:\\Windows\\System32'**
  String get installationInstructionWindows;

  /// Install libsodium, libsecret, libjsoncpp and a secret-service
  ///
  /// In en, this message translates to:
  /// **'Install libsodium, libsecret, libjsoncpp and asecret-service!'**
  String get installationInstructionLinux;

  /// Install libsodium
  ///
  /// In en, this message translates to:
  /// **'Install libsodium!'**
  String get installationInstructionMacOS;

  /// Title for dialogue to confirm restoring password to chosen revision
  ///
  /// In en, this message translates to:
  /// **'Restore version?'**
  String get confirmRevisionTitle;

  /// Main text for dialogue to confirm restoring password to chosen revision
  ///
  /// In en, this message translates to:
  /// **'Do you want to restore this revision?'**
  String get confirmRevisionText;

  /// button for dialouge to restore password to revision
  ///
  /// In en, this message translates to:
  /// **'restore'**
  String get restore;

  /// cancel
  ///
  /// In en, this message translates to:
  /// **'cancel'**
  String get cancel;

  /// create
  ///
  /// In en, this message translates to:
  /// **'create'**
  String get create;

  /// name of the folder
  ///
  /// In en, this message translates to:
  /// **'folder name'**
  String get folderName;

  /// Title for language selection
  ///
  /// In en, this message translates to:
  /// **'Choose a language'**
  String get languageSelection;

  /// Label for password search input field
  ///
  /// In en, this message translates to:
  /// **'search password'**
  String get searchPassword;

  /// Label for the user search field
  ///
  /// In en, this message translates to:
  /// **'search user'**
  String get searchUser;

  /// text for the password share information
  ///
  /// In en, this message translates to:
  /// **'shared this password with you'**
  String get passwordSharedWithYou;

  /// text for the selection of the parent folder
  ///
  /// In en, this message translates to:
  /// **'parent folder'**
  String get parentFolder;

  /// Notification if the user wants to edit the root folde
  ///
  /// In en, this message translates to:
  /// **'The root folder can\'t be edited.'**
  String get folderNotEditable;

  /// Notification if the user wants to edit the root folde
  ///
  /// In en, this message translates to:
  /// **'The root folder can\'t be deleted.'**
  String get folderNotDeletable;

  /// Notification if some logic is not yet implemented.
  ///
  /// In en, this message translates to:
  /// **'not yet implemented.'**
  String get notYetImplemented;

  /// The folder could not be deleted by the API.
  ///
  /// In en, this message translates to:
  /// **'The folder could not be deleted remotely. '**
  String get folderRemoteDeletionError;

  /// The root folder can and may not be deleted!
  ///
  /// In en, this message translates to:
  /// **'The root folder can\'t be deleted.'**
  String get rootFolderDeletionError;

  /// The password is currenly not editable and will be, after the button is pressed
  ///
  /// In en, this message translates to:
  /// **'Allow the receiving user to edit the password (currently denied).'**
  String get passwordShareAllowEditing;

  /// The password is currenly editable and won't be, after the button is pressed
  ///
  /// In en, this message translates to:
  /// **'Deny the receiving user to edit the password (currently allowed).'**
  String get passwordShareDenyEditing;

  /// The password is currenly not shareable and will be, after the button is pressed
  ///
  /// In en, this message translates to:
  /// **'Allow the receiving user to share the password (currently denied).'**
  String get passwordShareAllowSharing;

  /// The password is currenly shareable and won't be, after the button is pressed
  ///
  /// In en, this message translates to:
  /// **'Deny the receiving user to share the password (currently allowed).'**
  String get passwordShareDenySharing;

  /// Stop sharing the password
  ///
  /// In en, this message translates to:
  /// **'Delete the share'**
  String get deletePasswordShare;

  /// Set expiration date of a share
  ///
  /// In en, this message translates to:
  /// **'Set expiration date'**
  String get passwordShareExpiration;

  /// If the login via nextcloud flow takes more than 20 minutes
  ///
  /// In en, this message translates to:
  /// **'The login took too long and is expired'**
  String get loginFlowTimeout;

  /// Title for the dialog to share the password with another user
  ///
  /// In en, this message translates to:
  /// **'Share password with user'**
  String get sharePasswordWithUserTitle;

  /// description for the dialog to share the password with another user
  ///
  /// In en, this message translates to:
  /// **'Are you sure, you want to share this password with the selected user'**
  String get sharePasswordWithUserDescription;

  /// Title for the dialog to delete the share with the selected user
  ///
  /// In en, this message translates to:
  /// **'Delete share with user'**
  String get deleteShareWithUserTitle;

  /// description for the dialog to delete the share with the selected user
  ///
  /// In en, this message translates to:
  /// **'Are you sure, you want to delete the share with the selected user'**
  String get deleteShareWithUserDescription;

  /// When searching for a user in the share tab and pressign enter, if there is no user or no unique one
  ///
  /// In en, this message translates to:
  /// **'There is no (unique) user.'**
  String get searchUserInShareNotUnique;

  /// Title of the password generator dialog
  ///
  /// In en, this message translates to:
  /// **'Password generator'**
  String get passwordGenerator;

  /// Tooltip of the button that opens the password generator
  ///
  /// In en, this message translates to:
  /// **'generate password'**
  String get generatePassword;

  /// Tooltip of the button that generates another random password
  ///
  /// In en, this message translates to:
  /// **'generate new password'**
  String get regeneratePassword;

  /// Label for the desired length of the generated password
  ///
  /// In en, this message translates to:
  /// **'length'**
  String get passwordLength;

  /// Option to include lowercase letters in the generated password
  ///
  /// In en, this message translates to:
  /// **'lowercase letters (a-z)'**
  String get includeLowerCaseLetters;

  /// Option to include uppercase letters in the generated password
  ///
  /// In en, this message translates to:
  /// **'uppercase letters (A-Z)'**
  String get includeUpperCaseLetters;

  /// Option to include numbers in the generated password
  ///
  /// In en, this message translates to:
  /// **'numbers (0-9)'**
  String get includeNumbers;

  /// Option to include special characters in the generated password
  ///
  /// In en, this message translates to:
  /// **'special characters (!?&%...)'**
  String get includeSpecialCharacters;

  /// Option to exclude characters that are easily confused with each other from the generated password
  ///
  /// In en, this message translates to:
  /// **'avoid ambiguous characters (l, 1, O, 0)'**
  String get avoidAmbiguousCharacters;

  /// Button that applies the generated password to the password field
  ///
  /// In en, this message translates to:
  /// **'use password'**
  String get usePassword;

  /// Label for the color picker of the custom theme
  ///
  /// In en, this message translates to:
  /// **'theme color'**
  String get customThemeColor;

  /// Checkbox that switches the custom theme to the dark palette
  ///
  /// In en, this message translates to:
  /// **'use dark colors'**
  String get customThemeDarkMode;

  /// Shown over the skeleton list while the passwords are being loaded
  ///
  /// In en, this message translates to:
  /// **'fetching passwords...'**
  String get fetchingPasswords;

  /// Bubble shown above a password grid cell right after double clicking it copied its value
  ///
  /// In en, this message translates to:
  /// **'Copied!'**
  String get copiedToClipboard;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'br',
    'cs',
    'de',
    'en',
    'et',
    'fr',
    'gl',
    'hr',
    'it',
    'ja',
    'nb',
    'nl',
    'pl',
    'pt',
    'sl',
    'ta',
    'tr',
    'uk',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'pt':
      {
        switch (locale.countryCode) {
          case 'BR':
            return AppLocalizationsPtBr();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'br':
      return AppLocalizationsBr();
    case 'cs':
      return AppLocalizationsCs();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'et':
      return AppLocalizationsEt();
    case 'fr':
      return AppLocalizationsFr();
    case 'gl':
      return AppLocalizationsGl();
    case 'hr':
      return AppLocalizationsHr();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'nb':
      return AppLocalizationsNb();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'sl':
      return AppLocalizationsSl();
    case 'ta':
      return AppLocalizationsTa();
    case 'tr':
      return AppLocalizationsTr();
    case 'uk':
      return AppLocalizationsUk();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
