# 🚀 Campus Connect

**Campus Connect** is my second Flutter project, developed to strengthen my understanding of **Flutter, Dart, UI design, responsive layouts, navigation, and asset management**.

The project presents a clean and professional interface that can be used as a **digital student profile/resume-style application**, showcasing personal information, skills, qualifications, and contact details.

---

## 📱 Project Overview

Campus Connect is designed with a simple goal: to organize important student information into a **modern, responsive, and easy-to-navigate Flutter application**.

Instead of presenting information through multiple documents, the application brings key details together in one interactive interface.

### 🎯 Main Objectives

* Build a responsive Flutter application
* Practice Flutter widgets and layouts
* Implement screen-to-screen navigation
* Create professional UI components
* Display skills and educational qualifications
* Integrate profile images using Flutter assets
* Improve responsive design skills
* Develop a foundation for future portfolio applications

---

## ✨ Features

### 🏠 Home Screen

Provides an introduction and an overview of the application.

### 👤 About Screen

Displays personal and professional information in a structured layout.

### 💡 Skills Screen

Showcases technical skills using organized and visually appealing UI components.

### 🎓 Qualification Screen

Displays educational qualifications such as:

* 10th / SSC
* Intermediate
* B.Tech
* Artificial Intelligence & Data Science

### 📞 Contact Screen

Provides important contact information such as:

* Mobile number
* Email
* Address
* Social/professional links where applicable

### 📱 Responsive UI

The application is designed to adapt to different screen sizes, including:

* Mobile
* Tablet
* Laptop
* Desktop

### 🖼️ Asset Management

The project demonstrates how to use local assets such as profile images within a Flutter application.

---

## 🛠️ Technologies Used

| Technology             | Purpose                    |
| ---------------------- | -------------------------- |
| **Flutter**            | Application development    |
| **Dart**               | Programming language       |
| **Material UI**        | User interface components  |
| **Flutter Assets**     | Images and other resources |
| **Responsive Layouts** | Multi-device UI            |
| **Git & GitHub**       | Version control            |

---

## 📂 Project Structure

```text
campus_connect/
│
├── assets/
│   └── my_profile.jpeg
│
├── lib/
│   ├── screens/
│   │   ├── home_screen.dart
│   │   ├── about_screen.dart
│   │   ├── skills_screen.dart
│   │   ├── qualification_screen.dart
│   │   └── contact_screen.dart
│   │
│   ├── widgets/
│   │   └── reusable_widgets.dart
│   │
│   └── main.dart
│
├── android/
├── ios/
├── web/
├── test/
│
├── pubspec.yaml
└── README.md
```

> The exact file structure may vary depending on the current implementation.

---

## ⚙️ Getting Started

### Prerequisites

Make sure you have installed:

* Flutter SDK
* Dart SDK
* Android Studio or VS Code
* Git

Check your Flutter installation:

```bash
flutter doctor
```

---

## 📥 Installation

### 1. Clone the repository

```bash
git clone https://github.com/your-username/campus_connect.git
```

### 2. Navigate to the project

```bash
cd campus_connect
```

### 3. Install dependencies

```bash
flutter pub get
```

### 4. Run the application

For a connected device:

```bash
flutter run
```

For Chrome:

```bash
flutter run -d chrome
```

---

## 🖼️ Assets

The project uses Flutter's asset system for local images.

For example:

```text
assets/
└── my_profile.jpeg
```

The asset is registered in `pubspec.yaml`:

```yaml
flutter:
  uses-material-design: true

  assets:
    - assets/my_profile.jpeg
```

It can then be used in Flutter with:

```dart
Image.asset('assets/my_profile.jpeg')
```

---

## 📚 What I Learned

Building Campus Connect helped me gain practical experience with:

* Flutter project structure
* Dart programming
* Stateless and Stateful widgets
* Flutter layouts
* `Row`, `Column`, `Container`, and `Card`
* Responsive UI development
* Screen navigation
* Asset management
* Material icons
* Reusable widgets
* Flutter debugging
* `flutter pub get`
* `flutter analyze`
* Git and GitHub workflow

---

## 🔮 Future Improvements

Some features I may add in future versions:

* 🔗 Live portfolio links
* 📄 Resume download
* 🏆 Certificates section
* 💼 Projects showcase
* 🌐 LinkedIn and GitHub integration
* 📧 Direct email functionality
* 🌙 Dark mode
* ✨ Improved animations
* 🚀 Deployment as a web portfolio

---

## 🎯 Project Purpose

This project is part of my **Flutter learning journey** and represents my second Flutter project.

My goal is to continuously build practical applications, improve my development skills, and create projects that can eventually be used as real-world solutions.

---

## 👨‍💻 Developer

**Syed Gulshan**

B.Tech — Artificial Intelligence & Data Science

Interested in:

* Artificial Intelligence
* Generative AI
* Data Science
* Flutter Development
* Web Development
* Software Development

---

## ⭐ Support

If you find this project useful or interesting, consider giving the repository a ⭐ on GitHub!

---

### 🚀 Keep Learning. Keep Building. Keep Growing.
