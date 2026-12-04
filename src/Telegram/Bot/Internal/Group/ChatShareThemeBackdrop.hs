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
module Telegram.Bot.Internal.Group.ChatShareThemeBackdrop
  ( ChatShareThemeBackdrop (..)
  , mkChatShareThemeBackdrop
  ) where

import Data.Aeson (FromJSON (..), ToJSON (..), withObject)
import Data.Int (Int64)
import Data.Text (Text)
import Telegram.Bot.Internal.Group.UniqueGiftBackdropColors (UniqueGiftBackdropColors)
import Telegram.Bot.Support (jsonField, jsonObject, parseInt64, requiredWith)

-- | This object describes a backdrop, which can be used as the background of a theme of the screen for sharing a link to a user or a chat.
--
-- Source: <https://core.telegram.org/bots/api#chatsharethemebackdrop>.
-- Codec directions: decoded from responses, encoded into requests.
data ChatShareThemeBackdrop = MkChatShareThemeBackdrop
  { -- | Unique identifier of the backdrop
    --
    -- Wire key: @id@.
    id :: Int64
  , -- | Name of the backdrop
    --
    -- Wire key: @name@.
    name :: Text
  , -- | Colors of the backdrop
    --
    -- Wire key: @colors@.
    colors :: UniqueGiftBackdropColors
  }
  deriving stock (Eq, Show)

-- | Initialize a 'ChatShareThemeBackdrop' from its required fields.
--
-- Every optional field starts absent, every optional true-flag starts
-- false, and raw additional parameters start empty.
mkChatShareThemeBackdrop :: Int64 -> Text -> UniqueGiftBackdropColors -> ChatShareThemeBackdrop
mkChatShareThemeBackdrop arg0 arg1 arg2 =
  MkChatShareThemeBackdrop
    { id = arg0
    , name = arg1
    , colors = arg2
    }

instance FromJSON ChatShareThemeBackdrop where
  parseJSON = withObject "ChatShareThemeBackdrop" $ \obj ->
    do
      field_0 <- requiredWith obj "id" parseInt64
      field_1 <- requiredWith obj "name" parseJSON
      field_2 <- requiredWith obj "colors" parseJSON
      pure
        MkChatShareThemeBackdrop
          { id = field_0
          , name = field_1
          , colors = field_2
          }

instance ToJSON ChatShareThemeBackdrop where
  toJSON x =
    jsonObject
      ( concat
          [ jsonField "id" x.id
          , jsonField "name" x.name
          , jsonField "colors" x.colors
          ]
      )
  toEncoding = toEncoding . toJSON
