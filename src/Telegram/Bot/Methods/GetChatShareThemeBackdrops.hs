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
module Telegram.Bot.Methods.GetChatShareThemeBackdrops
  ( GetChatShareThemeBackdrops (..)
  , mkGetChatShareThemeBackdrops
  ) where

import Data.Aeson (FromJSON (..), Object)
import Telegram.Bot.Internal.Group.ChatShareThemeBackdrops (ChatShareThemeBackdrops)
import Telegram.Bot.Support (Method (..), planRequestBody)

-- | Use this method to get the list of backdrops, which can be used as the background of a theme of the screen for sharing a link to a user or a chat. Requires no parameters. Returns a ChatShareThemeBackdrops object.
--
-- Wire method spelling: @getChatShareThemeBackdrops@.
--
-- Source: <https://core.telegram.org/bots/api#getchatsharethemebackdrops>.
-- Result: @ChatShareThemeBackdrops@.
-- Every request is planned through the checked planner, so an extra-key
-- collision, a refused file source, or a documented local validator fails
-- before any transport runs.
data GetChatShareThemeBackdrops = MkGetChatShareThemeBackdrops
  { -- | Raw additional parameters, merged into the request beside the
    -- documented ones. A key colliding with a documented parameter or with
    -- an allocated attachment part is refused by the checked planner.
    extra :: Object
  }
  deriving stock (Eq, Show)

-- | Initialize a 'GetChatShareThemeBackdrops' from its required fields.
--
-- Every optional field starts absent, every optional true-flag starts
-- false, and raw additional parameters start empty.
mkGetChatShareThemeBackdrops :: GetChatShareThemeBackdrops
mkGetChatShareThemeBackdrops =
  MkGetChatShareThemeBackdrops
    { extra = mempty
    }

instance Method GetChatShareThemeBackdrops where
  type Result GetChatShareThemeBackdrops = ChatShareThemeBackdrops
  methodName _ = "getChatShareThemeBackdrops"
  planRequest x =
    planRequestBody
      "getChatShareThemeBackdrops"
      []
      []
      x.extra
  parseResult _ = parseJSON
