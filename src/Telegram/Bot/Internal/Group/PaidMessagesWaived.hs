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
module Telegram.Bot.Internal.Group.PaidMessagesWaived
  ( PaidMessagesWaived (..)
  , mkPaidMessagesWaived
  ) where

import Data.Aeson (FromJSON (..), ToJSON (..), withObject)
import Telegram.Bot.Support (jsonObject)

-- | Describes a service message about the sender of the message using a link of the other user, which allows sending messages to the user without paying Telegram Stars. Currently holds no information.
--
-- Source: <https://core.telegram.org/bots/api#paidmessageswaived>.
-- Codec directions: decoded from responses, encoded into requests.
data PaidMessagesWaived = MkPaidMessagesWaived
  deriving stock (Eq, Show)

-- | Initialize a 'PaidMessagesWaived' from its required fields.
--
-- Every optional field starts absent, every optional true-flag starts
-- false, and raw additional parameters start empty.
mkPaidMessagesWaived :: PaidMessagesWaived
mkPaidMessagesWaived = MkPaidMessagesWaived

instance FromJSON PaidMessagesWaived where
  parseJSON = withObject "PaidMessagesWaived" $ \_ ->
    pure MkPaidMessagesWaived

instance ToJSON PaidMessagesWaived where
  toJSON _ =
    jsonObject []
  toEncoding = toEncoding . toJSON
