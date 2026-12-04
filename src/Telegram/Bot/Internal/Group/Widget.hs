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
module Telegram.Bot.Internal.Group.Widget
  ( Widget (..)
  , mkWidget
  ) where

import Data.Aeson (FromJSON (..), ToJSON (..), withObject)
import Data.Int (Int64)
import Data.Text (Text)
import Telegram.Bot.Support (jsonField, jsonObject, jsonOptional, optionalWith, parseInt64, requiredWith)

-- | This object describes an HTML widget.
--
-- Source: <https://core.telegram.org/bots/api#widget>.
-- Codec directions: decoded from responses, encoded into requests.
data Widget = MkWidget
  { -- | Optional. Unique identifier of the shared widget, which can be used to send the widget again using the method sendSharedWidget; omitted if the widget isn\'t shared
    --
    -- Wire key: @id@.
    -- Omitted from an encoded request when it is @Nothing@.
    id :: Maybe Text
  , -- | Optional. Width of the widget in logical pixels; omitted if the widget must occupy the whole width of the message bubble
    --
    -- Wire key: @width@.
    -- Omitted from an encoded request when it is @Nothing@.
    width :: Maybe Int64
  , -- | Optional. Height of the widget in logical pixels; omitted if the height of the widget isn\'t fixed
    --
    -- Wire key: @height@.
    -- Omitted from an encoded request when it is @Nothing@.
    height :: Maybe Int64
  , -- | HTML code of the widget
    --
    -- Wire key: @html@.
    html :: Text
  , -- | Optional. Public data of the widget, which is available wherever the widget is shown. All messages with a shared widget have the same public data.
    --
    -- Wire key: @public_data@.
    -- Omitted from an encoded request when it is @Nothing@.
    public_data :: Maybe Text
  , -- | Optional. Data of the widget, which is specific to the message
    --
    -- Wire key: @chat_data@.
    -- Omitted from an encoded request when it is @Nothing@.
    chat_data :: Maybe Text
  }
  deriving stock (Eq, Show)

-- | Initialize a 'Widget' from its required fields.
--
-- Every optional field starts absent, every optional true-flag starts
-- false, and raw additional parameters start empty.
mkWidget :: Text -> Widget
mkWidget arg0 =
  MkWidget
    { id = Nothing
    , width = Nothing
    , height = Nothing
    , html = arg0
    , public_data = Nothing
    , chat_data = Nothing
    }

instance FromJSON Widget where
  parseJSON = withObject "Widget" $ \obj ->
    do
      field_0 <- optionalWith obj "id" parseJSON
      field_1 <- optionalWith obj "width" parseInt64
      field_2 <- optionalWith obj "height" parseInt64
      field_3 <- requiredWith obj "html" parseJSON
      field_4 <- optionalWith obj "public_data" parseJSON
      field_5 <- optionalWith obj "chat_data" parseJSON
      pure
        MkWidget
          { id = field_0
          , width = field_1
          , height = field_2
          , html = field_3
          , public_data = field_4
          , chat_data = field_5
          }

instance ToJSON Widget where
  toJSON x =
    jsonObject
      ( concat
          [ jsonOptional "id" x.id
          , jsonOptional "width" x.width
          , jsonOptional "height" x.height
          , jsonField "html" x.html
          , jsonOptional "public_data" x.public_data
          , jsonOptional "chat_data" x.chat_data
          ]
      )
  toEncoding = toEncoding . toJSON
