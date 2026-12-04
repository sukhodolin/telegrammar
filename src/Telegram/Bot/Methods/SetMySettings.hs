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
module Telegram.Bot.Methods.SetMySettings
  ( SetMySettings (..)
  , mkSetMySettings
  ) where

import Data.Aeson (FromJSON (..), Object)
import Data.Int (Int64)
import Data.Text (Text)
import Telegram.Bot.Support (Method (..), TrueValue, encodeJson, planRequestBody, plannedMaybe)

-- | Use this method to change settings of the bot. Settings that aren\'t specified remain unchanged. Returns True on success.
--
-- Wire method spelling: @setMySettings@.
--
-- Source: <https://core.telegram.org/bots/api#setmysettings>.
-- Result: @TrueValue@.
-- Every request is planned through the checked planner, so an extra-key
-- collision, a refused file source, or a documented local validator fails
-- before any transport runs.
data SetMySettings = MkSetMySettings
  { -- | Pass True to enable inline mode for the bot or False to disable it
    --
    -- Wire key: @supports_inline_queries@.
    -- Omitted from an encoded request when it is @Nothing@.
    supports_inline_queries :: Maybe Bool
  , -- | New placeholder for inline queries, which is shown in the input field after the bot\'s username. Pass an empty string to use the default placeholder.
    --
    -- Wire key: @inline_query_placeholder@.
    -- Omitted from an encoded request when it is @Nothing@.
    inline_query_placeholder :: Maybe Text
  , -- | Pass True to request the location of the user with every inline query to the bot or False to stop requesting it
    --
    -- Wire key: @needs_inline_query_location@.
    -- Omitted from an encoded request when it is @Nothing@.
    needs_inline_query_location :: Maybe Bool
  , -- | Denominator of the share of chosen inline results received by the bot; the bot receives 1 out of inline_feedback_share_denominator chosen results. Must be one of 1, 10, 100, or 1000. Pass 0 to stop receiving chosen inline results.
    --
    -- Wire key: @inline_feedback_share_denominator@.
    -- Omitted from an encoded request when it is @Nothing@.
    inline_feedback_share_denominator :: Maybe Int64
  , -- | Pass True to allow adding the bot to groups or False to disallow it
    --
    -- Wire key: @can_join_groups@.
    -- Omitted from an encoded request when it is @Nothing@.
    can_join_groups :: Maybe Bool
  , -- | Pass True to disable privacy mode for the bot or False to enable it
    --
    -- Wire key: @can_read_all_group_messages@.
    -- Omitted from an encoded request when it is @Nothing@.
    can_read_all_group_messages :: Maybe Bool
  , -- | Pass True to allow connecting the bot to user accounts to manage them or False to disallow it
    --
    -- Wire key: @can_connect_to_business@.
    -- Omitted from an encoded request when it is @Nothing@.
    can_connect_to_business :: Maybe Bool
  , -- | Pass True to allow creating other bots that will be controlled by the bot or False to disallow it
    --
    -- Wire key: @can_manage_bots@.
    -- Omitted from an encoded request when it is @Nothing@.
    can_manage_bots :: Maybe Bool
  , -- | Pass True to allow guest queries to the bot from chats it isn\'t a member of or False to disallow them
    --
    -- Wire key: @supports_guest_queries@.
    -- Omitted from an encoded request when it is @Nothing@.
    supports_guest_queries :: Maybe Bool
  , -- | Pass True to allow assigning the bot to process join request queries or False to disallow it
    --
    -- Wire key: @supports_join_request_queries@.
    -- Omitted from an encoded request when it is @Nothing@.
    supports_join_request_queries :: Maybe Bool
  , -- | Pass True to enable forum topic mode in private chats with the bot or False to disable it
    --
    -- Wire key: @has_topics_enabled@.
    -- Omitted from an encoded request when it is @Nothing@.
    has_topics_enabled :: Maybe Bool
  , -- | Pass True to allow users to create and delete topics in private chats with the bot or False to disallow it
    --
    -- Wire key: @allows_users_to_create_topics@.
    -- Omitted from an encoded request when it is @Nothing@.
    allows_users_to_create_topics :: Maybe Bool
  , -- | Pass True to show topics in private chats with the bot in a sidebar or False to stop showing them in a sidebar
    --
    -- Wire key: @has_topic_sidebar@.
    -- Omitted from an encoded request when it is @Nothing@.
    has_topic_sidebar :: Maybe Bool
  , -- | Pass True to allow the bot to communicate with other bots in groups, private chats, and through business accounts or False to disallow it
    --
    -- Wire key: @can_communicate_with_bots@.
    -- Omitted from an encoded request when it is @Nothing@.
    can_communicate_with_bots :: Maybe Bool
  , -- | Mode in which the bot receives callback queries from buttons in messages sent by the bot. Must be one of \"default\" (the field message is always used and contains an InaccessibleMessage if the message is inaccessible to the bot), \"auto\" (the field inline_message_id is used instead of the field message if the message is inaccessible to the bot; the field message can still contain an inaccessible message if the message has just been deleted), or \"inline\" (the field inline_message_id is always used instead of the field message).
    --
    -- Wire key: @callback_query_mode@.
    -- Omitted from an encoded request when it is @Nothing@.
    callback_query_mode :: Maybe Text
  , -- | Raw additional parameters, merged into the request beside the
    -- documented ones. A key colliding with a documented parameter or with
    -- an allocated attachment part is refused by the checked planner.
    extra :: Object
  }
  deriving stock (Eq, Show)

