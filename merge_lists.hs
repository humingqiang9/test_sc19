-- Function to merge two lists in Haskell
mergeLists :: [a] -> [a] -> [a]
mergeLists list1 list2 = list1 ++ list2

-- Alternative implementation using explicit recursion
mergeListsRec :: [a] -> [a] -> [a]
mergeListsRec [] list2 = list2
mergeListsRec (x:xs) list2 = x : mergeListsRec xs list2

-- Example usage:
-- mergeLists [1,2,3] [4,5,6] returns [1,2,3,4,5,6]
-- mergeListsRec [1,2,3] [4,5,6] returns [1,2,3,4,5,6]

main :: IO ()
main = do
    putStrLn "Example of merging two lists:"
    print $ mergeLists [1,2,3] [4,5,6]
    print $ mergeLists ["hello", "world"] ["goodbye", "moon"]