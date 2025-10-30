{-# LANGUAGE OverloadedStrings #-}

import qualified Data.ByteString.Char8 as BS
import System.Random
import Control.Monad
import Data.List (intercalate)

-- Función de orden superior que aplica una función a una lista y guarda el resultado en un archivo con nombre aleatorio
applyAndSaveRandomly :: (Show a, Show b) => (a -> b) -> [a] -> IO ()
applyAndSaveRandomly func lst = do
    -- Genera un nombre de archivo aleatorio
    randomName <- generateRandomFileName
    let fileName = randomName ++ ".txt"
    let result = map func lst
    let content = unlines $ map show result
    BS.writeFile fileName $ BS.pack content
    putStrLn $ "Resultado guardado en: " ++ fileName

-- Genera un nombre aleatorio de 10 caracteres
generateRandomFileName :: IO String
generateRandomFileName = do
    gen <- newStdGen
    let randomChars = take 10 $ randomRs ('a', 'z') gen
    return $ "output_" ++ randomChars

-- Ejemplo de uso
main :: IO ()
main = do
    let numbers = [1..10]
    let square = (^2)
    applyAndSaveRandomly square numbers