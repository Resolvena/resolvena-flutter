import 'dart:convert';

/// What the messenger tells the app, over the `ResolvenaHost` channel.
///
/// The messages are the ones the web loader receives from its frame —
/// `{source: "dastyar24", type: …}` — as JSON strings. `dastyar24` is the
/// loader's original name and is a contract with every site that embeds
/// it; it is not going to change.
sealed class ResolvenaEvent {
  const ResolvenaEvent();

  /// The event a channel message carries, or null for anything that is
  /// not one of ours — a page can post other things.
  static ResolvenaEvent? parse(String message) {
    Object? decoded;
    try {
      decoded = jsonDecode(message);
    } on FormatException {
      return null;
    }
    if (decoded is! Map || decoded['source'] != 'dastyar24') return null;
    switch (decoded['type']) {
      case 'ready':
        return const ResolvenaReady();
      case 'state':
        return ResolvenaState(
          open: decoded['open'] == true,
          unread: switch (decoded['unread']) {
            final int n => n,
            final num n => n.toInt(),
            _ => 0,
          },
        );
      case 'close':
        return const ResolvenaCloseRequested();
      case 'error':
        return ResolvenaError(
            reason: decoded['reason']?.toString() ?? 'unknown');
      default:
        return null;
    }
  }
}

/// The messenger has booted and is showing the conversation.
class ResolvenaReady extends ResolvenaEvent {
  /// See [ResolvenaReady].
  const ResolvenaReady();
}

/// Whether the panel is open, and how many replies are unread.
class ResolvenaState extends ResolvenaEvent {
  /// See [ResolvenaState].
  const ResolvenaState({required this.open, required this.unread});

  /// Whether the conversation panel is open. Inside an app it always is.
  final bool open;

  /// Replies that landed while nobody was looking.
  final int unread;
}

/// The person pressed the messenger's close button: pop the screen.
class ResolvenaCloseRequested extends ResolvenaEvent {
  /// See [ResolvenaCloseRequested].
  const ResolvenaCloseRequested();
}

/// The messenger could not start — a wrong key, a revoked one, no network.
class ResolvenaError extends ResolvenaEvent {
  /// See [ResolvenaError].
  const ResolvenaError({required this.reason});

  /// What went wrong, in the messenger's words.
  final String reason;
}
