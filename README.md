# Flutter CRUD Explorer: Quotes Rumi

This project is a practical demonstration of **CRUD (Create, Read, Update, Delete)** operations in Flutter. It was developed as a teaching resource to show how to manage data persistence and state management while building a modern, responsive user interface.

## 🚀 Project Overview

**Quotes Rumi** is a mobile application that allows users to collect and manage inspirational quotes. The project focuses on the flow of data: from user input in dialogs to database storage, and finally to a dynamic grid display.

### Key Features
- **Create:** Add new quotes with an author name using a multi-line input dialog.
- **Read:** View all saved quotes in a responsive 2-column grid layout.
- **Update:** Modify existing quotes and authors through pre-filled edit modals.
- **Delete:** Remove quotes instantly from the collection.

## 🛠 Technical Concepts Explored

### 📖 How to use this for Teaching
- **The CRUD Cycle:** Use the `createNote`, `updateNote`, and `deleteNote` methods in `notes_page.dart` to show how data moves from the UI to the Database.
- **Controller Management:** Point out how `TextEditingController` is used to capture data and then `.clear()` is called to reset the form.
- **State Rebuilds:** Explain why we use `context.watch` to listen for database changes so the UI updates automatically.

This project serves as a practical example for the following Flutter concepts:

### 1. State Management with Provider
The app uses the `Provider` package to handle app state efficiently:
- **`context.read<NoteDatabase>()`**: Used for triggering actions (Add, Update, Delete) without rebuilding the UI unnecessarily.
- **`context.watch<NoteDatabase>()`**: Used in the `build` method to listen for changes and automatically refresh the list of quotes.

### 2. UI & Layout Logic (`notes_page.dart`)
- **`GridView.builder`**: Demonstrates efficient rendering of items in a grid format using `SliverGridDelegateWithFixedCrossAxisCount`.
- **Responsive Cards**: Each quote is wrapped in a `Card` with a `SingleChildScrollView` to prevent layout overflows when quotes are long.
- **Input Handling**: Uses `TextEditingController` to capture and clear user input from `TextField` widgets.

### 3. Lifecycle Management
- **`initState()`**: Demonstrates how to trigger an initial data fetch (`readNotes()`) when the widget is first loaded into the tree.

## 📂 Getting Started
1. **Clone the repository:**
   ```bash
   git clone https://github.com/agusbudi/Flutter-CRUD.git
   ```
2. **Install dependencies:**
   ```bash
   flutter pub get
   
*Developed as part of a Flutter Teaching Module to explore CRUD operations.*