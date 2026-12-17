# EasyNavigation

A lightweight, reusable navigation library for SwiftUI that simplifies navigation using a centralized destination registry and an array-based navigation router.

EasyNavigation helps developers manage navigation without maintaining navigation paths or writing `.navigationDestination` switches inside individual screens.

## Features

- Centralized navigation management.
- Array-based navigation path.
- Simple push and pop navigation.
- Pass `Hashable` models between screens.
- Register all destinations in one place.
- Pop to root navigation.
- Remove multiple screens.
- Replace the current navigation stack.
- Reusable Swift Package Manager library.
- Built for SwiftUI.

## Requirements

- iOS 16.0+
- macOS 13.0+
- watchOS 9.0+
- tvOS 16.0+
- Xcode compatible with the package's Swift tools version.

## Installation

### Swift Package Manager

1. Open your project in Xcode.
2. Select **File → Add Package Dependencies**.
3. Enter your EasyNavigation GitHub repository https://github.com/johnson-ios/EasyNavigation.git
4. Select the version or branch you want to use.
5. Click **Add Package**.
6. Import the package:

```swift
import EasyNavigation
```

## Getting Started

### 1. Create your screens

Create your SwiftUI screens as usual.

For example:

```swift
import SwiftUI
import EasyNavigation

struct LoginView: View {

    @EnvironmentObject var router: EasyNavigationRouter

    @State private var mobileNumber = ""

    var body: some View {
        VStack(spacing: 20) {

            TextField("Enter mobile number", text: $mobileNumber)
                .keyboardType(.numberPad)

            Button("Continue") {
                router.push("OTPView", model: mobileNumber)
            }
        }
        .padding()
    }
}
```

### 2. Create an OTP screen

```swift
import SwiftUI
import EasyNavigation

struct OTPView: View {

    @EnvironmentObject var router: EasyNavigationRouter

    let mobileNumber: String

    var body: some View {
        VStack(spacing: 20) {

            Text("Verify OTP")
                .font(.largeTitle)

            Text("OTP sent to \(mobileNumber)")

            Button("Verify") {
                // Perform OTP verification here.
                router.replaceAll("HomeView")
            }

            Button("Go Back") {
                router.pop()
            }
        }
        .padding()
    }
}
```

### 3. Register destinations

Register your screens centrally in your application's entry point.

```swift
import SwiftUI
import EasyNavigation

@main
struct MyApp: App {

    var body: some Scene {
        WindowGroup {

            EasyNavigationStack {
                LaunchScreen()
            } destinations: { registry in

                registry.register("LoginView") {
                    LoginView()
                }

                registry.register(
                    "OTPView",
                    model: String.self
                ) { mobileNumber in
                    OTPView(mobileNumber: mobileNumber)
                }

                registry.register("HomeView") {
                    HomeView()
                }
            }
        }
    }
}
```

### 4. Create your launch screen

```swift
import SwiftUI
import EasyNavigation

struct LaunchScreen: View {

    @EnvironmentObject var router: EasyNavigationRouter

    var body: some View {
        VStack {
            Text("Welcome")
                .font(.largeTitle)
        }
        .task {
            try? await Task.sleep(for: .seconds(2))
            router.replaceAll("LoginView")
        }
    }
}
```

## Navigation Methods

EasyNavigation provides simple methods to control your navigation stack.

### Push a screen

Navigate to another screen:

```swift
router.push("HomeView")
```

### Push with a model

Pass a `Hashable` model to another screen:

```swift
router.push("OTPView", model: mobileNumber)
```

Example with a custom model:

```swift
struct Product: Hashable {
    let id: Int
    let name: String
}

router.push(
    "ProductDetails",
    model: Product(id: 1, name: "iPhone")
)
```

Register the destination:

```swift
registry.register(
    "ProductDetails",
    model: Product.self
) { product in
    ProductDetailsView(product: product)
}
```

### Pop the current screen

```swift
router.pop()
```

### Pop multiple screens

```swift
router.pop(2)
```

### Pop to root

Remove all pushed destinations:

```swift
router.popToRoot()
```

### Pop to a specific screen

Return to an existing screen in the navigation path:

```swift
router.popTo("HomeView")
```

### Replace the navigation stack

Clear the existing pushed destinations and navigate to a new screen:

```swift
router.replaceAll("HomeView")
```

Or pass a model:

```swift
router.replaceAll("ProductDetails", model: product)
```

### Check navigation state

```swift
print(router.isRoot)
print(router.navigationCount)
```

## Project Architecture

EasyNavigation uses four main components.

| File | Responsibility |
|---|---|
| `EasyNavigationRoute.swift` | Stores the screen name and optional model. |
| `EasyNavigationRouter.swift` | Manages the navigation path and navigation operations. |
| `EasyNavigationRegistry.swift` | Registers and resolves destination views. |
| `EasyNavigationStack.swift` | Provides the reusable SwiftUI NavigationStack. |

### Navigation Flow

```text
Application
    |
    v
EasyNavigationStack
    |
    +---- EasyNavigationRouter
    |          |
    |          +---- Push
    |          +---- Pop
    |          +---- Pop to Root
    |          +---- Replace All
    |
    +---- EasyNavigationRegistry
               |
               +---- LoginView
               +---- OTPView
               +---- HomeView
               +---- ProductDetailsView
```

## Running Tests

Open the EasyNavigation package in Xcode.

Run the test suite using:

```text
Command + U
```

The unit tests cover:

- Push navigation.
- Pop navigation.
- Pop to root.
- Pop multiple screens.
- Pop more screens than available.
- Push navigation with a model.
- Replace all navigation destinations.

## Important Notes

- Destination names must match the names used during registration.
- Models passed through navigation must conform to `Hashable`.
- Register each destination before navigating to it.
- `replaceAll()` clears the pushed navigation path and adds the new destination. It does not replace the root view itself.
- OTP and authentication logic must be implemented by the application using the package.

## Contributing

Contributions, suggestions, and improvements are welcome!

1. Fork the repository.
2. Create a feature branch.
3. Make your changes.
4. Run the tests.
5. Submit a pull request.

## License

This project is available under the MIT License.

See the [LICENSE](LICENSE) file for details.
