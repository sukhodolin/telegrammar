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
module Telegram.Bot.Internal.Group.ChatShareThemeEmoji
  ( ChatShareThemeEmoji (..)
  , mkChatShareThemeEmoji
  ) where

import Data.Aeson (FromJSON (..), ToJSON (..), Value (..), withObject)
import Data.Int (Int64)
import Telegram.Bot.Internal.Group.EmojiType (EmojiType)
import Telegram.Bot.Support (checkStringConstant, jsonField, jsonLiteral, jsonObject, jsonOptional, optionalWith, parseInt64, parseList, requiredWith)

-- | The theme with emoji placed on a background.
--
-- Source: <https://core.telegram.org/bots/api#chatsharethemeemoji>.
-- Codec directions: decoded from responses, encoded into requests.
--
-- Supplied constants: @type@ = @"emoji"@.
data ChatShareThemeEmoji = MkChatShareThemeEmoji
  { -- | The emoji; 0-6 regular or custom emoji
    --
    -- Wire key: @emojis@.
    emojis :: [EmojiType]
  , -- | Optional. Identifier of the backdrop used as the background; omitted if the default background is used. Use getChatShareThemeBackdrops to get details about the backdrop.
    --
    -- Wire key: @background_backdrop_id@.
    -- Omitted from an encoded request when it is @Nothing@.
    background_backdrop_id :: Maybe Int64
  }
  deriving stock (Eq, Show)

-- | Initialize a 'ChatShareThemeEmoji' from its required fields.
--
-- Every optional field starts absent, every optional true-flag starts
-- false, and raw additional parameters start empty.
mkChatShareThemeEmoji :: [EmojiType] -> ChatShareThemeEmoji
mkChatShareThemeEmoji arg0 =
  MkChatShareThemeEmoji
    { emojis = arg0
    , background_backdrop_id = Nothing
    }

instance FromJSON ChatShareThemeEmoji where
  parseJSON = withObject "ChatShareThemeEmoji" $ \obj ->
    do
      checkStringConstant obj "type" "emoji"
      field_1 <- requiredWith obj "emojis" (parseList parseJSON)
      field_2 <- optionalWith obj "background_backdrop_id" parseInt64
      pure
        MkChatShareThemeEmoji
          { emojis = field_1
          , background_backdrop_id = field_2
          }

instance ToJSON ChatShareThemeEmoji where
  toJSON x =
    jsonObject
      ( concat
          [ jsonLiteral "type" (String "emoji")
          , jsonField "emojis" x.emojis
          , jsonOptional "background_backdrop_id" x.background_backdrop_id
          ]
      )
  toEncoding = toEncoding . toJSON
