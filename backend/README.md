# Social Media Manager Backend

A Node.js Express.js backend API for the Social Media Manager application.

## Features

- User authentication (signup, signin, signout)
- JWT token-based authentication
- Password hashing with bcrypt
- Input validation with express-validator
- MongoDB integration with Mongoose
- CORS enabled for Flutter app
- Security middleware with Helmet

## Prerequisites

- Node.js (v14 or higher)
- MongoDB (local or cloud instance)
- npm or yarn

## Installation

1. Navigate to the backend directory:
```bash
cd backend
```

2. Install dependencies:
```bash
npm install
```

3. Create a `.env` file in the backend directory with the following variables:
```env
PORT=3000
JWT_SECRET=your_super_secret_jwt_key_here_make_it_long_and_random
MONGODB_URI=mongodb://localhost:27017/socialmediamanager
NODE_ENV=development
```

4. Make sure MongoDB is running on your system

## Running the Application

### Development Mode
```bash
npm run dev
```

### Production Mode
```bash
npm start
```

The server will start on port 3000 by default.

## API Endpoints

### Authentication Routes

- `POST /api/auth/signup` - Register a new user
- `POST /api/auth/signin` - Sign in user
- `GET /api/auth/me` - Get current user (requires auth)
- `POST /api/auth/signout` - Sign out user (requires auth)
- `PUT /api/auth/profile` - Update user profile (requires auth)

### Other Routes

- `GET /api/health` - Health check endpoint
- `GET /` - API information

## Example Requests

### Sign Up
```bash
curl -X POST http://localhost:3000/api/auth/signup \
  -H "Content-Type: application/json" \
  -d '{
    "name": "John Doe",
    "email": "john@example.com",
    "password": "password123"
  }'
```

### Sign In
```bash
curl -X POST http://localhost:3000/api/auth/signin \
  -H "Content-Type: application/json" \
  -d '{
    "email": "john@example.com",
    "password": "password123"
  }'
```

### Get Current User
```bash
curl -X GET http://localhost:3000/api/auth/me \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"
```

## Database Schema

### User Model
- `name`: String (required, 2-50 characters)
- `email`: String (required, unique, valid email)
- `password`: String (required, min 6 characters, hashed)
- `avatar`: String (optional, URL)
- `socialMediaAccounts`: Array of connected social media accounts
- `isActive`: Boolean (default: true)
- `lastLogin`: Date
- `createdAt`: Date (auto-generated)
- `updatedAt`: Date (auto-generated)

## Security Features

- Password hashing with bcrypt
- JWT token authentication
- Input validation and sanitization
- CORS configuration
- Helmet security headers
- Environment variable configuration

## Development

The backend is configured to work with the Flutter frontend running on localhost. Make sure both the Flutter app and backend are running simultaneously for full functionality.

