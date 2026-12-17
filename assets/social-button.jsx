  <svg width="112" height="52" style={{ position: 'absolute', left: 0, top: 0 }}>
    <defs>
      <linearGradient id="silk" x1="0%" y1="0%" x2="100%" y2="24%">
        <stop offset="0%" stopColor="#121f39" />
        <stop offset="28%" stopColor="#175456" />
        <stop offset="50%" stopColor="#182f56" />
        <stop offset="76%" stopColor="#422c6d" />
        <stop offset="100%" stopColor="#171e39" />
      </linearGradient>
      <linearGradient id="edge">
        <stop offset="0%" stopColor="#73e4ca" />
        <stop offset="52%" stopColor="#72a4f8" />
        <stop offset="100%" stopColor="#b09aff" />
      </linearGradient>
      <path id="pill" d="M26 3H99Q109 3 109 13V26A23 23 0 0 1 86 49H26A23 23 0 0 1 26 3Z" />
      <clipPath id="inside"><use href="#pill" /></clipPath>
    </defs>
    <g clipPath="url(#inside)">
      <rect id="wash" x="-56" width="224" height="52" fill="url(#silk)" />
    </g>
    <use href="#pill" fill="none" stroke="url(#edge)" strokeOpacity="0.62" />
  </svg>
