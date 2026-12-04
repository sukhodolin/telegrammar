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
module Telegram.Bot.Internal.Group.TonWalletCardSticker
  ( TonWalletCardSticker (..)
  , mkTonWalletCardSticker
  ) where

import Data.Aeson (FromJSON (..), ToJSON (..), withObject)
import Telegram.Bot.Internal.Group.AreaPosition (AreaPosition)
import Telegram.Bot.Internal.Group.TonNft (TonNft)
import Telegram.Bot.Support (jsonField, jsonObject, requiredWith)

-- | This object describes a sticker on a TON wallet card.
--
-- Source: <https://core.telegram.org/bots/api#tonwalletcardsticker>.
-- Codec directions: decoded from responses, encoded into requests.
data TonWalletCardSticker = MkTonWalletCardSticker
  { -- | Position of the sticker on the card
    --
    -- Wire key: @position@.
    position :: AreaPosition
  , -- | The NFT shown as the sticker
    --
    -- Wire key: @nft@.
    nft :: TonNft
  }
  deriving stock (Eq, Show)

-- | Initialize a 'TonWalletCardSticker' from its required fields.
--
-- Every optional field starts absent, every optional true-flag starts
-- false, and raw additional parameters start empty.
mkTonWalletCardSticker :: AreaPosition -> TonNft -> TonWalletCardSticker
mkTonWalletCardSticker arg0 arg1 =
  MkTonWalletCardSticker
    { position = arg0
    , nft = arg1
    }

instance FromJSON TonWalletCardSticker where
  parseJSON = withObject "TonWalletCardSticker" $ \obj ->
    do
      field_0 <- requiredWith obj "position" parseJSON
      field_1 <- requiredWith obj "nft" parseJSON
      pure
        MkTonWalletCardSticker
          { position = field_0
          , nft = field_1
          }

instance ToJSON TonWalletCardSticker where
  toJSON x =
    jsonObject
      ( concat
          [ jsonField "position" x.position
          , jsonField "nft" x.nft
          ]
      )
  toEncoding = toEncoding . toJSON
