# Haskell Web Server

A simple, modern web server built with Haskell using the Scotty framework. This server provides RESTful API endpoints and serves a beautiful single-page application frontend.

## Features

- 🚀 RESTful API endpoints for user management
- 📄 Static file serving (HTML, CSS, JavaScript)
- 🎨 Modern, responsive UI with dark theme
- 🔌 Health check endpoint
- 📝 Interactive API testing from the frontend
- 🛡️ Type-safe JSON handling with Aeson

## Prerequisites

- GHC (Glasgow Haskell Compiler) 8.10 or later
- Cabal 3.0 or later

### Installing Haskell

If you don't have Haskell installed, you can use GHCup (recommended):

```bash
curl --proto '=https' --tlsv1.2 -sSf https://get-ghcup.haskell.org | sh
```

Or on macOS with Homebrew:

```bash
brew install ghc cabal-install
```

## Installation

1. Clone or navigate to the project directory:

```bash
cd haskell_web_server
```

2. Update Cabal package list:

```bash
cabal update
```

3. Build the project:

```bash
cabal build
```

## Running the Server

Start the server with:

```bash
cabal run haskell-web-server
```

The server will start on `http://localhost:3000`

## API Endpoints

### GET `/api/health`
Check server health status.

**Response:**
```json
{
  "status": "healthy",
  "timestamp": "2025-11-21"
}
```

### GET `/api/users`
Get a list of all users.

**Response:**
```json
[
  {
    "userId": 1,
    "userName": "Alice Smith",
    "userEmail": "alice@example.com"
  },
  ...
]
```

### GET `/api/users/:id`
Get a specific user by ID.

**Response:**
```json
{
  "userId": 1,
  "userName": "User 1",
  "userEmail": "user1@example.com"
}
```

### POST `/api/users`
Create a new user.

**Request Body:**
```json
{
  "userId": 4,
  "userName": "New User",
  "userEmail": "newuser@example.com"
}
```

**Response:**
```json
{
  "message": "User created successfully",
  "success": true
}
```

### GET `/api/echo/:text`
Echo back the provided text with its length.

**Response:**
```json
{
  "echo": "Hello World",
  "length": 11
}
```

## Project Structure

```
haskell_web_server/
├── haskell-web-server.cabal   # Cabal package configuration
├── src/
│   └── Main.hs                # Main server implementation
├── public/                    # Static files directory
│   ├── index.html            # Frontend HTML
│   ├── styles.css            # Styling
│   └── script.js             # Client-side JavaScript
└── README.md                 # This file
```

## Development

### Adding New API Endpoints

Edit `src/Main.hs` and add new routes in the `setupRoutes` function:

```haskell
get "/api/myendpoint" $ do
  json $ object ["message" .= ("Hello!" :: String)]
```

### Modifying the Frontend

Edit files in the `public/` directory:
- `index.html` - Structure and content
- `styles.css` - Styling and theme
- `script.js` - Client-side functionality

After making changes, restart the server to see them in action.

## Technologies Used

- **Scotty** - Lightweight web framework
- **Aeson** - JSON parsing and generation
- **WAI** - Web Application Interface
- **WAI Middleware** - Static file serving and logging

## License

MIT

## Contributing

Feel free to submit issues and enhancement requests!

