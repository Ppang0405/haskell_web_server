{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE DeriveGeneric #-}

module Main where

import Web.Scotty
import Data.Aeson (FromJSON, ToJSON, object, (.=))
import Data.Text.Lazy (Text)
import qualified Data.Text.Lazy as TL
import GHC.Generics
import Network.Wai.Middleware.Static
import Network.Wai.Middleware.RequestLogger (logStdoutDev)
import Network.HTTP.Types.Status (status404)
import Control.Monad.IO.Class (liftIO)

-- | Data types for API requests and responses
data User = User
  { userId :: Int
  , userName :: String
  , userEmail :: String
  } deriving (Show, Generic)

instance ToJSON User
instance FromJSON User

data ApiResponse = ApiResponse
  { message :: String
  , success :: Bool
  } deriving (Show, Generic)

instance ToJSON ApiResponse

-- | Main entry point for the web server
main :: IO ()
main = do
  putStrLn "Starting Haskell Web Server on http://localhost:3000"
  scotty 3000 $ do
    -- Add logging middleware
    middleware logStdoutDev
    
    -- Serve static files from the "public" directory
    middleware $ staticPolicy (noDots >-> addBase "public")
    
    -- Define routes
    setupRoutes

-- | Configure all application routes
setupRoutes :: ScottyM ()
setupRoutes = do
  -- Home page route
  get "/" $ do
    file "public/index.html"
  
  -- API Routes
  get "/api/health" $ do
    json $ object
      [ "status" .= ("healthy" :: String)
      , "timestamp" .= ("2025-11-21" :: String)
      ]
  
  get "/api/users" $ do
    json $ getUsersList
  
  get "/api/users/:id" $ do
    userId <- param "id" :: ActionM Int
    json $ getUser userId
  
  post "/api/users" $ do
    user <- jsonData :: ActionM User
    liftIO $ putStrLn $ "Received user: " ++ show user
    json $ ApiResponse
      { message = "User created successfully"
      , success = True
      }
  
  get "/api/echo/:text" $ do
    echoText <- param "text" :: ActionM Text
    json $ object
      [ "echo" .= echoText
      , "length" .= TL.length echoText
      ]
  
  -- Catch-all for undefined routes
  notFound $ do
    status status404
    json $ object
      [ "error" .= ("Route not found" :: String)
      , "status" .= (404 :: Int)
      ]

-- | Get a list of sample users
getUsersList :: [User]
getUsersList =
  [ User 1 "Alice Smith" "alice@example.com"
  , User 2 "Bob Johnson" "bob@example.com"
  , User 3 "Carol Williams" "carol@example.com"
  ]

-- | Get a specific user by ID
getUser :: Int -> User
getUser uid = User uid ("User " ++ show uid) ("user" ++ show uid ++ "@example.com")

