# iOS Projects 💻

[![License: MIT](https://img.shields.io/badge/license-MIT-green)](LICENSE)
![Swift](https://img.shields.io/badge/Swift-5-F05138?logo=swift&logoColor=white)
![iOS](https://img.shields.io/badge/iOS-13%2B-blue?logo=apple)
![UIKit](https://img.shields.io/badge/UI-UIKit-lightgrey)

![Screenshot](Screenshots/iOSApp.jpg)

A collection of 60+ small, self-contained UIKit projects written in Swift. Each folder is one Xcode project that focuses on a single topic, from views and navigation to Core Data, networking, maps, gestures, speech and Touch ID, so you can open one example, run it and read the code in a few minutes.

## What's inside 🎁

- **UI basics:** labels, images, colors, alerts, pickers, toolbars, launch screens
- **Navigation:** segues, navigation and tab bars, multiple view controllers, menus
- **Lists:** table views, search, collection views
- **Data:** UserDefaults, Core Data, delegates, NotificationCenter, JSON APIs
- **Platform features:** MapKit, Touch ID, speech recognition, SiriKit, quick actions, custom keyboards
- **Architecture:** MVC and MVVM examples

## Requirements 📋

- A Mac with Xcode (the projects use the Swift 5 language setting)
- iOS 13.0 or newer, on the simulator or a device

## How to run ▶️

1. Clone the repository and open the folder of the app you want to try.
2. Open its `.xcodeproj` file in Xcode and press **Run**.
3. `CocoaPodsApp`, `JsonApiApp` and `LanguageApp` use CocoaPods (the `Pods` folder is included), so open their `.xcworkspace` file instead.

## Apps 📱 💻 📺 ⌚️

- [Images](Images)
- [Segues](Segues)
- [Gesture Recognizer](GestureRecogziner)
- [Colors](Colors)
- [Launch Screen](LaunchScreen)
- [Alert](AlertProject)
- [Table View](TableViewExample)
- [Core Data](CoreDataExample)
- [MapView](MapView)
- [TouchID](TouchID)
- [Tab Bars](TabExample)
- [IntelligentImage](IntelligentImage)
- [Navigation Bar](NavigationBar)
- [Toolbar](Toolbar)
- [Kronometre](KronometreApp)
- [Klavyeyi Kontrol Etme](KlavyeyiKontrolEtme)
- [ViewController](ViewControllerApp)
- [Table View Example](TableApp)
- [Table View Search](TableViewSearch)
- [Collection View](CollectionViewApp)
- [UIViewControllerLifecycle](UIViewControllerLifecycle)
- [TabBarApp](TabBarApp)
- [SwitchScreens](SwitchScreens)
- [Delegate](DelegateDataSaved)
- [NotificationCenter](NotificationCenter)
- [FindMyAge](FindMyAge)
- [Calculator](Calculator)
- [Animations](Animations)
- [Swipe And Shake App](SwipeAndShakeApp)
- [Swipe Gesture Recognizer](SwipeGestureRecognizer)
- [Alert View](AlertViewApp)
- [Picker View](PickerViewApp)
- [Date Picker](DatePickerViewApp)
- [Web View](WebViewApp)
- [MVC App](MVCApp)
- [MVVM App](MVVMApp)
- [Cocoa Pods App](CocoaPodsApp)
- [Audio Speech Recognition](AudioSpeechRecognition)
- [Speech Recognition](SpeechRecognition)
- [Speech App](SpeechApp)
- [SiriKit](MessageApp)
- [Quick Action](QuickActionApp)
- [Custom Keyboard](CustomKeyboardApp)
- [Prime Number App](FindPrimeNumber)
- [Navigation Menu App](NavigationMenuApp)
- [Bomb Timer App](BombTimer)
- [Language App](LanguageApp)
- [Times Table App](TimesTableApp)
- [UserDefaults App](UserDefaultsApp)
- [Multiple View Controllers](MultipleViewControllers)
- [Controlling The Keyboard](ControllingTheKeyboard)
- [Auto Layout Programmatic](AutoLayoutProgrammatic)
- [CollectionViewApplication](CollectionViewApplication)
- [Auto Layout Example](AutoLayoutExample)
- [Collection View Example](CollectionViewExample)
- [Map App](MapApp)
- [Table View App](TableViewApp)
- [Touch ID App](TouchIDApp)
- [Web Content App](WebContentApp)
- [Web Image App](WebImageApp)


## Application Contents 🖼

- [CollectionViewApplication](CollectionViewApplication) : It is an application related to the use of Collection View. In the application, there are pictures of the famous places of Istanbul. When the pictures are clicked, the larger version of the picture and the name of that place appear in the detail section. The application was tried on iPhone XS Max, iPhone XR and iPhone 8 devices.

<img src="Screenshots/rsm1.png" /> <br>

<img src="Screenshots/rsm2.png" width="250" /> <img src="Screenshots/rsm3.png" width="250" /> <img src="Screenshots/rsm4.png" width="250" /> <br>
<img src="Screenshots/rsm5.png" width="300" /> <img src="Screenshots/rsm6.png" width="300" /> <br>


- [To Do List](ToDoList) : TabView, TableView, Label, Text Field and Button are used in To Do List application. Thanks to the tab, you can switch between pages. When the user adds to the 2nd page and clicks the add button, he is registered in UserDefaults and lists it with the help of TableView on the first screen. The table is updated for each added data. If there is something we do not want in the list, we can delete that component by pulling the cell from right to left. The table is updated again with the deleted element.

<img src="Screenshots/toDoList1.png" width="200" /> <img src="Screenshots/toDoList6.png" width="200" /> <img src="Screenshots/toDoList2.png" width="200" /> <br>
<img src="Screenshots/toDoList3.png" width="200" />  <img src="Screenshots/toDoList4.png" width="200" /> <img src="Screenshots/toDoList5.png" width="200" />


- [Currency App](JsonApiApp) : Currency application is a basic application that instantly takes information with currencies and is displayed to the user. The user can see the code, buy-sell values and name related to the currency. Since the application uses JSON data, [SwiftyJSON](https://github.com/SwiftyJSON/SwiftyJSON) library is used. To be able to execute transactions related to extra HTTP requests [Alamofire](https://github.com/Alamofire/Alamofire) library is used. As an API [Döviz API](https://www.doviz.com/api/v1/currencies/all/latest) used.

<img src="Screenshots/Currency2.png" width="200" /> <img src="Screenshots/Currency3.png" width="200" /> <br>


- [Downloading Web Content](DownloadingWebContent) : Downloading Web Content application enters an address from the web and takes the source code of the page. Regardless of the http or https section in the application, the address that is directly defined is accessed and the source files of the address are displayed on the Consol screen.

<img src="Screenshots/webContent.png" width="500" />


- [Web Kit App](WebViewExample) : If url information is entered using Web Kit, it is entered to the desired site without http or https extension. You can go forward or back in the site with the help of 2 buttons. The url address you go to is updated in the TextField field at the top. In order to log in with http, you should make a small adjustment in Plist section. You can find all of these in detail in the project.

<img src="Screenshots/web1.png" width="200" /> <img src="Screenshots/web2.png" width="200" /> <img src="Screenshots/web3.png" width="200" />


- [Auto Layout](AutoLayout) : Unlike the visual screen, the Auto Layout design is a project created by writing the necessary codes in the code section. In the example, a picture and a label were added. Many features have been added to the added label. Their locations and properties were defined. You can review the picture below:

<img src="Screenshots/autoLayout.png" width="200" />


- [Auto Layout Example](AutoLayoutExample) : The Auto Layout structure is one of the most important structures in iOS programming. You can make great designs in your applications by using 4 features correctly. These properties are: x, y axes and width - height properties. In the example, picture, label and button structures are used. You can review the picture below:

<img src="Screenshots/auto_1.png" width="900" />

## Contributing 🤝

Issues and pull requests are welcome. If an example no longer builds with the current Xcode, please open an issue with the project name and the error.

## Donation 💸

If this project helps you, you can buy me a cup of coffee. ☕

[!["Buy Me A Coffee"](https://www.buymeacoffee.com/assets/img/custom_images/orange_img.png)](https://www.buymeacoffee.com/halilozel1903)


## License ℹ️

Released under the [MIT License](LICENSE).

```
MIT License

Copyright (c) 2022 Halil OZEL

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```
