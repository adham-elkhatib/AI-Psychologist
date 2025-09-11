# 🧠 AI Psychologist – Personal Mental Wellness Companion

A **Flutter-based mobile app** that connects users with a **smart psychological assistant**.
Built with **Firebase services**, **layered architecture**, and **clean service abstractions** to deliver **secure chat, profile management, and scalable infrastructure**.

---

## 🚀 Features

### 🔐 Authentication & User Management

* Email/password registration and login via **Firebase Auth**
* Automatic routing based on authentication state

### 💬 AI Chat Sessions

* Conversational interface with an AI assistant over **HTTP APIs**
* Chat history persisted in **Cloud Firestore**
* Typing indicator and chat bubble UI

### 👤 Profile Editing

* View and update personal data (name, email, phone)
* Changes saved to Firestore via **repository layer**

### 🛠️ Infrastructure & Utilities

* Unique ID generation, logging, and error handling services
* Environment-aware configuration with `flutter_dotenv`

### 🌐 Localization Ready

* `flutter_localizations` configured for future multilingual support

### 🎨 Material 3 Theming

* Consistent UI built on **Material 3** and `google_fonts`

---

## 🧠 Applied Concepts & Patterns

### ✅ Layered Architecture

* Clear division into **Data**, **Core**, and **Features**
* Reusable **Firestore repositories** and service abstractions

### 🔥 Firebase Ecosystem

* Firebase **Core**, **Auth**, and **Firestore** power backend features

### 🌍 Environment & Configuration

* Environment variables loaded at runtime using `flutter_dotenv`
* Flexible configuration for different environments

### 🧪 Testing Strategy

* Basic widget/unit tests scaffolded using `flutter_test`

---

## 🧰 Tech Stack

| Layer / Feature    | Tech / Library                                                          |
| ------------------ | ----------------------------------------------------------------------- |
| **UI**             | Flutter, Material 3, Google Fonts                                       |
| **Auth**           | Firebase Auth, google\_sign\_in                                         |
| **Database**       | Cloud Firestore                                                         |
| **Networking**     | http                                                                    |
| **State & Utils**  | form\_controller, shared\_preferences, flutter\_dotenv, logger, min\_id |
| **Media & Assets** | flutter\_svg, font\_awesome\_flutter                                    |

---

## 📸 UI Snapshots

* App Logo located under `/assets/images/app_logo.png`
* **Landing / Sign-in Screen**
* **Chat with AI Assistant**
* **Profile Editing Screen**

---

## 💡 Why This Project?

**AI Psychologist** aims to make **mental health support more accessible** through:

* An intuitive **chat-based experience**
* Persistent user history and profile data
* A scalable foundation for integrating **advanced AI therapy tools**

This project demonstrates how **Flutter + Firebase** can drive **modern, secure, and scalable wellness applications**.

---

## 📬 Contact

**Have suggestions or want to contribute? Let’s connect:**

* 📧 Email: [adham.elkhatib99@gmail.com](mailto:adham.elkhatib99@gmail.com)
* 💼 LinkedIn: [Adham Mostafa](https://www.linkedin.com/in/adham-mostafa/)
* 💻 GitHub: [adham-elkhatib](https://github.com/adham-elkhatib)
