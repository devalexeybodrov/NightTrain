# Night Train

I wanted to try a trip with two screens. Pick a train, choose a seat and go back to see if the first screen remembers it.

<img src="Docs/NightTrain.png" width="285" alt="The departure board with Zurich sold out">

Pick **Vienna**, then seat 2. Open Vienna again and press Back. The seat stays put. Now try **Clear selection**. Zurich is full, so tapping it won't take you anywhere.

I started with a question about MVVM. Does the view model need to know about a navigation controller? [DeparturesViewModel](App/DeparturesViewModel.swift) prepares the rows and remembers seats by train number. [TripCoordinator](App/TripCoordinator.swift) pushes the picker and takes you back when you choose. The app delegate holds on to the coordinator while the screens call it through weak captures.

I made up the schedule. Each train has eight seats and the choices last until you quit. No real bookings. The tests cover both seat changes and the navigation stack.

## Run it

Open [NightTrain.xcodeproj](NightTrain.xcodeproj) and select an iPhone simulator. Press ⌘R to run or ⌘U to run the tests. No external packages.

The December 2021 target is Xcode 13.1, Swift 5.5.1, iOS 15 SDK and iOS 14 or later. I ran the tests and took the screenshot with Xcode 26.3 on an iPhone 15 Pro simulator running iOS 18.6.

Reconstructed exercise. Author dates and times follow a reconstructed study schedule. Committer dates record the rebuild.
