# tiktok

Shared root namespace for the documents of TikTok. It declares `TikTok` and nothing else; a package named `tiktok-y` extends it with `TikTok.Y`.

## Laws

- `TikTok` is an uninhabited namespace. A package named `tiktok-y` declares `TikTok.Y` beneath it and depends on this package.
