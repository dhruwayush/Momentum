{{flutter_js}}
{{flutter_build_config}}

// Everything comes from our own address, fonts for other alphabets included
// (see vercel.json). "full" is the one version that runs in every browser.
_flutter.loader.load({
  config: { canvasKitVariant: 'full', fontFallbackBaseUrl: 'fonts/' },
});
