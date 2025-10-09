-- Auction.hs
module Auction 
    ( Auction(..)
    , Bid(..)
    , newAuction
    , placeBid
    , highestBid
    , closeAuction
    ) where

-- Represent a single bid
data Bid = Bid 
    { bidder :: String
    , amount :: Double
    } deriving (Show, Eq)

-- Represent an auction with an item and a list of bids
data Auction = Auction 
    { item   :: String
    , bids   :: [Bid]
    , closed :: Bool
    } deriving (Show, Eq)

-- Create a new auction
newAuction :: String -> Auction
newAuction itemName = Auction itemName [] False

-- Place a bid if the auction is not closed
placeBid :: Bid -> Auction -> Auction
placeBid bid auction
    | closed auction = auction  -- no bids allowed if auction is closed
    | otherwise      = auction { bids = bid : bids auction }

-- Get the current highest bid (if any)
highestBid :: Auction -> Maybe Bid
highestBid auction
    | null (bids auction) = Nothing
    | otherwise = Just $ maximumBy compareBids (bids auction)
    where
        compareBids b1 b2 = compare (amount b1) (amount b2)

-- Close the auction (no more bids allowed)
closeAuction :: Auction -> Auction
closeAuction auction = auction { closed = True }


-- Helper: we need maximumBy
import Data.List (maximumBy)
