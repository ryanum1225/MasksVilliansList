
Masks Villians List
--
### Overview
CSCI 321's ongoing project to program a swift application. The app is meant to allow users to view, create, and edit Villians for use in a game of Masks: The Next Generation. The app does not feature API calls, but I asked Felipe beforehand if this was okay, and he said it was.

### Screenshots
<table>
  <tr>
    <td><img src="MasksVilliansList/Resources/Screenshots/MainListView.png" alt="Villian List View" width="200"></td>
    <td><img src="MasksVilliansList/Resources/Screenshots/DetailView.png" alt="Villian Detail View" width="200"></td>
    <td><img src="MasksVilliansList/Resources/Screenshots/RecentsView.png" alt="Recently Viewed Villians View" width="200"></td>
    <td><img src="MasksVilliansList/Resources/Screenshots/SettingsView.png" alt="Settings View" width="200"></td>
  </tr>
</table>

### Run the project
Open MasksVilliansList.xcodeproj, select MasksVilliansList Development, and run on an iPhone or iPad simulator with the installed Xcode 27 / iOS 27 SDK. If you want access to test data, un-comment out the line in the initializer for MasksVillianListApp that says:
```swift
dataService.saveDeckData()
```
This will load local data into the app's JSON storage first, before the app starts up.
### Persistence
Instead of using SwiftData, data persistence was achieved by writing to JSON. All villians are serialized into a JSON file that is written to atomically. 
### Sources: 
Hacking with Swift was very helpful in getting me to determine if a view was in dark mode or not, and how to change font + background colors to reflect that.
https://www.hackingwithswift.com/quick-start/swiftui/how-to-detect-dark-mode

dfrib on Stack Overflow provided me with a useful dictionary extension to allow me to find duplicate values in a dictionary.
https://stackoverflow.com/a/41386238

Felipe Laso Marsetti was crucial in getting this app to work in the first place. Much of his code for GameDex was dissected and reviewed in order to get the Masks Villians List up and running.
