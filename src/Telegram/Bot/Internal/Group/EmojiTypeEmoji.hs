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
module Telegram.Bot.Internal.Group.EmojiTypeEmoji
  ( EmojiTypeEmoji (..)
  , mkEmojiTypeEmoji
  ) where

import Data.Aeson (FromJSON (..), ToJSON (..), Value (..), withObject)
import Data.Text (Text)
import Telegram.Bot.Support (checkStringConstant, jsonField, jsonLiteral, jsonObject, requiredWith)

-- | A regular emoji.
--
-- Source: <https://core.telegram.org/bots/api#emojitypeemoji>.
-- Codec directions: decoded from responses, encoded into requests.
--
-- Supplied constants: @type@ = @"emoji"@.
data EmojiTypeEmoji = MkEmojiTypeEmoji
  { -- | The emoji
    --
    -- Wire key: @emoji@.
    emoji :: Text
  }
  deriving stock (Eq, Show)

-- | Initialize a 'EmojiTypeEmoji' from its required fields.
--
-- Every optional field starts absent, every optional true-flag starts
-- false, and raw additional parameters start empty.
mkEmojiTypeEmoji :: Text -> EmojiTypeEmoji
mkEmojiTypeEmoji arg0 =
  MkEmojiTypeEmoji
    { emoji = arg0
    }

instance FromJSON EmojiTypeEmoji where
  parseJSON = withObject "EmojiTypeEmoji" $ \obj ->
    do
      checkStringConstant obj "type" "emoji"
      field_1 <- requiredWith obj "emoji" parseJSON
      pure
        MkEmojiTypeEmoji
          { emoji = field_1
          }

instance ToJSON EmojiTypeEmoji where
  toJSON x =
    jsonObject
      ( concat
          [ jsonLiteral "type" (String "emoji")
          , jsonField "emoji" x.emoji
          ]
      )
  toEncoding = toEncoding . toJSON
