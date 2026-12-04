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
module Telegram.Bot.Internal.Group.User
  ( User (..)
  , mkUser
  ) where

import Data.Aeson (FromJSON (..), ToJSON (..), withObject)
import Data.Int (Int64)
import Data.Text (Text)
import Telegram.Bot.Support (jsonField, jsonFlag, jsonObject, jsonOptional, optionalTrueFlag, optionalWith, parseInt64, requiredWith)

-- | This object represents a Telegram user or bot.
--
-- Source: <https://core.telegram.org/bots/api#user>.
-- Codec directions: decoded from responses, encoded into requests.
data User = MkUser
  { -- | Unique identifier for this user or bot. This number may have more than 32 significant bits and some programming languages may have difficulty\/silent defects in interpreting it. But it has at most 52 significant bits, so a 64-bit integer or double-precision float type are safe for storing this identifier.
    --
    -- Wire key: @id@.
    id :: Int64
  , -- | True, if this user is a bot
    --
    -- Wire key: @is_bot@.
    is_bot :: Bool
  , -- | User\'s or bot\'s first name
    --
    -- Wire key: @first_name@.
    first_name :: Text
  , -- | Optional. User\'s or bot\'s last name
    --
    -- Wire key: @last_name@.
    -- Omitted from an encoded request when it is @Nothing@.
    last_name :: Maybe Text
  , -- | Optional. User\'s or bot\'s username
    --
    -- Wire key: @username@.
    -- Omitted from an encoded request when it is @Nothing@.
    username :: Maybe Text
  , -- | Optional. IETF language tag of the user\'s language
    --
    -- Wire key: @language_code@.
    -- Omitted from an encoded request when it is @Nothing@.
    language_code :: Maybe Text
  , -- | Optional. True, if this user is a Telegram Premium user
    --
    -- Wire key: @is_premium@.
    -- Omitted from an encoded request when it is @False@.
    is_premium :: Bool
  , -- | Optional. True, if this user added the bot to the attachment menu
    --
    -- Wire key: @added_to_attachment_menu@.
    -- Omitted from an encoded request when it is @False@.
    added_to_attachment_menu :: Bool
  }
  deriving stock (Eq, Show)

-- | Initialize a 'User' from its required fields.
--
-- Every optional field starts absent, every optional true-flag starts
-- false, and raw additional parameters start empty.
mkUser :: Int64 -> Bool -> Text -> User
mkUser arg0 arg1 arg2 =
  MkUser
    { id = arg0
    , is_bot = arg1
    , first_name = arg2
    , last_name = Nothing
    , username = Nothing
    , language_code = Nothing
    , is_premium = False
    , added_to_attachment_menu = False
    }

instance FromJSON User where
  parseJSON = withObject "User" $ \obj ->
    do
      field_0 <- requiredWith obj "id" parseInt64
      field_1 <- requiredWith obj "is_bot" parseJSON
      field_2 <- requiredWith obj "first_name" parseJSON
      field_3 <- optionalWith obj "last_name" parseJSON
      field_4 <- optionalWith obj "username" parseJSON
      field_5 <- optionalWith obj "language_code" parseJSON
      field_6 <- optionalTrueFlag obj "is_premium"
      field_7 <- optionalTrueFlag obj "added_to_attachment_menu"
      pure
        MkUser
          { id = field_0
          , is_bot = field_1
          , first_name = field_2
          , last_name = field_3
          , username = field_4
          , language_code = field_5
          , is_premium = field_6
          , added_to_attachment_menu = field_7
          }

instance ToJSON User where
  toJSON x =
    jsonObject
      ( concat
          [ jsonField "id" x.id
          , jsonField "is_bot" x.is_bot
          , jsonField "first_name" x.first_name
          , jsonOptional "last_name" x.last_name
          , jsonOptional "username" x.username
          , jsonOptional "language_code" x.language_code
          , jsonFlag "is_premium" x.is_premium
          , jsonFlag "added_to_attachment_menu" x.added_to_attachment_menu
          ]
      )
  toEncoding = toEncoding . toJSON
