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
module Telegram.Bot.Internal.Group.ChatShareThemeBackdrops
  ( ChatShareThemeBackdrops (..)
  , mkChatShareThemeBackdrops
  ) where

import Data.Aeson (FromJSON (..), ToJSON (..), withObject)
import Telegram.Bot.Internal.Group.ChatShareThemeBackdrop (ChatShareThemeBackdrop)
import Telegram.Bot.Support (jsonField, jsonObject, parseList, requiredWith)

-- | This object contains a list of backdrops, which can be used as the background of a theme of the screen for sharing a link to a user or a chat.
--
-- Source: <https://core.telegram.org/bots/api#chatsharethemebackdrops>.
-- Codec directions: decoded from responses, encoded into requests.
data ChatShareThemeBackdrops = MkChatShareThemeBackdrops
  { -- | The list of backdrops
    --
    -- Wire key: @backdrops@.
    backdrops :: [ChatShareThemeBackdrop]
  }
  deriving stock (Eq, Show)

-- | Initialize a 'ChatShareThemeBackdrops' from its required fields.
--
-- Every optional field starts absent, every optional true-flag starts
-- false, and raw additional parameters start empty.
mkChatShareThemeBackdrops :: [ChatShareThemeBackdrop] -> ChatShareThemeBackdrops
mkChatShareThemeBackdrops arg0 =
  MkChatShareThemeBackdrops
    { backdrops = arg0
    }

instance FromJSON ChatShareThemeBackdrops where
  parseJSON = withObject "ChatShareThemeBackdrops" $ \obj ->
    do
      field_0 <- requiredWith obj "backdrops" (parseList parseJSON)
      pure
        MkChatShareThemeBackdrops
          { backdrops = field_0
          }

instance ToJSON ChatShareThemeBackdrops where
  toJSON x =
    jsonObject
      ( concat
          [ jsonField "backdrops" x.backdrops
          ]
      )
  toEncoding = toEncoding . toJSON
