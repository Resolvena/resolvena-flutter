/// The Resolvena AI support messenger for Flutter.
///
/// One widget puts the messenger a website shows into your app — full
/// screen, in Persian or English — and introduces the signed-in user with
/// proof. Everything about what it says lives in your Resolvena workspace.
///
/// ```dart
/// ResolvenaMessenger.open(
///   context,
///   options: ResolvenaOptions(workspaceKey: 'd24_pk_…', locale: ResolvenaLocale.fa),
/// );
/// ```
library;

export 'src/events.dart'
    show
        ResolvenaCloseRequested,
        ResolvenaError,
        ResolvenaEvent,
        ResolvenaReady,
        ResolvenaState;
export 'src/messenger.dart'
    show ResolvenaMessenger, ResolvenaMessengerController;
export 'src/options.dart'
    show ResolvenaLocale, ResolvenaOptions, ResolvenaTheme;
export 'src/user.dart' show ResolvenaUser;
