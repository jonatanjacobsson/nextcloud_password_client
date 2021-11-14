# Nexctloud Password Client

## About the app
Nextcloud Passwords Client is a Flutter based application to manage passwords from the corresponding
[Nextcloud Passwords](https://apps.nextcloud.com/apps/passwords) app.
The focus  is set to desktop clients, especially linux.<p/>
<img src= "assets/npc_logo.png" height="200" width="200"/>
### Screenshots

<img src= "assets/Screenshot_1.png" height="200" width="200"/>
<img src= "assets/Screenshot_2.png" height="200" width="200"/>
<img src= "assets/Screenshot_3.png" height="200" width="200"/>
<img src= "assets/Screenshot_nextcloud_passwords_client_1.png" height="200" width="200"/>
<img src= "assets/Screenshot_nextcloud_passwords_client_2.png" height="200" width="200"/> 
<img src= "assets/Screenshot_nextcloud_passwords_client_3.png" height="200" width="200"/> 
<img src= "assets/Screenshot_nextcloud_passwords_client_4.png" height="200" width="200"/> 
<img src= "assets/Screenshot_nextcloud_passwords_client_5.png" height="200" width="200"/> 
<img src= "assets/Screenshot_nextcloud_passwords_client_6.png" height="200" width="200"/>  

## Worth mentioning
### repo
the add folder "snap" is not necessary to build your own app. It is just to let you know which dependencies 
are needed for linux and to make the building/publishing more open
### app handling
#### general
If you check whether the given server URL is valid you are able to enter your credentials and do some first settings.
If you change that URL then, it is not checked again or handled in any way. If you can't login,
because the URL is not reachable you will still get a "credential error".

If you do not save your credentials but your passwords (using "use local copy"), on the next start a popup will
appear asking for your credentials. Here you are able to change the account but in the first moment you will 
still see the old accounts' passwords / folder.  
Additionally, all your changes to the password are done locally. If you login at a later point, 
your local changes will be overwritten and lost.
#### progress related
As there is no way to logout yet, you have to delete the hive files from your documents' folder 
(the application specific subfolder is "nextcloud-password-client").  
Here you can delete credentials to "relogin", delete passwords / folder to "reretrieve" or delete the config,
which lets you reenter the login screen at startup.  

## Attention
This app is under development and in an early state. A lot of functionality is missing and the UI is not yet optimized.</br>
When using this app you are  just able to retrieve your folders and passwords and navigate between them.
Everything else will be implemented little by little.
## Features
### already implemented
- switching between light and dark theme
- logout function
- set refresh interval (synchronization of passwords and folders)
- credentials and folders/passwords are encrypted if/when saved locally
- client can be secured with a password
- check if the entered server can be reached
- login with your user to that server
- login to unsecured and master password secured instance
- save your credentials locally
- auto login if credentials are saved
- relogin if credentials are not saved
- save folders and passwords locally
- when starting the app, folders and passwords are loaded from storage
- folders and passwords are retrieved in background every 10 seconds
- folders are displayed as tree
- passwords are displayed as table
- passwords are filtered to selected folder

### planned
- provide a settings screen (first steps are done)
- change/delete/create folders and passwords
- implement a splashscreen while loading
- general UI / UX improvements
- provide/change themes
- load and display icons
- please open an [issue](https://gitlab.com/j0chn/nextcloud-password-client/-/issues)

### known bugs
- In theme settings, when selecting NextCloudTheme nothing happens. When selecting custom or system theme the app crashes.
- When text overflows it is not possible to scroll vertically
- sorting of passwords is not persisted and reloaded ond next startup.
- on windows it may happen that you enter two symbols instead of one (eg. {{ instead of {) (seems to be a problem with desktop support)
- you have to double tap a rows cell to see password details (this is already [issued](https://github.com/bosskmk/pluto_grid/issues/256))

## Support
Feel free to </br>
<a href="https://www.buymeacoffee.com/j0chn" target="_blank"><img src="https://cdn.buymeacoffee.com/buttons/default-blue.png" alt="Buy Me A Pizza" height="41" width="174"></a>

## Thanks to
- [Jonas Blatt](https://gitlab.com/joleaf/nc-passwords-app/) who provided some templates when I did not progress.  
- Flutter Community supporting me when I stuck 
  - especially Ismail with his helpful attitude and endless patience ;-)
- Marius David Wieschollek helping me with API problems  
- My colleague providing the logo

## Installation
### Linux
I will check if providing prebuilt packages will work on other linux maschines and addthem if it works.  
In the meantime you have to build it on your own.  
When I get an answer from [flutter-sap-plugin](https://github.com/canonical/flutter-snap/issues/55) developers, I will continue publishing on snap.  
Flatpak publishes are planned but needs a stable release and no developer builds.

### Windows
You can find the windows msix package in the [repository](https://gitlab.com/j0chn/nextcloud-password-client/-/blob/main/nextcloud_password_client.msix). If a double click installation won't work because of an unknown app type please use the powershell, navigate to the folder containing the msix and run the command : "add-appxpackage".  If you get the error that the app is not trusted plaese check this [guide](https://www.advancedinstaller.com/install-test-certificate-from-msix.html).
Alternativley you can download the [ZIP](https://gitlab.com/j0chn/nextcloud-password-client/-/blob/main/npc_dev_release_20211028.zip) and extract it to any location and run it from there.   
In order to run the app you have to install [libsodium](https://libsodium.gitbook.io/doc/) (if not already done). The [Mingw](https://download.libsodium.org/libsodium/releases/) prebuilds alredy contain the dll file.  
Microsoft Visual C++ 2015-2022 is an additional prerequisite.  

## Build your own / contribute
When pulling / checking out the project please remove the os related folder only if you can't build the project.   
If you have to recreate the OS folder please use  
``` flutter create --platforms=windows . ```  
within the project folder.  

There are changes you need in order to use the bitdojo plugin for the menu bar.   
If you do not want to use provided OS folders please remeber to implement the changes mentioned in
[bitdojos-windows plugin](https://pub.dev/packages/bitsdojo_window).   

If you want to build the app on your own you have to install flutter on your machine.
To do so you can follow [official documentation](https://flutter.dev/docs/get-started/install).  

On Linux you will have to install libsecret and a secret-service.
I got it running with [gnome-keyring](https://wiki.gnome.org/Projects/GnomeKeyring),
but here you have to reenter the password after booting the os once, 
so maybe that popup appears when starting the app. Or you use [QtKeycahin-qt6](https://github.com/frankosterfeld/qtkeychain) 
with [Kwallet](https://community.kde.org/Frameworks).  
But here I got the problem that it did not work after rebooting linux anymore.  
You can check it [here](https://wiki.gnome.org/Projects/Libsecret). You need it to get the package 
[flutter_secure_storage](https://pub.dev/packages/flutter_secure_storage) running 
which is used to store your credentials and passwords / folders securely.  

After you got your machine running and pulled the repo you need to do following commands:  
Enabling Desktop Support:  

``` flutter config enable-linux-desktop ```  

``` flutter config enable-macos-desktop ```  

``` flutter config enable-windows-desktop ```

``` flutter config enable-windows-uwp-desktop ```

Updating flutter packages:  

```flutter pub get```  

running the app:  

```flutter run -d linux```  

```flutter run -d macos```  

```flutter run -d windows```

Building the app:   

```flutter build -d linux```

```flutter build -d macos```

```flutter build -d windows```

