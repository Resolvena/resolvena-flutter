## 0.1.0

First release.

- `ResolvenaMessenger`: the Resolvena messenger filling the view, in the mode made for apps — open at once, no launcher, a close button that asks the app to put it away. `ResolvenaMessenger.open(context, …)` and `ResolvenaMessenger.route(…)` put it on a page of its own.
- `ResolvenaOptions`: workspace key, Persian or English, light or dark, and the signed-in user.
- `ResolvenaUser`: introduce who is signed in, with proof when `hash` (computed on your server) is set.
- `ResolvenaMessengerController.identify()` for a user who signs in after the messenger opened.
- Callbacks: `onReady`, `onState`, `onUnread`, `onClose`, `onError`, `onOpenLink`.
- Microphone permission requests from the page (voice messages) are granted; links off Resolvena are handed to the app rather than followed.
