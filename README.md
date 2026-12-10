# Community Hub Flutter

## Project Description
Community Hub is a Flutter mobile application that helps people discover businesses and services in their community. The home screen presents local businesses as clear, reusable cards with category icons, locations, ratings, descriptions, and optional phone numbers.

## Flutter Concepts Used
- `MaterialApp` to configure the application.
- `Scaffold` to provide the main screen structure.
- `StatelessWidget` and reusable widgets.
- `Row`, `Column`, `Expanded`, `ListView`, and `Container` for layout.
- `Card`, `Padding`, `SizedBox`, and `BoxDecoration` for styling and spacing.
- `Text` and `Icon` widgets for information and category symbols.
- A `Listing` class and a list of `Listing` objects for business data.
- Null safety using `String?` and the `??` operator.

## Features
- Community Hub welcome heading and description.
- Four sample community business listings.
- Category-specific icons.
- Business location, description, and rating.
- Safe display of missing phone numbers.
- Reusable `BusinessListingCard` widget.

## Screenshots
After running the app on an emulator or phone, save a screenshot of the running home screen in this folder as `home_screen.png`. Then commit and push it to GitHub so it appears in this section.

![Community Hub home screen](screenshots/home_screen.png)

> Screenshot placeholder: replace this image with a screenshot captured from your running Flutter application before submitting.

## Challenges Encountered
- Organising business information into a reusable `Listing` class.
- Building a layout that remains readable on a mobile screen.
- Handling listings that do not have a phone number.
- Reusing a business card widget instead of repeating the same layout code.

## Lessons Learned
- `MaterialApp` and `Scaffold` provide the foundation of a Flutter app.
- Rows and columns help arrange widgets.
- Reusable widgets make code easier to maintain.
- Styling, spacing, and icons improve the user experience.
- Null safety helps prevent errors when optional information is missing.

## How to Run
1. Install the Flutter SDK and configure your editor.
2. Open this project folder in VS Code.
3. In the terminal, run `flutter create .` if platform folders have not yet been generated.
4. Run `flutter pub get`.
5. Start an emulator or connect a device.
6. Run `flutter run`.

## GitHub Submission
Create a GitHub repository named `community-hub-flutter`, then push the complete project folder. Include the real running-app screenshot in `screenshots/home_screen.png`. Submit the repository URL through your LMS.
