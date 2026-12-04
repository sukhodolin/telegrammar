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
module Telegram.Bot.Internal.Group.ChatShareThemeUniqueGift
  ( ChatShareThemeUniqueGift (..)
  , mkChatShareThemeUniqueGift
  ) where

import Data.Aeson (FromJSON (..), ToJSON (..), Value (..), withObject)
import Telegram.Bot.Internal.Group.UniqueGift (UniqueGift)
import Telegram.Bot.Support (checkStringConstant, jsonField, jsonLiteral, jsonObject, requiredWith)

-- | The theme based on a unique gift owned by the user or the chat.
--
-- Source: <https://core.telegram.org/bots/api#chatsharethemeuniquegift>.
-- Codec directions: decoded from responses, encoded into requests.
--
-- Supplied constants: @type@ = @"unique_gift"@.
data ChatShareThemeUniqueGift = MkChatShareThemeUniqueGift
  { -- | The gift
    --
    -- Wire key: @gift@.
    gift :: UniqueGift
  }
  deriving stock (Eq, Show)

-- | Initialize a 'ChatShareThemeUniqueGift' from its required fields.
--
-- Every optional field starts absent, every optional true-flag starts
-- false, and raw additional parameters start empty.
mkChatShareThemeUniqueGift :: UniqueGift -> ChatShareThemeUniqueGift
mkChatShareThemeUniqueGift arg0 =
  MkChatShareThemeUniqueGift
    { gift = arg0
    }

instance FromJSON ChatShareThemeUniqueGift where
  parseJSON = withObject "ChatShareThemeUniqueGift" $ \obj ->
    do
      checkStringConstant obj "type" "unique_gift"
      field_1 <- requiredWith obj "gift" parseJSON
      pure
        MkChatShareThemeUniqueGift
          { gift = field_1
          }

instance ToJSON ChatShareThemeUniqueGift where
  toJSON x =
    jsonObject
      ( concat
          [ jsonLiteral "type" (String "unique_gift")
          , jsonField "gift" x.gift
          ]
      )
  toEncoding = toEncoding . toJSON
