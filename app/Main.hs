{-# LANGUAGE OverloadedStrings #-}

module Main (main) where

import Network.HTTP.Types (status200)
import Network.Wai (Application, responseLBS)
import Network.Wai.Handler.Warp (run)

app :: Application
app _request respond =
    respond $ responseLBS status200 [("Content-Type", "text/plain")] "Hello, World!"

main :: IO ()
main = do
    putStrLn "Server running on http://localhost:8080"
    run 8080 app
