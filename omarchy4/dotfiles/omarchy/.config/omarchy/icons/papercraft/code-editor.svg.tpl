<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Code</title>
  <desc>A code editor window with a closing tag: angle brackets in the main color and a slash in the highlight.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <rect x="76" y="92" width="360" height="328" rx="22" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <rect x="76" y="92" width="360" height="328" rx="22" fill="{{ icon_body }}" stroke="{{ icon_edge }}" stroke-width="3"/>
    <g fill="none" stroke-width="36" stroke-linecap="round" stroke-linejoin="round">
      <path d="M188 186L118 256L188 326M324 186L394 256L324 326" stroke="{{ icon_shadow }}" transform="translate(0 8)"/>
      <path d="M188 186L118 256L188 326M324 186L394 256L324 326" stroke="url(#main)"/>
      <path d="M284 168L228 344" stroke="{{ icon_shadow }}" transform="translate(0 8)"/>
      <path d="M284 168L228 344" stroke="{{ icon_mark }}"/>
    </g>
  </g>
</svg>
