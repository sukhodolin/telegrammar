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
module Telegram.Bot.Internal.Group.WidgetQueryType
  ( WidgetQueryType (..)
  ) where

import Data.Aeson (FromJSON (..), ToJSON (..), Value (..), withObject)
import Telegram.Bot.Internal.Group.WidgetQueryTypeData (WidgetQueryTypeData)
import Telegram.Bot.Internal.Group.WidgetQueryTypeSentTransaction (WidgetQueryTypeSentTransaction)
import Telegram.Bot.Internal.Group.WidgetQueryTypeSignData (WidgetQueryTypeSignData)
import Telegram.Bot.Support (tagField)

-- | This object describes the type of a query from a widget. Currently, it can be one of
-- \- WidgetQueryTypeData
-- \- WidgetQueryTypeSignData
-- \- WidgetQueryTypeSentTransaction
--
-- Source: <https://core.telegram.org/bots/api#widgetquerytype>.
-- Codec directions: decoded from responses, encoded into requests.
data WidgetQueryType
  = WidgetQueryTypeViaWidgetQueryTypeData WidgetQueryTypeData
  | WidgetQueryTypeViaWidgetQueryTypeSentTransaction WidgetQueryTypeSentTransaction
  | WidgetQueryTypeViaWidgetQueryTypeSignData WidgetQueryTypeSignData
  | -- | A value this decoder does not recognize, preserved verbatim so
    -- the raw payload survives the boundary.
    WidgetQueryTypeUnknown Value
  deriving stock (Eq, Show)

instance FromJSON WidgetQueryType where
  parseJSON = withObject "WidgetQueryType" $ \obj -> do
    tag_ <- tagField obj "type"
    case tag_ of
      "data" ->
        WidgetQueryTypeViaWidgetQueryTypeData <$> parseJSON (Object obj)
      "sent_transaction" ->
        WidgetQueryTypeViaWidgetQueryTypeSentTransaction <$> parseJSON (Object obj)
      "sign_data" ->
        WidgetQueryTypeViaWidgetQueryTypeSignData <$> parseJSON (Object obj)
      _ -> pure (WidgetQueryTypeUnknown (Object obj))

instance ToJSON WidgetQueryType where
  toJSON = \case
    WidgetQueryTypeViaWidgetQueryTypeData member_ -> toJSON member_
    WidgetQueryTypeViaWidgetQueryTypeSentTransaction member_ -> toJSON member_
    WidgetQueryTypeViaWidgetQueryTypeSignData member_ -> toJSON member_
    WidgetQueryTypeUnknown raw_ -> raw_
  toEncoding = toEncoding . toJSON
