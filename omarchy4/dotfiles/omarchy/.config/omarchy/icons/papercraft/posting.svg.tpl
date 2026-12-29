<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Posting</title>
  <desc>An HTTP client in a terminal window: an address bar with the method in the highlight, and arrows for the request and the response.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <rect x="76" y="92" width="360" height="328" rx="22" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <rect x="76" y="92" width="360" height="328" rx="22" fill="{{ icon_body }}" stroke="{{ icon_edge }}" stroke-width="3"/>
    <!-- The method and the address. -->
    <rect x="108" y="126" width="96" height="52" rx="12" fill="{{ icon_mark }}"/>
    <rect x="218" y="126" width="186" height="52" rx="12" fill="{{ icon_paper }}"/>
    <!-- The request going out, and the response coming back. -->
    <path d="M116 230H316V204L396 248L316 292V266H116z" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <path d="M116 230H316V204L396 248L316 292V266H116z" fill="url(#main)"/>
    <path d="M396 326H196V300L116 344L196 388V362H396z" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <path d="M396 326H196V300L116 344L196 388V362H396z" fill="{{ icon_mark }}"/>
  </g>
</svg>
