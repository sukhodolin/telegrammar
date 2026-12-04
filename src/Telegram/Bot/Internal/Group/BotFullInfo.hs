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
module Telegram.Bot.Internal.Group.BotFullInfo
  ( BotFullInfo (..)
  , mkBotFullInfo
  ) where

import Data.Aeson (FromJSON (..), ToJSON (..), Value (..), withObject)
import Data.Int (Int64)
import Data.Text (Text)
import Telegram.Bot.Support (checkBooleanConstant, jsonField, jsonLiteral, jsonObject, jsonOptional, optionalWith, parseInt64, parseList, requiredWith)

-- | This object contains full information about the bot itself.
--
-- Source: <https://core.telegram.org/bots/api#botfullinfo>.
-- Codec directions: decoded from responses, encoded into requests.
--
-- Supplied constants: @is_bot@ = @true@.
data BotFullInfo = MkBotFullInfo
  { -- | Unique identifier for this bot. This number may have more than 32 significant bits and some programming languages may have difficulty\/silent defects in interpreting it. But it has at most 52 significant bits, so a 64-bit integer or double-precision float type are safe for storing this identifier.
    --
    -- Wire key: @id@.
    id :: Int64
  , -- | Bot\'s first name
    --
    -- Wire key: @first_name@.
    first_name :: Text
  , -- | Optional. Bot\'s username
    --
    -- Wire key: @username@.
    -- Omitted from an encoded request when it is @Nothing@.
    username :: Maybe Text
  , -- | Optional. If non-empty, the list of all active usernames of the bot
    --
    -- Wire key: @active_usernames@.
    -- Omitted from an encoded request when it is @Nothing@.
    active_usernames :: Maybe [Text]
  , -- | True, if the bot can be added to groups
    --
    -- Wire key: @can_join_groups@.
    can_join_groups :: Bool
  , -- | True, if privacy mode is disabled for the bot
    --
    -- Wire key: @can_read_all_group_messages@.
    can_read_all_group_messages :: Bool
  , -- | True, if the bot supports guest queries from chats it is not a member of
    --
    -- Wire key: @supports_guest_queries@.
    supports_guest_queries :: Bool
  , -- | True, if the bot supports inline queries
    --
    -- Wire key: @supports_inline_queries@.
    supports_inline_queries :: Bool
  , -- | Optional. Placeholder for inline queries, which is shown in the input field after the bot\'s username; omitted if the default placeholder is used
    --
    -- Wire key: @inline_query_placeholder@.
    -- Omitted from an encoded request when it is @Nothing@.
    inline_query_placeholder :: Maybe Text
  , -- | True, if the bot requests the location of the user with every inline query
    --
    -- Wire key: @needs_inline_query_location@.
    needs_inline_query_location :: Bool
  , -- | True, if the bot can be connected to a user account to manage it
    --
    -- Wire key: @can_connect_to_business@.
    can_connect_to_business :: Bool
  , -- | True, if the bot has a main Web App
    --
    -- Wire key: @has_main_web_app@.
    has_main_web_app :: Bool
  , -- | True, if the bot has forum topic mode enabled in private chats
    --
    -- Wire key: @has_topics_enabled@.
    has_topics_enabled :: Bool
  , -- | True, if the bot allows users to create and delete topics in private chats
    --
    -- Wire key: @allows_users_to_create_topics@.
    allows_users_to_create_topics :: Bool
  , -- | True, if topics in private chats with the bot are shown in a sidebar
    --
    -- Wire key: @has_topic_sidebar@.
    has_topic_sidebar :: Bool
  , -- | True, if other bots can be created to be controlled by the bot
    --
    -- Wire key: @can_manage_bots@.
    can_manage_bots :: Bool
  , -- | True, if the bot supports join request queries and can be assigned to process them
    --
    -- Wire key: @supports_join_request_queries@.
    supports_join_request_queries :: Bool
  }
  deriving stock (Eq, Show)

