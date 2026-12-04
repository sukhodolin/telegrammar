{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DuplicateRecordFields #-}
{-# LANGUAGE LambdaCase #-}
{-# LANGUAGE NoFieldSelectors #-}
{-# LANGUAGE OverloadedRecordDot #-}
{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE TypeFamilies #-}

-- | One method's request record, initializer, and result association.
--
-- Import this module qualified to update an optional parameter, which is
-- the supported idiom for a record whose field labels repeat across
-- methods.
--
-- Generated. Do not edit.
module Telegram.Bot.Methods.EditMessageWidgetData
  ( EditMessageWidgetData (..)
  , mkEditMessageWidgetData
  ) where

import Data.Aeson (FromJSON (..), Object)
import Data.Int (Int64)
import Data.Text (Text)
import Telegram.Bot.Internal.Group.IntegerOrString (IntegerOrString)
import Telegram.Bot.Support (Method (..), TrueValue, encodeJson, planRequestBody, plannedMaybe)

-- | Use this method to edit data of a widget in a message sent by the bot or via the bot (for inline bots). Public data of a shared widget can be changed at most once per second. On success, True is returned.
--
-- Wire method spelling: @editMessageWidgetData@.
--
-- Source: <https://core.telegram.org/bots/api#editmessagewidgetdata>.
-- Result: @TrueValue@.
-- Every request is planned through the checked planner, so an extra-key
-- collision, a refused file source, or a documented local validator fails
-- before any transport runs.
data EditMessageWidgetData = MkEditMessageWidgetData
  { -- | Required if inline_message_id is not specified. Unique identifier for the target chat or username of the target supergroup in the format \@username.
    --
    -- Wire key: @chat_id@.
    -- Omitted from an encoded request when it is @Nothing@.
    chat_id :: Maybe IntegerOrString
  , -- | Required if inline_message_id is not specified. Identifier of the message with the widget.
    --
    -- Wire key: @message_id@.
    -- Omitted from an encoded request when it is @Nothing@.
    message_id :: Maybe Int64
  , -- | Required if chat_id and message_id are not specified. Identifier of the inline message.
    --
    -- Wire key: @inline_message_id@.
    -- Omitted from an encoded request when it is @Nothing@.
    inline_message_id :: Maybe Text
  , -- | New public data of the widget, 0-1024 bytes; pass an empty string to remove the public data. If omitted, then the public data isn\'t changed.
    --
    -- Wire key: @public_data@.
    -- Omitted from an encoded request when it is @Nothing@.
    public_data :: Maybe Text
  , -- | New data of the widget, which is specific to the message, 0-1024 bytes; pass an empty string to remove the data. If omitted, then the data isn\'t changed.
    --
    -- Wire key: @chat_data@.
    -- Omitted from an encoded request when it is @Nothing@.
    chat_data :: Maybe Text
  , -- | Raw additional parameters, merged into the request beside the
    -- documented ones. A key colliding with a documented parameter or with
    -- an allocated attachment part is refused by the checked planner.
    extra :: Object
  }
  deriving stock (Eq, Show)

-- | Initialize a 'EditMessageWidgetData' from its required fields.
--
-- Every optional field starts absent, every optional true-flag starts
-- false, and raw additional parameters start empty.
mkEditMessageWidgetData :: EditMessageWidgetData
mkEditMessageWidgetData =
  MkEditMessageWidgetData
    { chat_id = Nothing
    , message_id = Nothing
    , inline_message_id = Nothing
    , public_data = Nothing
    , chat_data = Nothing
    , extra = mempty
    }

instance Method EditMessageWidgetData where
  type Result EditMessageWidgetData = TrueValue
  methodName _ = "editMessageWidgetData"
  planRequest x =
    planRequestBody
      "editMessageWidgetData"
      [ "chat_id"
      , "message_id"
      , "inline_message_id"
      , "public_data"
      , "chat_data"
      ]
      ( concat
          [ plannedMaybe "chat_id" x.chat_id encodeJson
          , plannedMaybe "message_id" x.message_id encodeJson
          , plannedMaybe "inline_message_id" x.inline_message_id encodeJson
          , plannedMaybe "public_data" x.public_data encodeJson
          , plannedMaybe "chat_data" x.chat_data encodeJson
          ]
      )
      x.extra
  parseResult _ = parseJSON
