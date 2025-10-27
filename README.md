# PDF Exporter App

A Flutter application that allows users to enter data and export it as PDF reports with charts and visualizations.

## Features

- **Data Entry**: Add new data entries with categories and values
- **Premium Dashboard**: View all data entries in a list format
- **PDF Export**: Generate PDF reports with:
  - Summary statistics
  - Category breakdowns (bar chart visualization)
  - Distribution charts (pie chart visualization)
  - Detailed data tables
- **Firebase Integration**: Data storage using Cloud Firestore
- **File Management**: Save PDFs to device storage with proper permissions

## Getting Started

### Prerequisites

- Flutter SDK (3.9.2 or higher)
- Android Studio or VS Code with Flutter extensions
- Firebase project (for data storage)

### Setup

1. Clone the repository
2. Run `flutter pub get` to install dependencies
3. Configure Firebase:
   - Create a Firebase project
   - Add your app to the project
   - Download and replace the `firebase_options.dart` file with your actual configuration
4. Run the app:
   ```bash
   flutter run
   ```

### Firebase Configuration

You'll need to set up a Firebase project and replace the placeholder values in `lib/firebase_options.dart` with your actual Firebase configuration. To get these values:

1. Go to the [Firebase Console](https://console.firebase.google.com)
2. Create a new project or select an existing one
3. Add your Flutter app to the project
4. Follow the setup instructions to get your configuration

### App Structure

- **Home Screen**: Entry point with navigation to data entry and dashboard
- **Data Entry Screen**: Form to add new data entries
- **Premium Dashboard**: View all data entries and export PDF reports
- **Services**:
  - `FirestoreService`: Manages data storage and retrieval
  - `PDFService`: Handles PDF generation with charts and tables

### Dependencies

- `firebase_core` & `firebase_auth` & `cloud_firestore`: Firebase integration
- `pdf` & `printing`: PDF generation and handling
- `path_provider` & `permission_handler`: File system access
- `open_file`: Open generated PDF files
- `flutter_riverpod`: State management

### Permissions

The app requires storage permissions to save PDF files. These are automatically requested when exporting PDFs.

### Usage

1. **Adding Data**:

   - Tap "Data Entry" on the home screen
   - Fill in the category and value fields
   - Tap "Submit" to save the data

2. **Viewing Data & Exporting PDFs**:
   - Tap "Premium Dashboard" on the home screen
   - View all your data entries
   - Tap the PDF icon in the app bar to generate and export a PDF report

The PDF report includes:

- Summary statistics (total entries, total value, date range)
- Visual category breakdown
- Distribution analysis
- Detailed data table

## Development

To modify the app:

- Edit data models in `lib/models/`
- Modify screens in `lib/screens/`
- Update services in `lib/services/`
- Customize PDF layout in `PDFService.generatePDFReport()`

## Notes

- The app uses anonymous authentication for simplicity
- PDF files are saved to the Downloads folder on Android
- Make sure to configure Firebase properly for data persistence
- The app includes proper error handling and loading states

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
