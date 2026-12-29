<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Kubernetes</title>
  <desc>A ship's wheel with seven spokes in a terminal window.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <rect x="76" y="92" width="360" height="328" rx="22" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <rect x="76" y="92" width="360" height="328" rx="22" fill="{{ icon_body }}" stroke="{{ icon_edge }}" stroke-width="3"/>
    <g transform="translate(0 8)"><g fill="none" stroke="{{ icon_shadow }}" stroke-linecap="round"><circle cx="256" cy="256" r="84" stroke-width="24"/><path d="M256 256L256.0 128.0M256 256L356.1 176.2M256 256L380.8 284.5M256 256L311.5 371.3M256 256L200.5 371.3M256 256L131.2 284.5M256 256L155.9 176.2" stroke-width="18"/></g></g>
    <g fill="none" stroke="{{ icon_main }}" stroke-linecap="round"><circle cx="256" cy="256" r="84" stroke-width="24"/><path d="M256 256L256.0 128.0M256 256L356.1 176.2M256 256L380.8 284.5M256 256L311.5 371.3M256 256L200.5 371.3M256 256L131.2 284.5M256 256L155.9 176.2" stroke-width="18"/></g>
    <circle cx="256" cy="256" r="28" fill="{{ icon_mark }}"/>
  </g>
</svg>
