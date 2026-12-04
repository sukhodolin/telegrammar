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
module Telegram.Bot.Internal.Group.WidgetQueryTypeData
  ( WidgetQueryTypeData (..)
  , mkWidgetQueryTypeData
  ) where

import Data.Aeson (FromJSON (..), ToJSON (..), Value (..), withObject)
import Telegram.Bot.Internal.Group.TonWalletCard (TonWalletCard)
import Telegram.Bot.Support (checkStringConstant, jsonLiteral, jsonObject, jsonOptional, optionalWith)

-- | The query contains data for the bot.
--
-- Source: <https://core.telegram.org/bots/api#widgetquerytypedata>.
-- Codec directions: decoded from responses, encoded into requests.
--
-- Supplied constants: @type@ = @"data"@.
data WidgetQueryTypeData = MkWidgetQueryTypeData
  { -- | Optional. TON wallet card of the user who sent the query, if it was sent to the bot along with the query
    --
    -- Wire key: @wallet_card@.
    -- Omitted from an encoded request when it is @Nothing@.
    wallet_card :: Maybe TonWalletCard
  }
  deriving stock (Eq, Show)

-- | Initialize a 'WidgetQueryTypeData' from its required fields.
--
-- Every optional field starts absent, every optional true-flag starts
-- false, and raw additional parameters start empty.
mkWidgetQueryTypeData :: WidgetQueryTypeData
mkWidgetQueryTypeData =
  MkWidgetQueryTypeData
    { wallet_card = Nothing
    }

instance FromJSON WidgetQueryTypeData where
  parseJSON = withObject "WidgetQueryTypeData" $ \obj ->
    do
      checkStringConstant obj "type" "data"
      field_1 <- optionalWith obj "wallet_card" parseJSON
      pure
        MkWidgetQueryTypeData
          { wallet_card = field_1
          }

instance ToJSON WidgetQueryTypeData where
  toJSON x =
    jsonObject
      ( concat
          [ jsonLiteral "type" (String "data")
          , jsonOptional "wallet_card" x.wallet_card
          ]
      )
  toEncoding = toEncoding . toJSON
