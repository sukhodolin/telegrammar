# Changelog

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
