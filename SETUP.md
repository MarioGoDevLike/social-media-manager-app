# Social Media Manager Setup Guide

This guide will help you set up and run the Social Media Manager application with Flutter frontend and Node.js backend.

## Prerequisites

- Flutter SDK (3.5.0 or higher)
- Node.js (v14 or higher)
- MongoDB (local or cloud instance)
- Git

## Backend Setup

1. Navigate to the backend directory:
```bash
cd backend
```

2. Install dependencies:
```bash
npm install
```

3. Create a `.env` file in the backend directory:
```env
PORT=3000
JWT_SECRET=your_super_secret_jwt_key_here_make_it_long_and_random_at_least_32_characters
MONGODB_URI=mongodb://localhost:27017/socialmediamanager
NODE_ENV=development
```

4. Make sure MongoDB is running on your system

5. Start the backend server:
```bash
# Development mode (with auto-restart)
npm run dev

# Or production mode
npm start
```

The backend will be available at `http://localhost:3000`

## Frontend Setup

1. Navigate to the project root directory:
```bash
cd socialmediamanager
```

2. Install Flutter dependencies:
```bash
flutter pub get
```

3. Run the Flutter application:
```bash
flutter run
```

## Testing the Application

### Backend Health Check
Visit `http://localhost:3000/api/health` in your browser to verify the backend is running.

### Flutter App
1. The app will start with a sign-in page
2. Since this is a new setup, you'll need to create an account
3. Click "Sign Up" to create a new account
4. After successful sign-up/sign-in, you'll be redirected to the home page

## API Endpoints

### Authentication
- `POST /api/auth/signup` - Register new user
- `POST /api/auth/signin` - Sign in user
- `GET /api/auth/me` - Get current user (requires auth)
- `POST /api/auth/signout` - Sign out user (requires auth)
- `PUT /api/auth/profile` - Update user profile (requires auth)

### Other
- `GET /api/health` - Health check
- `GET /` - API information

## Project Structure

```
socialmediamanager/
├── lib/
│   ├── blocs/
│   │   └── auth/           # Authentication BLoC
│   ├── models/             # Data models
│   ├── pages/              # UI pages
│   ├── services/           # API services
│   ├── app.dart            # App configuration
│   └── main.dart           # Entry point
├── backend/
│   ├── config/             # Database configuration
│   ├── middleware/         # Express middleware
│   ├── models/             # Mongoose models
│   ├── routes/             # API routes
│   ├── package.json        # Backend dependencies
│   └── server.js           # Backend entry point
└── pubspec.yaml            # Flutter dependencies
```

## Features Implemented

### Authentication
- ✅ User registration and login
- ✅ JWT token-based authentication
- ✅ Form validation with BLoC pattern
- ✅ Secure password hashing
- ✅ Persistent login state

### UI/UX
- ✅ Modern, responsive design
- ✅ Gradient backgrounds
- ✅ Form validation with error messages
- ✅ Loading states and feedback
- ✅ Social media platform cards

### Backend
- ✅ RESTful API with Express.js
- ✅ MongoDB integration
- ✅ Input validation and sanitization
- ✅ CORS configuration for Flutter
- ✅ Security middleware

## Next Steps

To extend the application, you can:

1. Add social media platform integrations (Facebook, Twitter, Instagram, YouTube)
2. Implement content scheduling features
3. Add analytics and reporting
4. Create content templates
5. Add team collaboration features
6. Implement push notifications
7. Add image/video upload functionality

## Troubleshooting

### Backend Issues
- Make sure MongoDB is running
- Check if the JWT_SECRET is set in .env
- Verify the PORT is not already in use

### Frontend Issues
- Run `flutter clean` and `flutter pub get` if dependencies are not working
- Make sure the backend is running before starting the Flutter app
- Check network connectivity between Flutter app and backend

### Database Issues
- Ensure MongoDB is installed and running
- Check the MONGODB_URI in the .env file
- Verify database permissions

## Development Tips

1. Use `npm run dev` for backend development (auto-restart on changes)
2. Use `flutter run` with hot reload for frontend development
3. Check browser developer tools for network requests
4. Use Flutter inspector for UI debugging
5. Monitor backend logs for API issues

