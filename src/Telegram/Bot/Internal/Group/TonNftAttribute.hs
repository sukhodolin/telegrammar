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
module Telegram.Bot.Internal.Group.TonNftAttribute
  ( TonNftAttribute (..)
  , mkTonNftAttribute
  ) where

import Data.Aeson (FromJSON (..), ToJSON (..), withObject)
import Data.Text (Text)
import Telegram.Bot.Support (jsonField, jsonObject, requiredWith)

-- | This object represents an attribute of an NFT in the TON blockchain.
--
-- Source: <https://core.telegram.org/bots/api#tonnftattribute>.
-- Codec directions: decoded from responses, encoded into requests.
data TonNftAttribute = MkTonNftAttribute
  { -- | Trait type of the attribute
    --
    -- Wire key: @trait_type@.
    trait_type :: Text
  , -- | Value of the attribute
    --
    -- Wire key: @value@.
    value :: Text
  }
  deriving stock (Eq, Show)

-- | Initialize a 'TonNftAttribute' from its required fields.
--
-- Every optional field starts absent, every optional true-flag starts
-- false, and raw additional parameters start empty.
mkTonNftAttribute :: Text -> Text -> TonNftAttribute
mkTonNftAttribute arg0 arg1 =
  MkTonNftAttribute
    { trait_type = arg0
    , value = arg1
    }

instance FromJSON TonNftAttribute where
  parseJSON = withObject "TonNftAttribute" $ \obj ->
    do
      field_0 <- requiredWith obj "trait_type" parseJSON
      field_1 <- requiredWith obj "value" parseJSON
      pure
        MkTonNftAttribute
          { trait_type = field_0
          , value = field_1
          }

instance ToJSON TonNftAttribute where
  toJSON x =
    jsonObject
      ( concat
          [ jsonField "trait_type" x.trait_type
          , jsonField "value" x.value
          ]
      )
  toEncoding = toEncoding . toJSON
