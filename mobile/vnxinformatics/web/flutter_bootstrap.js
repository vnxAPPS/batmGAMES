{{flutter_js}}
{{flutter_build_config}}

// One CanvasKit build for every browser, served from this folder (no
// Google CDN): the published copy keeps only canvaskit.js / canvaskit.wasm.
// The app renders into #app, which index.html keeps inside the safe area.
_flutter.loader.load({
  config: {
    canvasKitBaseUrl: 'canvaskit/',
    canvasKitVariant: 'full',
  },
  onEntrypointLoaded: async (engineInitializer) => {
    const appRunner = await engineInitializer.initializeEngine({
      hostElement: document.getElementById('app'),
    });
    await appRunner.runApp();
  },
});
