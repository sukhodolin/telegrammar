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
module Telegram.Bot.Methods.GetUniqueGift
  ( GetUniqueGift (..)
  , mkGetUniqueGift
  ) where

import Data.Aeson (FromJSON (..), Object)
import Data.Text (Text)
import Telegram.Bot.Internal.Group.UniqueGift (UniqueGift)
import Telegram.Bot.Support (Method (..), encodeJson, planRequestBody, planned)

-- | Use this method to get information about a unique gift by its name. Returns a UniqueGift object on success.
--
-- Wire method spelling: @getUniqueGift@.
--
-- Source: <https://core.telegram.org/bots/api#getuniquegift>.
-- Result: @UniqueGift@.
-- Every request is planned through the checked planner, so an extra-key
-- collision, a refused file source, or a documented local validator fails
-- before any transport runs.
data GetUniqueGift = MkGetUniqueGift
  { -- | Unique name of the gift
    --
    -- Wire key: @name@.
    name :: Text
  , -- | Raw additional parameters, merged into the request beside the
    -- documented ones. A key colliding with a documented parameter or with
    -- an allocated attachment part is refused by the checked planner.
    extra :: Object
  }
  deriving stock (Eq, Show)

-- | Initialize a 'GetUniqueGift' from its required fields.
--
-- Every optional field starts absent, every optional true-flag starts
-- false, and raw additional parameters start empty.
mkGetUniqueGift :: Text -> GetUniqueGift
mkGetUniqueGift arg0 =
  MkGetUniqueGift
    { name = arg0
    , extra = mempty
    }

instance Method GetUniqueGift where
  type Result GetUniqueGift = UniqueGift
  methodName _ = "getUniqueGift"
  planRequest x =
    planRequestBody
      "getUniqueGift"
      [ "name"
      ]
      ( concat
          [ planned "name" (encodeJson x.name)
          ]
      )
      x.extra
  parseResult _ = parseJSON
