# iOS Projects

[![CI](https://github.com/halilozel1903/iOSProjects/actions/workflows/ci.yml/badge.svg)](https://github.com/halilozel1903/iOSProjects/actions/workflows/ci.yml)
![Swift 6](https://img.shields.io/badge/Swift-6-F05138?logo=swift&logoColor=white)
![iOS 17+](https://img.shields.io/badge/iOS-17%2B-000000?logo=apple&logoColor=white)
[![License: MIT](https://img.shields.io/badge/license-MIT-green)](LICENSE)

65 small UIKit apps, one topic each. Every folder is an Xcode project of its own that you can open, run and read in a few minutes. The code is short, has comments where something is not obvious, and builds in the Swift 6 language mode without warnings about data races.

<p>
  <img src="docs/screenshots/Calculator.png" alt="Calculator" width="160">
  <img src="docs/screenshots/CollectionViewApplication.png" alt="Places of Istanbul" width="160">
  <img src="docs/screenshots/MapView.png" alt="Saved places" width="160">
  <img src="docs/screenshots/IntelligentImage.png" alt="Image recognition" width="160">
  <img src="docs/screenshots/ToDoList.png" alt="To-do list" width="160">
</p>

## Run an app

1. Clone the repository: `git clone https://github.com/halilozel1903/iOSProjects.git`
2. Open the project in a folder, for example `Calculator/Calculator.xcodeproj`, with Xcode 26 or newer.
3. Pick a simulator with iOS 17 or newer and press Run.

No API keys and no CocoaPods. `SwiftPackageApp` is the only app with a dependency, and Xcode downloads it by itself. To run on a device, choose your team under Signing & Capabilities.

## Apps

[Basics](#basics) · [Layout and navigation](#layout-and-navigation) · [Tables and collections](#tables-and-collections) · [Data and web](#data-and-web) · [Device and system](#device-and-system)

### Basics

| | App | What it shows |
|---|---|---|
| <img src="docs/screenshots/AlertProject.png" alt="Alerts" width="110"> | [Alerts](AlertProject) | `UIAlertController` with a form check and a choice |
| <img src="docs/screenshots/AlertViewApp.png" alt="Alert styles" width="110"> | [Alert styles](AlertViewApp) | Alert, action sheet and the three button styles |
| <img src="docs/screenshots/Animations.png" alt="Animations" width="110"> | [Animations](Animations) | Frame animation, `UIView.animate`, transforms, spring |
| <img src="docs/screenshots/BombTimer.png" alt="Bomb timer" width="110"> | [Bomb timer](BombTimer) | `Timer` with pause, change and reset |
| <img src="docs/screenshots/Calculator.png" alt="Calculator" width="110"> | [Calculator](Calculator) | Logic in a struct, exact math with `Decimal` |
| <img src="docs/screenshots/Colors.png" alt="Colors" width="110"> | [Colors](Colors) | `UIButton.Configuration` and a color animation |
| <img src="docs/screenshots/DatePickerViewApp.png" alt="Date picker" width="110"> | [Date picker](DatePickerViewApp) | `UIDatePicker` as the input view of a field |
| <img src="docs/screenshots/FindMyAge.png" alt="Find my age" width="110"> | [Find my age](FindMyAge) | Input check and `Calendar` |
| <img src="docs/screenshots/FindPrimeNumber.png" alt="Prime numbers" width="110"> | [Prime numbers](FindPrimeNumber) | Number input and a small algorithm |
| <img src="docs/screenshots/Images.png" alt="Images" width="110"> | [Images](Images) | Pictures from the app bundle |
| <img src="docs/screenshots/LaunchScreen.png" alt="Launch screen" width="110"> | [Launch screen](LaunchScreen) | Launch storyboard with a picture |
| <img src="docs/screenshots/PickerViewApp.png" alt="Picker" width="110"> | [Picker](PickerViewApp) | Two columns that depend on each other |
| <img src="docs/screenshots/StopwatchApp.png" alt="Stopwatch" width="110"> | [Stopwatch](StopwatchApp) | `ContinuousClock`, `CADisplayLink` and laps |
| <img src="docs/screenshots/TimesTableApp.png" alt="Times table" width="110"> | [Times table](TimesTableApp) | A slider that drives a table |
| <img src="docs/screenshots/Toolbar.png" alt="Toolbar" width="110"> | [Toolbar](Toolbar) | Bar button items and a task that can be cancelled |

### Layout and navigation

| | App | What it shows |
|---|---|---|
| <img src="docs/screenshots/AutoLayout.png" alt="Auto Layout" width="110"> | [Auto Layout](AutoLayout) | Layout anchors and a layout guide |
| <img src="docs/screenshots/AutoLayoutExample.png" alt="Adaptive layout" width="110"> | [Adaptive layout](AutoLayoutExample) | A stack view that turns with the phone |
| <img src="docs/screenshots/AutoLayoutProgrammatic.png" alt="Constraints in code" width="110"> | [Constraints in code](AutoLayoutProgrammatic) | Animates a constraint |
| <img src="docs/screenshots/MultipleViewControllers.png" alt="Modal screens" width="110"> | [Modal screens](MultipleViewControllers) | Full screen presentation with a flip |
| <img src="docs/screenshots/NavigationBar.png" alt="Navigation bar" width="110"> | [Navigation bar](NavigationBar) | `UINavigationBarAppearance` and a bar button |
| <img src="docs/screenshots/NavigationMenuApp.png" alt="Side menu" width="110"> | [Side menu](NavigationMenuApp) | A menu that slides over the content |
| <img src="docs/screenshots/Segues.png" alt="Segues" width="110"> | [Segues](Segues) | Storyboard segues, `prepare(for:)` and unwind |
| <img src="docs/screenshots/SwitchScreens.png" alt="Sheets" width="110"> | [Sheets](SwitchScreens) | Sheets with half and full height |
| <img src="docs/screenshots/TabBarApp.png" alt="Tab bar" width="110"> | [Tab bar](TabBarApp) | Five tabs and a badge |
| <img src="docs/screenshots/TabExample.png" alt="Tab controllers" width="110"> | [Tab controllers](TabExample) | A table and a profile in tabs |
| <img src="docs/screenshots/UIViewControllerLifecycle.png" alt="Lifecycle" width="110"> | [Lifecycle](UIViewControllerLifecycle) | Logs every call from `viewDidLoad` to `viewDidDisappear` |
| <img src="docs/screenshots/ViewControllerApp.png" alt="Navigation stack" width="110"> | [Navigation stack](ViewControllerApp) | Push, pop and back to the root |
| <img src="docs/screenshots/DelegateDataSaved.png" alt="Delegate" width="110"> | [Delegate](DelegateDataSaved) | Passes a choice back with a delegate |
| <img src="docs/screenshots/NotificationCenter.png" alt="Notification center" width="110"> | [Notification center](NotificationCenter) | Passes a choice with a notification |

### Tables and collections

| | App | What it shows |
|---|---|---|
| <img src="docs/screenshots/CollectionViewApp.png" alt="Symbol grid" width="110"> | [Symbol grid](CollectionViewApp) | Compositional layout and a diffable data source |
| <img src="docs/screenshots/CollectionViewApplication.png" alt="Places of Istanbul" width="110"> | [Places of Istanbul](CollectionViewApplication) | Flow layout, a cell that loads satellite pictures, details |
| <img src="docs/screenshots/CollectionViewExample.png" alt="Horizontal collection" width="110"> | [Horizontal collection](CollectionViewExample) | Selection with `configurationUpdateHandler` |
| <img src="docs/screenshots/TableApp.png" alt="Contacts" width="110"> | [Contacts](TableApp) | A table with a cell class of its own |
| <img src="docs/screenshots/TableViewApp.png" alt="Picture cards" width="110"> | [Picture cards](TableViewApp) | Large cells with a gradient under the caption |
| <img src="docs/screenshots/TableViewExample.png" alt="List and detail" width="110"> | [List and detail](TableViewExample) | Opens a detail screen from a row |
| <img src="docs/screenshots/TableViewSearch.png" alt="Search" width="110"> | [Search](TableViewSearch) | `UISearchController` that ignores accents |
| <img src="docs/screenshots/ToDoList.png" alt="To-do list" width="110"> | [To-do list](ToDoList) | Add, check off, move and delete, saved as JSON |

### Data and web

| | App | What it shows |
|---|---|---|
| <img src="docs/screenshots/CoreDataExample.png" alt="Core Data" width="110"> | [Core Data](CoreDataExample) | Cities with a photo from `PHPickerViewController` |
| <img src="docs/screenshots/UserDefaultsApp.png" alt="User defaults" width="110"> | [User defaults](UserDefaultsApp) | Saves, reads and deletes a value |
| <img src="docs/screenshots/MVCApp.png" alt="MVC" width="110"> | [MVC](MVCApp) | Model, view and controller in three files |
| <img src="docs/screenshots/MVVMApp.png" alt="MVVM" width="110"> | [MVVM](MVVMApp) | A view model that has no UIKit code |
| <img src="docs/screenshots/JsonApiApp.png" alt="JSON API" width="110"> | [JSON API](JsonApiApp) | Live rates of the ECB from [Frankfurter](https://frankfurter.dev) with `Codable` |
| <img src="docs/screenshots/DownloadingWebContent.png" alt="Download" width="110"> | [Download](DownloadingWebContent) | `URLSession` with async/await |
| <img src="docs/screenshots/WebImageApp.png" alt="Image from the web" width="110"> | [Image from the web](WebImageApp) | Downloads an image and keeps it on the disk |
| <img src="docs/screenshots/WebContentApp.png" alt="HTML in the app" width="110"> | [HTML in the app](WebContentApp) | A bundled page and a JavaScript call |
| <img src="docs/screenshots/WebViewApp.png" alt="Web page" width="110"> | [Web page](WebViewApp) | `WKWebView` with a progress bar |
| <img src="docs/screenshots/WebViewExample.png" alt="Browser" width="110"> | [Browser](WebViewExample) | Address field, back and forward |
| <img src="docs/screenshots/SwiftPackageApp.png" alt="Swift package" width="110"> | [Swift package](SwiftPackageApp) | Uses [MBProgressHUD](https://github.com/jdg/MBProgressHUD) with Swift Package Manager |

### Device and system

| | App | What it shows |
|---|---|---|
| <img src="docs/screenshots/GestureRecognizer.png" alt="Tap" width="110"> | [Tap](GestureRecognizer) | Flips a picture when it is tapped |
| <img src="docs/screenshots/SwipeGestureRecognizer.png" alt="Swipe" width="110"> | [Swipe](SwipeGestureRecognizer) | Four swipe directions |
| <img src="docs/screenshots/SwipeAndShakeApp.png" alt="Swipe and shake" width="110"> | [Swipe and shake](SwipeAndShakeApp) | `motionEnded` for shaking |
| <img src="docs/screenshots/ControllingTheKeyboard.png" alt="Keyboard" width="110"> | [Keyboard](ControllingTheKeyboard) | Three ways to close it and `keyboardLayoutGuide` |
| <img src="docs/screenshots/KeyboardForm.png" alt="Form" width="110"> | [Form](KeyboardForm) | A form that stays above the keyboard |
| <img src="docs/screenshots/CustomKeyboardApp.png" alt="Custom keyboard" width="110"> | [Custom keyboard](CustomKeyboardApp) | A keyboard extension with numbers |
| <img src="docs/screenshots/LanguageApp.png" alt="Languages" width="110"> | [Languages](LanguageApp) | String Catalog in English and Turkish |
| <img src="docs/screenshots/QuickActionApp.png" alt="Quick actions" width="110"> | [Quick actions](QuickActionApp) | Shortcuts in the menu of the app icon |
| <img src="docs/screenshots/MessageApp.png" alt="App Intents" width="110"> | [App Intents](MessageApp) | Sends a message with Siri or Shortcuts |
| <img src="docs/screenshots/TouchID.png" alt="Biometrics" width="110"> | [Biometrics](TouchID) | Face ID, Touch ID and what the device has |
| <img src="docs/screenshots/TouchIDApp.png" alt="Locked gallery" width="110"> | [Locked gallery](TouchIDApp) | Unlocks with Face ID or the passcode |
| <img src="docs/screenshots/MapApp.png" alt="Map" width="110"> | [Map](MapApp) | Pins with a long press |
| <img src="docs/screenshots/MapView.png" alt="Saved places" width="110"> | [Saved places](MapView) | MapKit, Core Data and the current location |
| <img src="docs/screenshots/IntelligentImage.png" alt="Image recognition" width="110"> | [Image recognition](IntelligentImage) | Core ML and Vision tell what place a photo shows |
| <img src="docs/screenshots/SpeechApp.png" alt="Dictation" width="110"> | [Dictation](SpeechApp) | Live speech recognition with the microphone |
| <img src="docs/screenshots/AudioSpeechRecognition.png" alt="Audio to text" width="110"> | [Audio to text](AudioSpeechRecognition) | Recognizes the text in a sound file |
| <img src="docs/screenshots/SpeechRecognition.png" alt="Text to speech" width="110"> | [Text to speech](SpeechRecognition) | Marks each word while it is spoken |

## How the apps are built

- The screens are made in code. `Segues` and `LaunchScreen` use a storyboard, because that is their topic.
- `SceneDelegate.swift` creates the window and the first screen, and `ViewController.swift` is the best place to start reading.
- The projects use synchronized folders, so a new file in the folder is part of the app without a change to the project file.

## Tests

`.github/scripts/test.sh` builds all 65 apps, installs them on a simulator and runs one UI test for each. The tests tap through the apps and take the screenshots on this page, so what you see is what the code does. GitHub Actions runs it for every pull request.

Speech recognition and Face ID need a real device. For these apps the test only opens the app and checks the first screen.

## Credits

- The photos in `WebImageApp` and `IntelligentImage` come from [Lorem Picsum](https://picsum.photos).
- The fruits, faces and icons were part of the first version of these examples.
- `IntelligentImage` uses the GoogLeNetPlaces model from Apple's collection of Core ML models, trained by MIT on the Places205 dataset.

## Contributing

Issues and pull requests are welcome. If an app doesn't build with the current Xcode, please open an issue with the name of the project and the error.

If this repository helps you, you can [buy me a coffee](https://www.buymeacoffee.com/halilozel1903).

## License

[MIT](LICENSE)
