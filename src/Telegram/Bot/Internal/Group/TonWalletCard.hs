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
module Telegram.Bot.Internal.Group.TonWalletCard
  ( TonWalletCard (..)
  , mkTonWalletCard
  ) where

import Data.Aeson (FromJSON (..), ToJSON (..), withObject)
import Data.Text (Text)
import Telegram.Bot.Internal.Group.TonWalletCardSticker (TonWalletCardSticker)
import Telegram.Bot.Support (jsonField, jsonObject, jsonOptional, optionalWith, parseList, requiredWith)

-- | This object describes a TON wallet card, which is shown on the profile page of a user to everyone.
--
-- Source: <https://core.telegram.org/bots/api#tonwalletcard>.
-- Codec directions: decoded from responses, encoded into requests.
data TonWalletCard = MkTonWalletCard
  { -- | Address of the wallet
    --
    -- Wire key: @address@.
    address :: Text
  , -- | Balance of the wallet, in the smallest units of the cryptocurrency, as a decimal number
    --
    -- Wire key: @amount@.
    amount :: Text
  , -- | Stickers placed on the card
    --
    -- Wire key: @stickers@.
    stickers :: [TonWalletCardSticker]
  , -- | Optional. Address of the NFT of one of the stickers, whose colors must be used for the card background; omitted if the default background must be used
    --
    -- Wire key: @background_nft_address@.
    -- Omitted from an encoded request when it is @Nothing@.
    background_nft_address :: Maybe Text
  }
  deriving stock (Eq, Show)

-- | Initialize a 'TonWalletCard' from its required fields.
--
-- Every optional field starts absent, every optional true-flag starts
-- false, and raw additional parameters start empty.
mkTonWalletCard :: Text -> Text -> [TonWalletCardSticker] -> TonWalletCard
mkTonWalletCard arg0 arg1 arg2 =
  MkTonWalletCard
    { address = arg0
    , amount = arg1
    , stickers = arg2
    , background_nft_address = Nothing
    }

instance FromJSON TonWalletCard where
  parseJSON = withObject "TonWalletCard" $ \obj ->
    do
      field_0 <- requiredWith obj "address" parseJSON
      field_1 <- requiredWith obj "amount" parseJSON
      field_2 <- requiredWith obj "stickers" (parseList parseJSON)
      field_3 <- optionalWith obj "background_nft_address" parseJSON
      pure
        MkTonWalletCard
          { address = field_0
          , amount = field_1
          , stickers = field_2
          , background_nft_address = field_3
          }

instance ToJSON TonWalletCard where
  toJSON x =
    jsonObject
      ( concat
          [ jsonField "address" x.address
          , jsonField "amount" x.amount
          , jsonField "stickers" x.stickers
          , jsonOptional "background_nft_address" x.background_nft_address
          ]
      )
  toEncoding = toEncoding . toJSON
