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
module Telegram.Bot.Internal.Group.ChatShareTheme
  ( ChatShareTheme (..)
  ) where

import Data.Aeson (FromJSON (..), ToJSON (..), Value (..), withObject)
import Telegram.Bot.Internal.Group.ChatShareThemeEmoji (ChatShareThemeEmoji)
import Telegram.Bot.Internal.Group.ChatShareThemeUniqueGift (ChatShareThemeUniqueGift)
import Telegram.Bot.Support (tagField)

-- | This object describes the theme of the screen for sharing a link to a user or a chat. Currently, it can be one of
-- \- ChatShareThemeEmoji
-- \- ChatShareThemeUniqueGift
--
-- Source: <https://core.telegram.org/bots/api#chatsharetheme>.
-- Codec directions: decoded from responses, encoded into requests.
data ChatShareTheme
  = ChatShareThemeViaChatShareThemeEmoji ChatShareThemeEmoji
  | ChatShareThemeViaChatShareThemeUniqueGift ChatShareThemeUniqueGift
  | -- | A value this decoder does not recognize, preserved verbatim so
    -- the raw payload survives the boundary.
    ChatShareThemeUnknown Value
  deriving stock (Eq, Show)

instance FromJSON ChatShareTheme where
  parseJSON = withObject "ChatShareTheme" $ \obj -> do
    tag_ <- tagField obj "type"
    case tag_ of
      "emoji" ->
        ChatShareThemeViaChatShareThemeEmoji <$> parseJSON (Object obj)
      "unique_gift" ->
        ChatShareThemeViaChatShareThemeUniqueGift <$> parseJSON (Object obj)
      _ -> pure (ChatShareThemeUnknown (Object obj))

instance ToJSON ChatShareTheme where
  toJSON = \case
    ChatShareThemeViaChatShareThemeEmoji member_ -> toJSON member_
    ChatShareThemeViaChatShareThemeUniqueGift member_ -> toJSON member_
    ChatShareThemeUnknown raw_ -> raw_
  toEncoding = toEncoding . toJSON
