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
module Telegram.Bot.Internal.Group.WidgetQuery
  ( WidgetQuery (..)
  , mkWidgetQuery
  ) where

import Data.Aeson (FromJSON (..), ToJSON (..), withObject)
import Data.Int (Int64)
import Data.Text (Text)
import Telegram.Bot.Internal.Group.Chat (Chat)
import Telegram.Bot.Internal.Group.User (User)
import Telegram.Bot.Internal.Group.WidgetQueryType (WidgetQueryType)
import Telegram.Bot.Support (jsonField, jsonObject, jsonOptional, optionalWith, parseInt64, requiredWith)

-- | This object represents an incoming query from a widget in a message sent by the bot or via the bot. Use answerWidgetQuery to answer the query. Each user can send at most 5 queries per 5 seconds to the bot from all its widgets.
--
-- Source: <https://core.telegram.org/bots/api#widgetquery>.
-- Codec directions: decoded from responses, encoded into requests.
data WidgetQuery = MkWidgetQuery
  { -- | Unique identifier for this query
    --
    -- Wire key: @id@.
    id :: Text
  , -- | Sender
    --
    -- Wire key: @from@.
    from :: User
  , -- | Optional. Chat with the message containing the widget; omitted if the widget is in an inline message
    --
    -- Wire key: @chat@.
    -- Omitted from an encoded request when it is @Nothing@.
    chat :: Maybe Chat
  , -- | Optional. Identifier of the message containing the widget; omitted if the widget is in an inline message
    --
    -- Wire key: @message_id@.
    -- Omitted from an encoded request when it is @Nothing@.
    message_id :: Maybe Int64
  , -- | Optional. Identifier of the inline message containing the widget
    --
    -- Wire key: @inline_message_id@.
    -- Omitted from an encoded request when it is @Nothing@.
    inline_message_id :: Maybe Text
  , -- | Global identifier, uniquely corresponding to the chat to which the message with the widget was sent
    --
    -- Wire key: @chat_instance@.
    chat_instance :: Text
  , -- | Optional. For widgets in inline messages, type of the chat to which the message was sent. Can be either \"sender\" for a private chat with the inline query sender, \"private\", \"group\", \"supergroup\", or \"channel\".
    --
    -- Wire key: @chat_type@.
    -- Omitted from an encoded request when it is @Nothing@.
    chat_type :: Maybe Text
  , -- | Type of the query
    --
    -- Wire key: @type@.
    type_ :: WidgetQueryType
  , -- | Data of the query, 1-64 bytes
    --
    -- Wire key: @data@.
    data_ :: Text
  , -- | Optional. Unique identifier of the shared widget, which sent the query; omitted if the widget isn\'t shared
    --
    -- Wire key: @widget_id@.
    -- Omitted from an encoded request when it is @Nothing@.
    widget_id :: Maybe Text
  }
  deriving stock (Eq, Show)

-- | Initialize a 'WidgetQuery' from its required fields.
--
-- Every optional field starts absent, every optional true-flag starts
-- false, and raw additional parameters start empty.
mkWidgetQuery :: Text -> User -> Text -> WidgetQueryType -> Text -> WidgetQuery
mkWidgetQuery arg0 arg1 arg2 arg3 arg4 =
  MkWidgetQuery
    { id = arg0
    , from = arg1
    , chat = Nothing
    , message_id = Nothing
    , inline_message_id = Nothing
    , chat_instance = arg2
    , chat_type = Nothing
    , type_ = arg3
    , data_ = arg4
    , widget_id = Nothing
    }

instance FromJSON WidgetQuery where
  parseJSON = withObject "WidgetQuery" $ \obj ->
    do
      field_0 <- requiredWith obj "id" parseJSON
      field_1 <- requiredWith obj "from" parseJSON
      field_2 <- optionalWith obj "chat" parseJSON
      field_3 <- optionalWith obj "message_id" parseInt64
      field_4 <- optionalWith obj "inline_message_id" parseJSON
      field_5 <- requiredWith obj "chat_instance" parseJSON
      field_6 <- optionalWith obj "chat_type" parseJSON
      field_7 <- requiredWith obj "type" parseJSON
      field_8 <- requiredWith obj "data" parseJSON
      field_9 <- optionalWith obj "widget_id" parseJSON
      pure
        MkWidgetQuery
          { id = field_0
          , from = field_1
          , chat = field_2
          , message_id = field_3
          , inline_message_id = field_4
          , chat_instance = field_5
          , chat_type = field_6
          , type_ = field_7
          , data_ = field_8
          , widget_id = field_9
          }

instance ToJSON WidgetQuery where
  toJSON x =
    jsonObject
      ( concat
          [ jsonField "id" x.id
          , jsonField "from" x.from
          , jsonOptional "chat" x.chat
          , jsonOptional "message_id" x.message_id
          , jsonOptional "inline_message_id" x.inline_message_id
          , jsonField "chat_instance" x.chat_instance
          , jsonOptional "chat_type" x.chat_type
          , jsonField "type" x.type_
          , jsonField "data" x.data_
          , jsonOptional "widget_id" x.widget_id
          ]
      )
  toEncoding = toEncoding . toJSON
