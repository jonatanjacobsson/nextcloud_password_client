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

<ul>
<li>client can be secured with a password</li>
<li>check if the entered server can be reached</li>
<li>login with your user to that server</li>
<li>login to unsecured and master password secured instance</li>
<li>save your credentials locally(unsecured)</li>
<li>auto login if credentials are saved</li>
<li>save folders and passwords locally (unsecured)</li>
<li>when starting folders and passwords are loaded from storage</li>
<li>folders and passwords are retrieved in background every 10 seconds</li>
<li>folders are displayed as tree</li>
<li>passwords are filtered to selected folder</li>
</ul>

### planned
<ul>
<li>secure credentials and folders/passwords when saved locally</li>
<li>display passwords as a table</li>
<li>provide a settings screen</li>
<li>change/delete/create folders and passwords</li>
<li>implement a splashscreen while loading</li>
<li>general UI / UX improvements</li>
<li>provide/change themes</li>
<li>load and display icons</li>
<li>what you suggest</li>
</ul>

### known bugs
<ul>
<li>if a masterpassword is used exceptions can be thrown because of an invalid session</li>
<li>after restarting the app passwords may be displayed twice</li>
</ul>

## Support
Feel free to </br>
<a href="https://www.buymeacoffee.com/j0chn" target="_blank"><img src="https://cdn.buymeacoffee.com/buttons/default-blue.png" alt="Buy Me A Pizza" height="41" width="174"></a>

## Thanks to
[Jonas Blatt](https://gitlab.com/joleaf/nc-passwords-app/) who provided some templates when I did not progress.</br>
Flutter Community supporting me when I stuck </br>
Marius David Wieschollek helping my with API problems </br>
My colleague providing the logo

## Installation
### Linux
Snap release is coming soon

### Windwos
Build is coming soon

## Build your own / contribute
If you want to build the app on your own you have to install flutter on yout machine.
To do so you can follow [official documentation](https://flutter.dev/docs/get-started/install)
Rest of the guide follows