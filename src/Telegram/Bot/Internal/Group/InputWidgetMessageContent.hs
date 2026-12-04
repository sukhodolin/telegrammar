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
module Telegram.Bot.Internal.Group.InputWidgetMessageContent
  ( InputWidgetMessageContent (..)
  , mkInputWidgetMessageContent
  ) where

import Data.Aeson (ToJSON (..))
import Data.Int (Int64)
import Data.Text (Text)
import Telegram.Bot.Internal.Group.MessageEntity (MessageEntity)
import Telegram.Bot.Support (jsonField, jsonObject, jsonOptional)

-- | Represents the content of a message with an HTML widget to be sent as the result of an inline query. Currently, widgets can\'t be sent in response to inline queries in the production environment.
--
-- Source: <https://core.telegram.org/bots/api#inputwidgetmessagecontent>.
-- Codec directions: encoded into requests.
data InputWidgetMessageContent = MkInputWidgetMessageContent
  { -- | HTML code of the widget, 1-32768 bytes. The code must not exceed 4096 bytes when compressed by zlib with the maximum compression level.
    --
    -- Wire key: @html@.
    html :: Text
  , -- | Optional. Width of the widget in logical pixels; omit if the widget must occupy the whole width of the message bubble. The width is clamped by the app to the range from 200 to the maximum width of the message bubble.
    --
    -- Wire key: @width@.
    -- Omitted from an encoded request when it is @Nothing@.
    width :: Maybe Int64
  , -- | Optional. Height of the widget in logical pixels; omit if the height of the widget isn\'t fixed. The height is clamped by the app to the range 50-600.
    --
    -- Wire key: @height@.
    -- Omitted from an encoded request when it is @Nothing@.
    height :: Maybe Int64
  , -- | Optional. Public data of the widget, 0-1024 bytes, which will be available wherever the widget is shown. If the widget is shared, then all messages with it will have the same public data.
    --
    -- Wire key: @public_data@.
    -- Omitted from an encoded request when it is @Nothing@.
    public_data :: Maybe Text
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
  , -- | Optional. Pass True to allow the widget to send queries to the bot
    --
    -- Wire key: @allow_queries@.
    -- Omitted from an encoded request when it is @Nothing@.
    allow_queries :: Maybe Bool
  , -- | Optional. Pass True to create a shared widget. Each message sent from the result creates a separate shared widget, whose identifier is received by the bot only in the field widget_id of queries from the widget. To send an existing shared widget in response to an inline query, use InputSharedWidgetMessageContent instead.
    --
    -- Wire key: @is_shared@.
    -- Omitted from an encoded request when it is @Nothing@.
    is_shared :: Maybe Bool
  }
  deriving stock (Eq, Show)

-- | Initialize a 'InputWidgetMessageContent' from its required fields.
--
-- Every optional field starts absent, every optional true-flag starts
-- false, and raw additional parameters start empty.
mkInputWidgetMessageContent :: Text -> InputWidgetMessageContent
mkInputWidgetMessageContent arg0 =
  MkInputWidgetMessageContent
    { html = arg0
    , width = Nothing
    , height = Nothing
    , public_data = Nothing
    , chat_data = Nothing
    , caption = Nothing
    , parse_mode = Nothing
    , caption_entities = Nothing
    , show_caption_above_media = Nothing
    , allow_queries = Nothing
    , is_shared = Nothing
    }

instance ToJSON InputWidgetMessageContent where
  toJSON x =
    jsonObject
      ( concat
          [ jsonField "html" x.html
          , jsonOptional "width" x.width
          , jsonOptional "height" x.height
          , jsonOptional "public_data" x.public_data
          , jsonOptional "chat_data" x.chat_data
          , jsonOptional "caption" x.caption
          , jsonOptional "parse_mode" x.parse_mode
          , jsonOptional "caption_entities" x.caption_entities
          , jsonOptional "show_caption_above_media" x.show_caption_above_media
          , jsonOptional "allow_queries" x.allow_queries
          , jsonOptional "is_shared" x.is_shared
          ]
      )
  toEncoding = toEncoding . toJSON
