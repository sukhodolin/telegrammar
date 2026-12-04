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
module Telegram.Bot.Internal.Group.TonWalletTransfer
  ( TonWalletTransfer (..)
  , mkTonWalletTransfer
  ) where

import Data.Aeson (FromJSON (..), ToJSON (..), withObject)
import Data.Text (Text)
import Telegram.Bot.Support (jsonField, jsonObject, jsonOptional, optionalWith, requiredWith)

-- | Describes a service message about a transfer with a TON wallet.
--
-- Source: <https://core.telegram.org/bots/api#tonwallettransfer>.
-- Codec directions: decoded from responses, encoded into requests.
data TonWalletTransfer = MkTonWalletTransfer
  { -- | Unique identifier of the transaction; may be empty if the transfer hasn\'t been sent yet
    --
    -- Wire key: @transaction_id@.
    transaction_id :: Text
  , -- | Address of the transfer peer in the TON blockchain
    --
    -- Wire key: @peer_address@.
    peer_address :: Text
  , -- | The amount of transferred cryptocurrency, in the smallest units of the cryptocurrency, as a decimal number; negative for outgoing transfers
    --
    -- Wire key: @amount@.
    amount :: Text
  , -- | Optional. Comment added to the transfer; omitted if the comment is encrypted
    --
    -- Wire key: @comment@.
    -- Omitted from an encoded request when it is @Nothing@.
    comment :: Maybe Text
  }
  deriving stock (Eq, Show)

-- | Initialize a 'TonWalletTransfer' from its required fields.
--
-- Every optional field starts absent, every optional true-flag starts
-- false, and raw additional parameters start empty.
mkTonWalletTransfer :: Text -> Text -> Text -> TonWalletTransfer
mkTonWalletTransfer arg0 arg1 arg2 =
  MkTonWalletTransfer
    { transaction_id = arg0
    , peer_address = arg1
    , amount = arg2
    , comment = Nothing
    }

instance FromJSON TonWalletTransfer where
  parseJSON = withObject "TonWalletTransfer" $ \obj ->
    do
      field_0 <- requiredWith obj "transaction_id" parseJSON
      field_1 <- requiredWith obj "peer_address" parseJSON
      field_2 <- requiredWith obj "amount" parseJSON
      field_3 <- optionalWith obj "comment" parseJSON
      pure
        MkTonWalletTransfer
          { transaction_id = field_0
          , peer_address = field_1
          , amount = field_2
          , comment = field_3
          }

instance ToJSON TonWalletTransfer where
  toJSON x =
    jsonObject
      ( concat
          [ jsonField "transaction_id" x.transaction_id
          , jsonField "peer_address" x.peer_address
          , jsonField "amount" x.amount
          , jsonOptional "comment" x.comment
          ]
      )
  toEncoding = toEncoding . toJSON
