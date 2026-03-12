# FocusFlow 🚀

FocusFlow is a modern, high-performance Task Management application built with **Flutter** and powered by **Supabase**. It provides a sleek interface for users to organize their daily tasks, set deadlines, and track their progress in real-time.

![FocusFlow Banner](assets/todo_logo.png)

## ✨ Features

- **User Authentication**: Secure signup and login powered by Supabase Auth.
- **Task Management (CRUD)**: Create, Read, Update, and Delete tasks with ease.
- **Deadlines & Scheduling**: Set due dates and times for your tasks to stay on track.
- **Real-time Sync**: Your tasks are instantly synced across devices using Supabase's real-time database.
- **Modern UI/UX**: Fluid animations, gradient backgrounds, and a clean, accessible design.
- **Task completion tracking**: Mark tasks as done and maintain a history of your accomplishments.

## 🛠️ Tech Stack

- **Frontend**: [Flutter](https://flutter.dev/) (Dart)
- **Backend-as-a-Service**: [Supabase](https://supabase.com/) (Database & Auth)
- **Icons**: [Cupertino Icons](https://pub.dev/packages/cupertino_icons) & [Flutter Launcher Icons](https://pub.dev/packages/flutter_launcher_icons)

## 🚀 Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) installed on your machine.
- A Supabase project set up.

### Installation

1.  **Clone the repository:**
    ```bash
    git clone [your-repository-url]
    cd focusflow
    ```

2.  **Install dependencies:**
    ```bash
    flutter pub get
    ```

3.  **Configure Supabase:**
    Update the `supabaseUrl` and `supabaseKey` in `lib/main.dart` with your project credentials:
    ```dart
    const supabaseUrl = "YOUR_SUPABASE_URL";
    const supabaseKey = "YOUR_SUPABASE_ANON_KEY";
    ```

4.  **Run the app:**
    ```bash
    flutter run
    ```

## 📁 Project Structure

- `lib/Pages/`: Contains UI screens (Login, Signup, HomePage, MainPage).
- `lib/model/`: Data models for the application.
- `assets/`: Images and icons used in the app.

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
