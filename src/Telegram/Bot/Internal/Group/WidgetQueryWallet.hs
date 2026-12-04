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
module Telegram.Bot.Internal.Group.WidgetQueryWallet
  ( WidgetQueryWallet (..)
  , mkWidgetQueryWallet
  ) where

import Data.Aeson (FromJSON (..), ToJSON (..), withObject)
import Data.Text (Text)
import Telegram.Bot.Support (jsonField, jsonObject, jsonOptional, optionalWith, requiredWith)

-- | This object describes a TON wallet of the user, which is used in a query from a widget.
--
-- Source: <https://core.telegram.org/bots/api#widgetquerywallet>.
-- Codec directions: decoded from responses, encoded into requests.
data WidgetQueryWallet = MkWidgetQueryWallet
  { -- | Address of the wallet
    --
    -- Wire key: @address@.
    address :: Text
  , -- | Balance of the wallet, in the smallest units of the cryptocurrency, as a decimal number
    --
    -- Wire key: @amount@.
    amount :: Text
  , -- | Optional. Hex-encoded public key of the wallet; omitted if unknown
    --
    -- Wire key: @public_key@.
    -- Omitted from an encoded request when it is @Nothing@.
    public_key :: Maybe Text
  , -- | Optional. Base64-encoded serialized StateInit of the wallet contract; omitted if and only if public_key is omitted
    --
    -- Wire key: @state_init@.
    -- Omitted from an encoded request when it is @Nothing@.
    state_init :: Maybe Text
  }
  deriving stock (Eq, Show)

-- | Initialize a 'WidgetQueryWallet' from its required fields.
--
-- Every optional field starts absent, every optional true-flag starts
-- false, and raw additional parameters start empty.
mkWidgetQueryWallet :: Text -> Text -> WidgetQueryWallet
mkWidgetQueryWallet arg0 arg1 =
  MkWidgetQueryWallet
    { address = arg0
    , amount = arg1
    , public_key = Nothing
    , state_init = Nothing
    }

instance FromJSON WidgetQueryWallet where
  parseJSON = withObject "WidgetQueryWallet" $ \obj ->
    do
      field_0 <- requiredWith obj "address" parseJSON
      field_1 <- requiredWith obj "amount" parseJSON
      field_2 <- optionalWith obj "public_key" parseJSON
      field_3 <- optionalWith obj "state_init" parseJSON
      pure
        MkWidgetQueryWallet
          { address = field_0
          , amount = field_1
          , public_key = field_2
          , state_init = field_3
          }

instance ToJSON WidgetQueryWallet where
  toJSON x =
    jsonObject
      ( concat
          [ jsonField "address" x.address
          , jsonField "amount" x.amount
          , jsonOptional "public_key" x.public_key
          , jsonOptional "state_init" x.state_init
          ]
      )
  toEncoding = toEncoding . toJSON
