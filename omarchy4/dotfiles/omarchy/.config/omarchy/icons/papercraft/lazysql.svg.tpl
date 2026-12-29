<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Database</title>
  <desc>A database drawn as three stacked discs in a terminal window.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <rect x="76" y="92" width="360" height="328" rx="22" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <rect x="76" y="92" width="360" height="328" rx="22" fill="{{ icon_body }}" stroke="{{ icon_edge }}" stroke-width="3"/>
    <path d="M156 300v44a100 34 0 0 0 200 0v-44a100 34 0 0 0-200 0z" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <path d="M156 300v44a100 34 0 0 0 200 0v-44a100 34 0 0 0-200 0z" fill="url(#main)"/>
    <path d="M156 230v44a100 34 0 0 0 200 0v-44a100 34 0 0 0-200 0z" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <path d="M156 230v44a100 34 0 0 0 200 0v-44a100 34 0 0 0-200 0z" fill="url(#main)"/>
    <path d="M156 160v44a100 34 0 0 0 200 0v-44a100 34 0 0 0-200 0z" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <path d="M156 160v44a100 34 0 0 0 200 0v-44a100 34 0 0 0-200 0z" fill="{{ icon_mark }}"/>
    <ellipse cx="256" cy="160" rx="100" ry="34" fill="{{ icon_paper }}"/>
  </g>
</svg>
