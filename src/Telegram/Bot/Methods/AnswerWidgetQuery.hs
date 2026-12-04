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
module Telegram.Bot.Methods.AnswerWidgetQuery
  ( AnswerWidgetQuery (..)
  , mkAnswerWidgetQuery
  ) where

import Data.Aeson (FromJSON (..), Object)
import Data.Text (Text)
import Telegram.Bot.Support (Method (..), TrueValue, encodeJson, planRequestBody, planned, plannedMaybe)

-- | Use this method to send an answer to a query from a widget. The query must be answered within 15 seconds. The answer is received only by the widget that sent the query and doesn\'t change data of the widget; use editMessageWidgetData or editSharedWidgetData to change it. On success, True is returned.
--
-- Wire method spelling: @answerWidgetQuery@.
--
-- Source: <https://core.telegram.org/bots/api#answerwidgetquery>.
-- Result: @TrueValue@.
-- Every request is planned through the checked planner, so an extra-key
-- collision, a refused file source, or a documented local validator fails
-- before any transport runs.
data AnswerWidgetQuery = MkAnswerWidgetQuery
  { -- | Unique identifier for the query to be answered
    --
    -- Wire key: @widget_query_id@.
    widget_query_id :: Text
  , -- | Data to be returned to the widget, 0-1024 bytes
    --
    -- Wire key: @data@.
    -- Omitted from an encoded request when it is @Nothing@.
    data_ :: Maybe Text
  , -- | Raw additional parameters, merged into the request beside the
    -- documented ones. A key colliding with a documented parameter or with
    -- an allocated attachment part is refused by the checked planner.
    extra :: Object
  }
  deriving stock (Eq, Show)

-- | Initialize a 'AnswerWidgetQuery' from its required fields.
--
-- Every optional field starts absent, every optional true-flag starts
-- false, and raw additional parameters start empty.
mkAnswerWidgetQuery :: Text -> AnswerWidgetQuery
mkAnswerWidgetQuery arg0 =
  MkAnswerWidgetQuery
    { widget_query_id = arg0
    , data_ = Nothing
    , extra = mempty
    }

instance Method AnswerWidgetQuery where
  type Result AnswerWidgetQuery = TrueValue
  methodName _ = "answerWidgetQuery"
  planRequest x =
    planRequestBody
      "answerWidgetQuery"
      [ "widget_query_id"
      , "data"
      ]
      ( concat
          [ planned "widget_query_id" (encodeJson x.widget_query_id)
          , plannedMaybe "data" x.data_ encodeJson
          ]
      )
      x.extra
  parseResult _ = parseJSON