-- | Initialize a 'BotFullInfo' from its required fields.
--
-- Every optional field starts absent, every optional true-flag starts
-- false, and raw additional parameters start empty.
mkBotFullInfo :: Int64 -> Text -> Bool -> Bool -> Bool -> Bool -> Bool -> Bool -> Bool -> Bool -> Bool -> Bool -> Bool -> Bool -> BotFullInfo
mkBotFullInfo arg0 arg1 arg2 arg3 arg4 arg5 arg6 arg7 arg8 arg9 arg10 arg11 arg12 arg13 =
  MkBotFullInfo
    { id = arg0
    , first_name = arg1
    , username = Nothing
    , active_usernames = Nothing
    , can_join_groups = arg2
    , can_read_all_group_messages = arg3
    , supports_guest_queries = arg4
    , supports_inline_queries = arg5
    , inline_query_placeholder = Nothing
    , needs_inline_query_location = arg6
    , can_connect_to_business = arg7
    , has_main_web_app = arg8
    , has_topics_enabled = arg9
    , allows_users_to_create_topics = arg10
    , has_topic_sidebar = arg11
    , can_manage_bots = arg12
    , supports_join_request_queries = arg13
    }

instance FromJSON BotFullInfo where
  parseJSON = withObject "BotFullInfo" $ \obj ->
    do
      field_0 <- requiredWith obj "id" parseInt64
      checkBooleanConstant obj "is_bot" True
      field_2 <- requiredWith obj "first_name" parseJSON
      field_3 <- optionalWith obj "username" parseJSON
      field_4 <- optionalWith obj "active_usernames" (parseList parseJSON)
      field_5 <- requiredWith obj "can_join_groups" parseJSON
      field_6 <- requiredWith obj "can_read_all_group_messages" parseJSON
      field_7 <- requiredWith obj "supports_guest_queries" parseJSON
      field_8 <- requiredWith obj "supports_inline_queries" parseJSON
      field_9 <- optionalWith obj "inline_query_placeholder" parseJSON
      field_10 <- requiredWith obj "needs_inline_query_location" parseJSON
      field_11 <- requiredWith obj "can_connect_to_business" parseJSON
      field_12 <- requiredWith obj "has_main_web_app" parseJSON
      field_13 <- requiredWith obj "has_topics_enabled" parseJSON
      field_14 <- requiredWith obj "allows_users_to_create_topics" parseJSON
      field_15 <- requiredWith obj "has_topic_sidebar" parseJSON
      field_16 <- requiredWith obj "can_manage_bots" parseJSON
      field_17 <- requiredWith obj "supports_join_request_queries" parseJSON
      pure
        MkBotFullInfo
          { id = field_0
          , first_name = field_2
          , username = field_3
          , active_usernames = field_4
          , can_join_groups = field_5
          , can_read_all_group_messages = field_6
          , supports_guest_queries = field_7
          , supports_inline_queries = field_8
          , inline_query_placeholder = field_9
          , needs_inline_query_location = field_10
          , can_connect_to_business = field_11
          , has_main_web_app = field_12
          , has_topics_enabled = field_13
          , allows_users_to_create_topics = field_14
          , has_topic_sidebar = field_15
          , can_manage_bots = field_16
          , supports_join_request_queries = field_17
          }

instance ToJSON BotFullInfo where
  toJSON x =
    jsonObject
      ( concat
          [ jsonField "id" x.id
          , jsonLiteral "is_bot" (Bool True)
          , jsonField "first_name" x.first_name
          , jsonOptional "username" x.username
          , jsonOptional "active_usernames" x.active_usernames
          , jsonField "can_join_groups" x.can_join_groups
          , jsonField "can_read_all_group_messages" x.can_read_all_group_messages
          , jsonField "supports_guest_queries" x.supports_guest_queries
          , jsonField "supports_inline_queries" x.supports_inline_queries
          , jsonOptional "inline_query_placeholder" x.inline_query_placeholder
          , jsonField "needs_inline_query_location" x.needs_inline_query_location
          , jsonField "can_connect_to_business" x.can_connect_to_business
          , jsonField "has_main_web_app" x.has_main_web_app
          , jsonField "has_topics_enabled" x.has_topics_enabled
          , jsonField "allows_users_to_create_topics" x.allows_users_to_create_topics
          , jsonField "has_topic_sidebar" x.has_topic_sidebar
          , jsonField "can_manage_bots" x.can_manage_bots
          , jsonField "supports_join_request_queries" x.supports_join_request_queries
          ]
      )
  toEncoding = toEncoding . toJSON
