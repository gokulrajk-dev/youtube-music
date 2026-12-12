# 🎵 YouTube Music – Full-Stack Music Streaming Application

A full-stack music streaming application inspired by YouTube Music, built using **Flutter, Django REST Framework, and MySQL**. The application provides a modern music-listening experience with song discovery, artist and album browsing, playlists, and music playback.

The project focuses on scalable backend architecture, reactive state management, REST API integration, and real-time communication.

---

## 🚀 Project Overview

YouTube Music is a music streaming application designed to provide users with an intuitive interface for discovering, organizing, and listening to music.

The application consists of:

- **Mobile Application:** Flutter with GetX for state management and navigation.
- **Backend:** Django and Django REST Framework.
- **Database:** MySQL.
- **Real-Time Communication:** Django Channels and WebSockets.
- **Background Processing:** Celery and Redis.
- **Audio Processing:** FFmpeg and HLS streaming.
- **Authentication:** JWT-based authentication.

---

## 🛠️ Technology Stack

| Technology | Purpose |
|---|---|
| Flutter | Mobile application development |
| Dart | Mobile application programming |
| GetX | State management, dependency injection and navigation |
| Dio | REST API communication |
| Django | Backend development |
| Django REST Framework | REST API development |
| MySQL | Relational database |
| Django Channels | Real-time communication |
| WebSockets | Real-time updates |
| Redis | Message broker and caching infrastructure |
| Celery | Asynchronous background tasks |
| FFmpeg | Audio processing and HLS generation |
| Firebase Cloud Messaging | Push notifications |
| JWT | Authentication and authorization |

---

## ✨ Key Features

### 🎧 Music Discovery
- Browse and discover available songs.
- Explore trending music.
- Discover new releases.
- Browse music by genres.
- Explore artists and albums.
- View detailed artist and album information.

### 🎵 Music Player
- Play and control music.
- Manage the playback queue.
- Play next functionality.
- Add songs to the queue.
- Navigate between songs.
- HLS-based audio streaming infrastructure.

### 📚 Music Library
- Organize music.
- Access saved songs and playlists.
- Browse albums and artists.
- Manage personal music collections.

### 🔍 Explore
- Discover trending songs.
- Browse new releases.
- Explore different music genres.
- Discover podcasts.

### 👤 User Management
- User authentication using JWT.
- User-specific music data.
- Google login integration.
- Firebase Cloud Messaging token registration.

### ⚡ Real-Time Communication
- WebSocket communication using Django Channels.
- Real-time song-related updates.
- Redis-based channel layer infrastructure.

### ⚙️ Backend Processing
- Asynchronous background processing using Celery.
- Audio processing using FFmpeg.
- HLS media preparation.

---

## 🏗️ Application Architecture

The application follows a client-server architecture.

```text
                 Flutter Application
                         |
                         |
                   GetX Architecture
                         |
                    Dio HTTP Client
                         |
                         |
                Django REST Framework
                         |
          +--------------+--------------+
          |              |              |
       MySQL          Redis         Django Channels
          |              |              |
       Database       Celery         WebSockets
                         |
                    FFmpeg
                         |
                   HLS Streaming
```


## 🔌 Backend Architecture

The backend is developed using Django and Django REST Framework.

Its responsibilities include:

- User authentication and management.
- Music data management.
- Song, artist, and album APIs.
- Playlist management.
- Database operations.
- Music-related API responses.
- Real-time communication.
- Background processing.
- Audio processing and streaming infrastructure.

---

## 📦 Installation & Setup

### 1. Clone the Repository

```bash
git clone <YOUR_GITHUB_REPOSITORY_URL>
cd <YOUR_PROJECT_DIRECTORY>
```

### 2. Backend Setup

Create and activate a Python virtual environment.

```bash
python -m venv venv
```

Install dependencies:

```bash
pip install -r requirements.txt
```

Configure the database and environment variables in your Django settings.

Run migrations:

```bash
python manage.py makemigrations
python manage.py migrate
```

Start the Django development server:

```bash
python manage.py runserver
```

For WebSocket support, configure Redis and start the ASGI application using Daphne.

### 3. Flutter Setup

Navigate to the Flutter application directory.

```bash
flutter pub get
```

Configure the backend API base URL in the application.

Run the application:

```bash
flutter run
```

---

## 🔐 Environment Configuration

Configure the following values in your backend environment:

```env
SECRET_KEY=your_django_secret_key
DEBUG=True

DB_NAME=your_database
DB_USER=your_database_user
DB_PASSWORD=your_database_password
DB_HOST=localhost
DB_PORT=3306

REDIS_URL=redis://localhost:6379/0
```

Do not commit production credentials, API keys, or secret configuration files to GitHub.

---

## 🎯 Project Objectives

- Build a complete full-stack music streaming application.
- Develop RESTful APIs using Django REST Framework.
- Implement reactive state management using GetX.
- Understand scalable Flutter application architecture.
- Implement real-time communication using WebSockets.
- Integrate asynchronous background processing.
- Explore audio processing and HLS streaming.
- Develop reusable components and maintainable application modules.

---

## 🔮 Future Improvements

- Advanced music recommendation system using Machine Learning.
- Improved offline music support.
- Advanced music discovery and personalization.
- Enhanced streaming performance.
- More comprehensive playlist management.
- Additional real-time features.

---

## 📄 License

This project is developed for educational and personal development purposes.
