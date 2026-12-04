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
module Telegram.Bot.Internal.Group.EmojiType
  ( EmojiType (..)
  ) where

import Data.Aeson (FromJSON (..), ToJSON (..), Value (..), withObject)
import Telegram.Bot.Internal.Group.EmojiTypeCustomEmoji (EmojiTypeCustomEmoji)
import Telegram.Bot.Internal.Group.EmojiTypeEmoji (EmojiTypeEmoji)
import Telegram.Bot.Support (tagField)

-- | This object describes an emoji. Currently, it can be one of
-- \- EmojiTypeEmoji
-- \- EmojiTypeCustomEmoji
--
-- Source: <https://core.telegram.org/bots/api#emojitype>.
-- Codec directions: decoded from responses, encoded into requests.
data EmojiType
  = EmojiTypeViaEmojiTypeCustomEmoji EmojiTypeCustomEmoji
  | EmojiTypeViaEmojiTypeEmoji EmojiTypeEmoji
  | -- | A value this decoder does not recognize, preserved verbatim so
    -- the raw payload survives the boundary.
    EmojiTypeUnknown Value
  deriving stock (Eq, Show)

instance FromJSON EmojiType where
  parseJSON = withObject "EmojiType" $ \obj -> do
    tag_ <- tagField obj "type"
    case tag_ of
      "custom_emoji" ->
        EmojiTypeViaEmojiTypeCustomEmoji <$> parseJSON (Object obj)
      "emoji" ->
        EmojiTypeViaEmojiTypeEmoji <$> parseJSON (Object obj)
      _ -> pure (EmojiTypeUnknown (Object obj))

instance ToJSON EmojiType where
  toJSON = \case
    EmojiTypeViaEmojiTypeCustomEmoji member_ -> toJSON member_
    EmojiTypeViaEmojiTypeEmoji member_ -> toJSON member_
    EmojiTypeUnknown raw_ -> raw_
  toEncoding = toEncoding . toJSON
