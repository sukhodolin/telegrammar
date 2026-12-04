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
module Telegram.Bot.Internal.Group.WidgetQueryTypeSentTransaction
  ( WidgetQueryTypeSentTransaction (..)
  , mkWidgetQueryTypeSentTransaction
  ) where

import Data.Aeson (FromJSON (..), ToJSON (..), Value (..), withObject)
import Data.Text (Text)
import Telegram.Bot.Internal.Group.WidgetQueryWallet (WidgetQueryWallet)
import Telegram.Bot.Support (checkStringConstant, jsonField, jsonLiteral, jsonObject, requiredWith)

-- | The query notifies the bot about a transaction sent from a TON wallet of the user who sent the query.
--
-- Source: <https://core.telegram.org/bots/api#widgetquerytypesenttransaction>.
-- Codec directions: decoded from responses, encoded into requests.
--
-- Supplied constants: @type@ = @"sent_transaction"@.
data WidgetQueryTypeSentTransaction = MkWidgetQueryTypeSentTransaction
  { -- | The wallet from which the transaction was sent
    --
    -- Wire key: @wallet@.
    wallet :: WidgetQueryWallet
  , -- | Value of msg_hash of the transaction
    --
    -- Wire key: @msg_hash@.
    msg_hash :: Text
  }
  deriving stock (Eq, Show)

-- | Initialize a 'WidgetQueryTypeSentTransaction' from its required fields.
--
-- Every optional field starts absent, every optional true-flag starts
-- false, and raw additional parameters start empty.
mkWidgetQueryTypeSentTransaction :: WidgetQueryWallet -> Text -> WidgetQueryTypeSentTransaction
mkWidgetQueryTypeSentTransaction arg0 arg1 =
  MkWidgetQueryTypeSentTransaction
    { wallet = arg0
    , msg_hash = arg1
    }

instance FromJSON WidgetQueryTypeSentTransaction where
  parseJSON = withObject "WidgetQueryTypeSentTransaction" $ \obj ->
    do
      checkStringConstant obj "type" "sent_transaction"
      field_1 <- requiredWith obj "wallet" parseJSON
      field_2 <- requiredWith obj "msg_hash" parseJSON
      pure
        MkWidgetQueryTypeSentTransaction
          { wallet = field_1
          , msg_hash = field_2
          }

instance ToJSON WidgetQueryTypeSentTransaction where
  toJSON x =
    jsonObject
      ( concat
          [ jsonLiteral "type" (String "sent_transaction")
          , jsonField "wallet" x.wallet
          , jsonField "msg_hash" x.msg_hash
          ]
      )
  toEncoding = toEncoding . toJSON
