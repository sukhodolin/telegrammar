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
module Telegram.Bot.Methods.EditSharedWidgetData
  ( EditSharedWidgetData (..)
  , mkEditSharedWidgetData
  ) where

import Data.Aeson (FromJSON (..), Object)
import Data.Int (Int64)
import Data.Text (Text)
import Telegram.Bot.Support (Method (..), TrueValue, encodeJson, planRequestBody, planned, plannedMaybe)

-- | Use this method to edit public data of a shared widget created by the bot. A shared widget can be edited at most once per second. On success, True is returned.
--
-- Wire method spelling: @editSharedWidgetData@.
--
-- Source: <https://core.telegram.org/bots/api#editsharedwidgetdata>.
-- Result: @TrueValue@.
-- Every request is planned through the checked planner, so an extra-key
-- collision, a refused file source, or a documented local validator fails
-- before any transport runs.
data EditSharedWidgetData = MkEditSharedWidgetData
  { -- | Unique identifier of the shared widget
    --
    -- Wire key: @widget_id@.
    widget_id :: Text
  , -- | New public data of the widget, 0-1024 bytes; pass an empty string to remove the public data
    --
    -- Wire key: @public_data@.
    public_data :: Text
  , -- | The maximum amount of time in seconds that the public data of the widget may be cached client-side; 5-3600. If omitted, then the current value is kept, which is 30 by default.
    --
    -- Wire key: @cache_time@.
    -- Omitted from an encoded request when it is @Nothing@.
    cache_time :: Maybe Int64
  , -- | Raw additional parameters, merged into the request beside the
    -- documented ones. A key colliding with a documented parameter or with
    -- an allocated attachment part is refused by the checked planner.
    extra :: Object
  }
  deriving stock (Eq, Show)

-- | Initialize a 'EditSharedWidgetData' from its required fields.
--
-- Every optional field starts absent, every optional true-flag starts
-- false, and raw additional parameters start empty.
mkEditSharedWidgetData :: Text -> Text -> EditSharedWidgetData
mkEditSharedWidgetData arg0 arg1 =
  MkEditSharedWidgetData
    { widget_id = arg0
    , public_data = arg1
    , cache_time = Nothing
    , extra = mempty
    }

instance Method EditSharedWidgetData where
  type Result EditSharedWidgetData = TrueValue
  methodName _ = "editSharedWidgetData"
  planRequest x =
    planRequestBody
      "editSharedWidgetData"
      [ "widget_id"
      , "public_data"
      , "cache_time"
      ]
      ( concat
          [ planned "widget_id" (encodeJson x.widget_id)
          , planned "public_data" (encodeJson x.public_data)
          , plannedMaybe "cache_time" x.cache_time encodeJson
          ]
      )
      x.extra
  parseResult _ = parseJSON
