# Nexctloud Password Client

## About the app
Nextcloud Passwords Client is a Flutter based application to manage passwords from the corresponding
[Nextcloud Passwords](https://apps.nextcloud.com/apps/passwords) app.
The focus  is set to desktop clients, especially linux.<p/>
<img src= "assets/npc_logo.png" height="200" width="200"/>
## Attention
This app is under development and in an early state. A lot of functionality is missing and the UI is not yet optimized.</br>
When using this app you are  just able to retrieve your folders and passwords and navigate between them.
Everything else will be implemented little by little.
## Features
### already implemented
- credentials and folders/passwords are encrypted if/when saved locally
- client can be secured with a password
- check if the entered server can be reached
- login with your user to that server
- login to unsecured and master password secured instance
- save your credentials locally
- auto login if credentials are saved
- relogin if credentials are not saved
- save folders and passwords locally (unsecured)
- when starting the app, folders and passwords are loaded from storage
- folders and passwords are retrieved in background every 10 seconds
- folders are displayed as tree
- passwords are filtered to selected folder

### planned
- display passwords as a table
- provide a settings screen
- change/delete/create folders and passwords
- implement a splashscreen while loading
- general UI / UX improvements
- provide/change themes
- load and display icons
- please open an [issue](https://gitlab.com/j0chn/nextcloud-password-client/-/issues)

### known bugs
- if a masterpassword is used exceptions can be thrown because of an invalid session

## Support
Feel free to </br>
<a href="https://www.buymeacoffee.com/j0chn" target="_blank"><img src="https://cdn.buymeacoffee.com/buttons/default-blue.png" alt="Buy Me A Pizza" height="41" width="174"></a>

## Thanks to
[Jonas Blatt](https://gitlab.com/joleaf/nc-passwords-app/) who provided some templates when I did not progress.  
- Flutter Community supporting me when I stuck 
  - especially Ismail with his helpful attitude and endless patience ;-)
- Marius David Wieschollek helping my with API problems  
- My colleague providing the logo

## Installation
### Linux
Snap release is coming when I found the problem when crafting the snap

### Windows
Build is coming when I have a successfully built snap

## Build your own / contribute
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

