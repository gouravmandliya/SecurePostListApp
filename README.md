# SecureListApp

A simple iOS application built with **SwiftUI** that demonstrates a clean, scalable architecture using **MVVM**, and a modular networking layer.
The app fetches posts from a public API, displays them in a list, and shows post details on selection.

This project is intentionally kept simple in features, while focusing on **code quality, structure, and testability**.

---

## Features

* Post list and post detail screens
* SwiftUI + MVVM architecture
* Enum-driven navigation
* Modular endpoint design (feature-based)
* Single request builder supporting all HTTP methods
* Network reachability detection
* Jailbreak detection with user alert
* SwiftLint integration
* Unit tests + UI tests (80%+ coverage)

---

## iPhone Screenshots

| Posts List | Post Detail |
|-----------|-------------|
| <img width="1206" height="2622" alt="Simulator Screenshot - iPhone 17 - 2026-01-20 at 18 12 44" src="https://github.com/user-attachments/assets/d05735bd-8cf2-41f5-883b-08cee74d835a" /> | <img width="1206" height="2622" alt="Simulator Screenshot - iPhone 17 - 2026-01-20 at 18 12 47" src="https://github.com/user-attachments/assets/181d8602-8a13-4c28-bdaf-fb04affb3ed3" /> |

| Service Alert | Jailbroken device alert | No Network alert |
|-----------|-------------|-------------|
| <img width="1206" height="2622" alt="Simulator Screenshot - iPhone 17 - 2026-01-20 at 18 12 34" src="https://github.com/user-attachments/assets/cf15506f-eb11-497b-b5ab-32ec83298ca2" /> |  <img width="1206" height="2622" alt="Simulator Screenshot - iPhone 17 - 2026-01-20 at 18 44 12" src="https://github.com/user-attachments/assets/5e254b7d-a881-4ebc-8f08-3593897c3a9b" /> |<img width="1206" height="2622" alt="Simulator Screenshot - iPhone 17 - 2026-01-20 at 18 44 29" src="https://github.com/user-attachments/assets/2b4e7303-ff72-4c31-980d-aa1fb6008c1d" /> |


## Tech Stack

* **Language:** Swift
* **UI:** SwiftUI
* **Architecture:** MVVM 
* **Concurrency:** Swift async/await
* **Networking:** URLSession
* **Testing:** XCTest (Unit + UI Tests)
* **Linting:** SwiftLint

---

## API Used

* Posts List

  ```
  GET https://jsonplaceholder.typicode.com/posts
  ```

* Post Detail

  ```
  GET https://jsonplaceholder.typicode.com/posts/{id}
  ```
---

## Networking Design (Overview)

* Each module defines its own endpoints using enums
* Endpoints describe:

  * path
  * HTTP method
  * headers
  * query parameters
  * request body
* A single `RequestBuilder` builds `URLRequest`
* `APIClient` executes requests and decodes responses

This keeps networking **consistent and easy to extend** when new modules are added.

---

## Navigation

Navigation is handled using:

* Enum-based routes
* No `NavigationLink` inside cells

This keeps navigation logic **separate from views** and easy to test.

---

## Security

* **Jailbreak detection** runs at app launch
* If a compromised device is detected, the user is shown an alert
* Logic is isolated in a dedicated security module

---

## Reachability

* Network connectivity is monitored using `NWPathMonitor`
* Reachability logic is abstracted behind a protocol
* ViewModels react gracefully to offline scenarios

---

## SwiftLint

SwiftLint is integrated via an Xcode Run Script phase.

* Enforces consistent code style
* Prevents force unwraps and unsafe patterns
* Configuration lives in `.swiftlint.yml`

---

## Tests

* Unit tests cover:

  * ViewModels
  * Services
  * Navigation logic
  * Security and reachability
* UI tests cover:

  * App launch
  * Post list → post detail flow

---

## How to Run

1. Clone the repository
2. Open `SecureListApp.xcodeproj`
3. Install SwiftLint (if not already installed)
4. Build and run on simulator or device

---

## Author

Gourav Mandliya
iOS Developer

