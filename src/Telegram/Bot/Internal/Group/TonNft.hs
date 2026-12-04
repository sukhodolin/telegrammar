{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DuplicateRecordFields #-}
{-# LANGUAGE LambdaCase #-}
{-# LANGUAGE NoFieldSelectors #-}
{-# LANGUAGE OverloadedRecordDot #-}
{-# LANGUAGE OverloadedStrings #-}

-- | Internal: one dependency component of the type graph.
--
-- This module is an implementation detail of the generated package. Its
-- declarations are re-exported by the aggregate types façade, which is
-- where consumers import them from. The module name is a deterministic
-- identifier taken from the component's smallest declaration name, not a
-- semantic family name, and it can change when the source graph changes.
--
-- Generated. Do not edit.
module Telegram.Bot.Internal.Group.TonNft
  ( TonNft (..)
  , mkTonNft
  ) where

import Data.Aeson (FromJSON (..), ToJSON (..), withObject)
import Data.Text (Text)
import Telegram.Bot.Internal.Group.TonNftAttribute (TonNftAttribute)
import Telegram.Bot.Internal.Group.UniqueGift (UniqueGift)
import Telegram.Bot.Support (jsonField, jsonObject, jsonOptional, optionalWith, parseList, requiredWith)

-- | This object represents an NFT in the TON blockchain.
--
-- Source: <https://core.telegram.org/bots/api#tonnft>.
-- Codec directions: decoded from responses, encoded into requests.
data TonNft = MkTonNft
  { -- | Address of the NFT
    --
    -- Wire key: @address@.
    address :: Text
  , -- | Optional. Address of the collection to which the NFT belongs; omitted if unknown
    --
    -- Wire key: @collection_address@.
    -- Omitted from an encoded request when it is @Nothing@.
    collection_address :: Maybe Text
  , -- | Index of the NFT among all NFTs from the collection as a decimal number
    --
    -- Wire key: @index@.
    index :: Text
  , -- | Name of the NFT
    --
    -- Wire key: @name@.
    name :: Text
  , -- | Description of the NFT
    --
    -- Wire key: @description@.
    description :: Text
  , -- | Optional. Attributes of the NFT
    --
    -- Wire key: @attributes@.
    -- Omitted from an encoded request when it is @Nothing@.
    attributes :: Maybe [TonNftAttribute]
  , -- | Optional. The unique gift corresponding to the NFT
    --
    -- Wire key: @gift@.
    -- Omitted from an encoded request when it is @Nothing@.
    gift :: Maybe UniqueGift
  }
  deriving stock (Eq, Show)

-- | Initialize a 'TonNft' from its required fields.
--
-- Every optional field starts absent, every optional true-flag starts
-- false, and raw additional parameters start empty.
mkTonNft :: Text -> Text -> Text -> Text -> TonNft
mkTonNft arg0 arg1 arg2 arg3 =
  MkTonNft
    { address = arg0
    , collection_address = Nothing
    , index = arg1
    , name = arg2
    , description = arg3
    , attributes = Nothing
    , gift = Nothing
    }

instance FromJSON TonNft where
  parseJSON = withObject "TonNft" $ \obj ->
    do
      field_0 <- requiredWith obj "address" parseJSON
      field_1 <- optionalWith obj "collection_address" parseJSON
      field_2 <- requiredWith obj "index" parseJSON
      field_3 <- requiredWith obj "name" parseJSON
      field_4 <- requiredWith obj "description" parseJSON
      field_5 <- optionalWith obj "attributes" (parseList parseJSON)
      field_6 <- optionalWith obj "gift" parseJSON
      pure
        MkTonNft
          { address = field_0
          , collection_address = field_1
          , index = field_2
          , name = field_3
          , description = field_4
          , attributes = field_5
          , gift = field_6
          }

instance ToJSON TonNft where
  toJSON x =
    jsonObject
      ( concat
          [ jsonField "address" x.address
          , jsonOptional "collection_address" x.collection_address
          , jsonField "index" x.index
          , jsonField "name" x.name
          , jsonField "description" x.description
          , jsonOptional "attributes" x.attributes
          , jsonOptional "gift" x.gift
          ]
      )
  toEncoding = toEncoding . toJSON
