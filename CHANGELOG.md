# Changelog

## 0.3.0.0

This release covers Bot API 10.5. It changes the public API, so code written for 0.2 must change.

Breaking changes:

- `getMe` returns the new type `BotFullInfo`, not `User`. Read the bot's id, names and settings from `BotFullInfo`.
- The fields that only a bot has moved from `User` to `BotFullInfo`. These fields are:
  - `can_join_groups`, `can_read_all_group_messages`, `can_connect_to_business`, `can_manage_bots`
  - `supports_inline_queries`, `supports_guest_queries`, `supports_join_request_queries`
  - `has_main_web_app`, `has_topics_enabled`, `allows_users_to_create_topics`
- `RichBlockExpandableBlockQuotation` and `InputRichBlockExpandableBlockQuotation` have the field `blocks`, a list of blocks, in place of the field `text`.

This release adds these features of Bot API 10.5:

- The method `setMySettings`, which changes the settings of the bot.
- The fields of `BotFullInfo` that `User` did not have: `active_usernames`, `inline_query_placeholder`, `needs_inline_query_location` and `has_topic_sidebar`.
- The field `inviter` of `WriteAccessAllowed`, for a user that the owner of the bot invited to the private chat with the bot.

## 0.2.0.0

This release covers Bot API 10.4. It changes the public API, so code written for 0.1 must change.

Breaking changes:

- In Bot API 10.4, a bot can send a message as an ephemeral reply to a callback query, without a chat. So `chat_id` is now an optional field of these send methods:
  - `SendMessage`, `SendRichMessage`, `SendPhoto`, `SendLivePhoto`, `SendAudio`, `SendDocument`, `SendVideo`
  - `SendAnimation`, `SendVoice`, `SendVideoNote`, `SendLocation`, `SendVenue`, `SendContact`, `SendSticker`
- The `mk<Method>` functions of these methods do not take the chat. Set it with a record update: `(SendMessage.mkSendMessage text) {SendMessage.chat_id = Just chat}`.
- `StoryAreaPosition` has the new name `AreaPosition`. Wallet cards use it too.

This release adds these features of Bot API 10.4:

- HTML widgets, with the methods `sendWidget`, `sendSharedWidget`, `editMessageWidgetData`, `editSharedWidgetData` and `answerWidgetQuery`.
- The `widget_query` and `shared_widget_query` updates, and the widget message contents for inline results.
- TON wallet cards, NFTs and wallet transfers.
- Chat share themes and `getChatShareThemeBackdrops`.
- `getUniqueGift` and `deleteBusinessAccountGift`.
- Quotes from rich messages, with `TextQuote.rich_texts` and `ReplyParameters.quote_rich_texts`.
- The `paid_messages_waived` service message.

## 0.1.0.0

The first release. It covers Bot API 10.3: every type and method, their JSON codecs, the checked request planner, and the resilient update decoder.
