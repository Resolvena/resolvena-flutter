import 'user.dart';

/// The language the messenger opens in. It speaks Persian and English.
enum ResolvenaLocale {
  /// Persian.
  fa,

  /// English.
  en,
}

/// The messenger's colours.
enum ResolvenaTheme {
  /// Light.
  light,

  /// Dark.
  dark,
}

/// Everything the messenger needs to open: the workspace, and who is here.
class ResolvenaOptions {
  /// The workspace, and who is here.
  const ResolvenaOptions({
    required this.workspaceKey,
    this.locale = ResolvenaLocale.fa,
    this.theme = ResolvenaTheme.light,
    this.user,
    this.origin = defaultOrigin,
  });

  /// Where the messenger is served from. Only for a self-hosted Resolvena.
  static const defaultOrigin = 'https://resolvena.com';

  /// The workspace's public key, from Settings → Install. It looks like
  /// `d24_pk_…` and is safe to ship in the app: it is on every page of the
  /// site too.
  final String workspaceKey;

  /// The language the messenger opens in.
  final ResolvenaLocale locale;

  /// Light or dark.
  final ResolvenaTheme theme;

  /// Who is signed in, if anyone. See [ResolvenaUser] for how to prove it.
  final ResolvenaUser? user;

  /// The origin the messenger is loaded from, without a trailing slash.
  final String origin;

  /// The page the WebView loads.
  ///
  /// `/{locale}/widget` with `app=1` — the messenger's own address, in the
  /// mode made for native apps: full screen, open at once, a close button
  /// that asks the app to put it away, and the signed-in user in the query
  /// exactly as the web loader passes them.
  Uri get uri {
    final base =
        origin.endsWith('/') ? origin.substring(0, origin.length - 1) : origin;
    final query = <String, String>{
      'key': workspaceKey,
      'theme': theme.name,
      'app': '1',
      ...?user?.toQueryParameters(),
    };
    return Uri.parse('$base/${locale.name}/widget')
        .replace(queryParameters: query);
  }

  /// A copy with some fields changed.
  ResolvenaOptions copyWith({
    String? workspaceKey,
    ResolvenaLocale? locale,
    ResolvenaTheme? theme,
    ResolvenaUser? user,
    String? origin,
  }) =>
      ResolvenaOptions(
        workspaceKey: workspaceKey ?? this.workspaceKey,
        locale: locale ?? this.locale,
        theme: theme ?? this.theme,
        user: user ?? this.user,
        origin: origin ?? this.origin,
      );
}
