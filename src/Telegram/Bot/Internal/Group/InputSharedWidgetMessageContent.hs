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
module Telegram.Bot.Internal.Group.InputSharedWidgetMessageContent
  ( InputSharedWidgetMessageContent (..)
  , mkInputSharedWidgetMessageContent
  ) where

import Data.Aeson (ToJSON (..))
import Data.Text (Text)
import Telegram.Bot.Internal.Group.MessageEntity (MessageEntity)
import Telegram.Bot.Support (jsonField, jsonObject, jsonOptional)

-- | Represents the content of a message with a shared widget to be sent as the result of an inline query. Currently, widgets can\'t be sent in response to inline queries in the production environment.
--
-- Source: <https://core.telegram.org/bots/api#inputsharedwidgetmessagecontent>.
-- Codec directions: encoded into requests.
data InputSharedWidgetMessageContent = MkInputSharedWidgetMessageContent
  { -- | Unique identifier of the shared widget created by the bot
    --
    -- Wire key: @widget_id@.
    widget_id :: Text
  , -- | Optional. Data of the widget, which is specific to the message, 0-1024 bytes
    --
    -- Wire key: @chat_data@.
    -- Omitted from an encoded request when it is @Nothing@.
    chat_data :: Maybe Text
  , -- | Optional. Widget caption, 0-1024 characters after entities parsing
    --
    -- Wire key: @caption@.
    -- Omitted from an encoded request when it is @Nothing@.
    caption :: Maybe Text
  , -- | Optional. Mode for parsing entities in the widget caption. See formatting options for more details.
    --
    -- Wire key: @parse_mode@.
    -- Omitted from an encoded request when it is @Nothing@.
    parse_mode :: Maybe Text
  , -- | Optional. List of special entities that appear in the caption, which can be specified instead of parse_mode
    --
    -- Wire key: @caption_entities@.
    -- Omitted from an encoded request when it is @Nothing@.
    caption_entities :: Maybe [MessageEntity]
  , -- | Optional. Pass True if the caption must be shown above the widget
    --
    -- Wire key: @show_caption_above_media@.
    -- Omitted from an encoded request when it is @Nothing@.
    show_caption_above_media :: Maybe Bool
  }
  deriving stock (Eq, Show)

-- | Initialize a 'InputSharedWidgetMessageContent' from its required fields.
--
-- Every optional field starts absent, every optional true-flag starts
-- false, and raw additional parameters start empty.
mkInputSharedWidgetMessageContent :: Text -> InputSharedWidgetMessageContent
mkInputSharedWidgetMessageContent arg0 =
  MkInputSharedWidgetMessageContent
    { widget_id = arg0
    , chat_data = Nothing
    , caption = Nothing
    , parse_mode = Nothing
    , caption_entities = Nothing
    , show_caption_above_media = Nothing
    }

instance ToJSON InputSharedWidgetMessageContent where
  toJSON x =
    jsonObject
      ( concat
          [ jsonField "widget_id" x.widget_id
          , jsonOptional "chat_data" x.chat_data
          , jsonOptional "caption" x.caption
          , jsonOptional "parse_mode" x.parse_mode
          , jsonOptional "caption_entities" x.caption_entities
          , jsonOptional "show_caption_above_media" x.show_caption_above_media
          ]
      )
  toEncoding = toEncoding . toJSON
