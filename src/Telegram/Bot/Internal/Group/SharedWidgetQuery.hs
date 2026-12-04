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
module Telegram.Bot.Internal.Group.SharedWidgetQuery
  ( SharedWidgetQuery (..)
  , mkSharedWidgetQuery
  ) where

import Data.Aeson (FromJSON (..), ToJSON (..), withObject)
import Data.Text (Text)
import Telegram.Bot.Internal.Group.User (User)
import Telegram.Bot.Internal.Group.WidgetQueryType (WidgetQueryType)
import Telegram.Bot.Support (jsonField, jsonObject, requiredWith)

-- | This object represents an incoming query from a forwarded message with a shared widget created by the bot. Use answerWidgetQuery to answer the query. Each user can send at most 5 queries per 5 seconds to the bot from all its widgets.
--
-- Source: <https://core.telegram.org/bots/api#sharedwidgetquery>.
-- Codec directions: decoded from responses, encoded into requests.
data SharedWidgetQuery = MkSharedWidgetQuery
  { -- | Unique identifier for this query
    --
    -- Wire key: @id@.
    id :: Text
  , -- | Sender
    --
    -- Wire key: @from@.
    from :: User
  , -- | Type of the query
    --
    -- Wire key: @type@.
    type_ :: WidgetQueryType
  , -- | Data of the query, 1-64 bytes
    --
    -- Wire key: @data@.
    data_ :: Text
  , -- | Unique identifier of the shared widget, which sent the query
    --
    -- Wire key: @widget_id@.
    widget_id :: Text
  }
  deriving stock (Eq, Show)

-- | Initialize a 'SharedWidgetQuery' from its required fields.
--
-- Every optional field starts absent, every optional true-flag starts
-- false, and raw additional parameters start empty.
mkSharedWidgetQuery :: Text -> User -> WidgetQueryType -> Text -> Text -> SharedWidgetQuery
mkSharedWidgetQuery arg0 arg1 arg2 arg3 arg4 =
  MkSharedWidgetQuery
    { id = arg0
    , from = arg1
    , type_ = arg2
    , data_ = arg3
    , widget_id = arg4
    }

instance FromJSON SharedWidgetQuery where
  parseJSON = withObject "SharedWidgetQuery" $ \obj ->
    do
      field_0 <- requiredWith obj "id" parseJSON
      field_1 <- requiredWith obj "from" parseJSON
      field_2 <- requiredWith obj "type" parseJSON
      field_3 <- requiredWith obj "data" parseJSON
      field_4 <- requiredWith obj "widget_id" parseJSON
      pure
        MkSharedWidgetQuery
          { id = field_0
          , from = field_1
          , type_ = field_2
          , data_ = field_3
          , widget_id = field_4
          }

instance ToJSON SharedWidgetQuery where
  toJSON x =
    jsonObject
      ( concat
          [ jsonField "id" x.id
          , jsonField "from" x.from
          , jsonField "type" x.type_
          , jsonField "data" x.data_
          , jsonField "widget_id" x.widget_id
          ]
      )
  toEncoding = toEncoding . toJSON