-- | Initialize a 'SetMySettings' from its required fields.
--
-- Every optional field starts absent, every optional true-flag starts
-- false, and raw additional parameters start empty.
mkSetMySettings :: SetMySettings
mkSetMySettings =
  MkSetMySettings
    { supports_inline_queries = Nothing
    , inline_query_placeholder = Nothing
    , needs_inline_query_location = Nothing
    , inline_feedback_share_denominator = Nothing
    , can_join_groups = Nothing
    , can_read_all_group_messages = Nothing
    , can_connect_to_business = Nothing
    , can_manage_bots = Nothing
    , supports_guest_queries = Nothing
    , supports_join_request_queries = Nothing
    , has_topics_enabled = Nothing
    , allows_users_to_create_topics = Nothing
    , has_topic_sidebar = Nothing
    , can_communicate_with_bots = Nothing
    , callback_query_mode = Nothing
    , extra = mempty
    }

instance Method SetMySettings where
  type Result SetMySettings = TrueValue
  methodName _ = "setMySettings"
  planRequest x =
    planRequestBody
      "setMySettings"
      [ "supports_inline_queries"
      , "inline_query_placeholder"
      , "needs_inline_query_location"
      , "inline_feedback_share_denominator"
      , "can_join_groups"
      , "can_read_all_group_messages"
      , "can_connect_to_business"
      , "can_manage_bots"
      , "supports_guest_queries"
      , "supports_join_request_queries"
      , "has_topics_enabled"
      , "allows_users_to_create_topics"
      , "has_topic_sidebar"
      , "can_communicate_with_bots"
      , "callback_query_mode"
      ]
      ( concat
          [ plannedMaybe "supports_inline_queries" x.supports_inline_queries encodeJson
          , plannedMaybe "inline_query_placeholder" x.inline_query_placeholder encodeJson
          , plannedMaybe "needs_inline_query_location" x.needs_inline_query_location encodeJson
          , plannedMaybe "inline_feedback_share_denominator" x.inline_feedback_share_denominator encodeJson
          , plannedMaybe "can_join_groups" x.can_join_groups encodeJson
          , plannedMaybe "can_read_all_group_messages" x.can_read_all_group_messages encodeJson
          , plannedMaybe "can_connect_to_business" x.can_connect_to_business encodeJson
          , plannedMaybe "can_manage_bots" x.can_manage_bots encodeJson
          , plannedMaybe "supports_guest_queries" x.supports_guest_queries encodeJson
          , plannedMaybe "supports_join_request_queries" x.supports_join_request_queries encodeJson
          , plannedMaybe "has_topics_enabled" x.has_topics_enabled encodeJson
          , plannedMaybe "allows_users_to_create_topics" x.allows_users_to_create_topics encodeJson
          , plannedMaybe "has_topic_sidebar" x.has_topic_sidebar encodeJson
          , plannedMaybe "can_communicate_with_bots" x.can_communicate_with_bots encodeJson
          , plannedMaybe "callback_query_mode" x.callback_query_mode encodeJson
          ]
      )
      x.extra
  parseResult _ = parseJSON
