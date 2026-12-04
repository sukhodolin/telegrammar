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
module Telegram.Bot.Internal.Group.WidgetQueryTypeSignData
  ( WidgetQueryTypeSignData (..)
  , mkWidgetQueryTypeSignData
  ) where

import Data.Aeson (FromJSON (..), ToJSON (..), Value (..), withObject)
import Data.Text (Text)
import Telegram.Bot.Internal.Group.WidgetQueryWallet (WidgetQueryWallet)
import Telegram.Bot.Support (checkStringConstant, jsonField, jsonLiteral, jsonObject, requiredWith)

-- | The query contains data signed by a TON wallet of the user who sent the query. The data is signed for the domain bot\<bot_id\>, where \<bot_id\> is the identifier of the bot.
--
-- Source: <https://core.telegram.org/bots/api#widgetquerytypesigndata>.
-- Codec directions: decoded from responses, encoded into requests.
--
-- Supplied constants: @type@ = @"sign_data"@.
data WidgetQueryTypeSignData = MkWidgetQueryTypeSignData
  { -- | The wallet that signed the data
    --
    -- Wire key: @wallet@.
    wallet :: WidgetQueryWallet
  , -- | JSON-serialized signed data
    --
    -- Wire key: @sign_data@.
    sign_data :: Text
  }
  deriving stock (Eq, Show)

-- | Initialize a 'WidgetQueryTypeSignData' from its required fields.
--
-- Every optional field starts absent, every optional true-flag starts
-- false, and raw additional parameters start empty.
mkWidgetQueryTypeSignData :: WidgetQueryWallet -> Text -> WidgetQueryTypeSignData
mkWidgetQueryTypeSignData arg0 arg1 =
  MkWidgetQueryTypeSignData
    { wallet = arg0
    , sign_data = arg1
    }

instance FromJSON WidgetQueryTypeSignData where
  parseJSON = withObject "WidgetQueryTypeSignData" $ \obj ->
    do
      checkStringConstant obj "type" "sign_data"
      field_1 <- requiredWith obj "wallet" parseJSON
      field_2 <- requiredWith obj "sign_data" parseJSON
      pure
        MkWidgetQueryTypeSignData
          { wallet = field_1
          , sign_data = field_2
          }

instance ToJSON WidgetQueryTypeSignData where
  toJSON x =
    jsonObject
      ( concat
          [ jsonLiteral "type" (String "sign_data")
          , jsonField "wallet" x.wallet
          , jsonField "sign_data" x.sign_data
          ]
      )
  toEncoding = toEncoding . toJSON
