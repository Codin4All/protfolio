{{flutter_js}}
{{flutter_build_config}}

const useSoftwareRenderer = new URLSearchParams(window.location.search).has(
  'software-renderer',
);

_flutter.loader.load({
  config: useSoftwareRenderer
    ? { renderer: 'canvaskit', canvasKitForceCpuOnly: true }
    : {},
});
