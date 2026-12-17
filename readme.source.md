```aura width=900 height=238 link="https://santhoshh.xyz/" alt="Santhosh Reddy (@santjsx) — Frontend developer based in India. Open to work."
<div style={{ display: 'flex', flexDirection: 'column', justifyContent: 'center', width: '100%', height: '100%', paddingLeft: 44, background: '#090c13', borderRadius: 16, fontFamily: 'Inter' }}>
  <svg width="900" height="238" style={{ position: 'absolute', top: 0, left: 0 }}>
    <defs>
      <linearGradient id="ink" x1="0%" y1="0%" x2="80%" y2="100%">
        <stop offset="0%" stopColor="#b8ffdf" />
        <stop offset="48%" stopColor="#8dccff" />
        <stop offset="100%" stopColor="#ad89ff" />
      </linearGradient>
    </defs>
    <defs>
      {['#36e2c0', '#447bff', '#915af8'].map((color, i) => (
        <radialGradient id={`light${i}`}>
          <stop offset="0%" stopColor={color} />
          <stop offset="100%" stopColor={color} stopOpacity="0" />
        </radialGradient>
      ))}
      <clipPath id="panel"><rect width="900" height="238" rx="16" /></clipPath>
    </defs>
    <g clipPath="url(#panel)">
      {[[510, 260, 380, 175, 0.68], [735, 156, 407, 250, 0.72], [835, 12, 350, 245, 0.76]].map(([cx, cy, rx, ry, opacity], i) => (
        <ellipse id={`glow${i}`} cx={cx} cy={cy} rx={rx} ry={ry} opacity={opacity} fill={`url(#light${i})`} />
      ))}
    </g>
    <defs>
      <path id="squircle" d="M742 30 C815 30 831 46 831 119 S815 208 742 208 S653 192 653 119 S669 30 742 30Z" />
      <clipPath id="crop"><use href="#squircle" /></clipPath>
    </defs>
    <image href="{{portrait}}" x="653" y="30" width="178" height="178" preserveAspectRatio="xMidYMid slice" clipPath="url(#crop)" />
    <use href="#squircle" fill="none" stroke="url(#ink)" strokeWidth="2" />
    <use id="glint" href="#squircle" fill="none" stroke="#edfff9" strokeWidth="2" strokeDasharray="49 591" />
  </svg>
  <div style={{ display: 'flex', alignItems: 'center', marginLeft: 3, fontSize: 16, letterSpacing: 2, fontWeight: 700, color: '#b2b8d2' }}>
    <div style={{ width: 9, height: 9, borderRadius: 5, background: '#83edc6', marginRight: 12 }} />
    <span style={{ color: '#a3ebcd' }}>OPEN TO WORK</span>
  </div>
  <div style={{ fontSize: 64, fontWeight: 700, letterSpacing: -3.2, color: '#f5f6fa', marginTop: 13 }}>Santhosh Reddy</div>
  <div style={{ fontSize: 25, color: '#f1f4ff', marginTop: 8, marginLeft: 3 }}>Frontend developer based in India</div>
</div>
```

```aura width=900 height=344 alt="I build web interfaces and experiment with motion and Android apps. Languages — TypeScript, JavaScript, HTML, CSS. Frameworks — React, Next.js, Astro. Tools — Vite, Git, GitHub, VS Code. GitHub activity — {{repos}} public repositories, {{languages}} primary languages, {{commits}} public commits indexed by GitHub."
<div style={{ display: 'flex', flexDirection: 'column', width: '100%', height: '100%', background: '#090c13', borderRadius: 16, fontFamily: 'Inter', padding: '24px 46px' }}>
  <svg width="900" height="344" style={{ position: 'absolute', top: 0, left: 0 }}>
    <defs>
      {['#36e2c0', '#447bff', '#915af8'].map((color, i) => (
        <radialGradient id={`light${i}`}>
          <stop offset="0%" stopColor={color} />
          <stop offset="100%" stopColor={color} stopOpacity="0" />
        </radialGradient>
      ))}
      <clipPath id="panel"><rect width="900" height="344" rx="16" /></clipPath>
    </defs>
    <g clipPath="url(#panel)">
      {[[-24, 54, 410, 220, 0.34], [683, -88, 490, 275, 0.48], [875, 296, 435, 240, 0.43]].map(([cx, cy, rx, ry, opacity], i) => (
        <ellipse id={`glow${i}`} cx={cx} cy={cy} rx={rx} ry={ry} opacity={opacity} fill={`url(#light${i})`} />
      ))}
    </g>
    <path d="M46 85H854 M46 259H854" stroke="#d3e2ff" strokeOpacity="0.14" />
  </svg>
  {[
    ['Focus', 'Web interfaces', 'Motion', 'Android apps'],
    ['Languages', 'TypeScript', 'JavaScript', 'HTML', 'CSS'],
    ['Frameworks', 'React', 'Next.js', 'Astro'],
    ['Tools', 'Vite', 'Git', 'GitHub', 'VS Code'],
    ['GitHub', '{{repos}} public repos', '{{languages}} languages', '{{commits}} commits']
  ].map(([label, ...items], row) => (
    <div style={{ display: 'flex', alignItems: 'center', height: 52, marginBottom: row === 0 || row === 3 ? 18 : 0 }}>
      <span style={{ width: 196, fontWeight: 700, fontSize: 23, letterSpacing: -0.6, color: ['#a3ebcd', '#ced5e4', '#ced5e4', '#ced5e4', '#bcaaff'][row] }}>{label}</span>
      {items.map((item, i) => (
        <div style={{ display: 'flex', alignItems: 'center', fontSize: 22, letterSpacing: -0.5, color: '#f3f5fa' }}>
          {i > 0 && (row === 0 || row === 4 ? <span style={{ width: 4, height: 4, margin: '0 16px', borderRadius: 2, background: '#a2afc8' }} /> : <span style={{ width: 24 }} />)}
          {row > 0 && row < 4 && <img width={23} height={23} style={{ marginRight: 8 }} src={[
            [],
            ['{{icon:typescript}}', '{{icon:javascript}}', '{{icon:html5}}', '{{icon:css}}'],
            ['{{icon:react}}', '{{icon:nextdotjs}}', '{{icon:astro}}'],
            ['{{icon:vite}}', '{{icon:git}}', '{{icon:github}}', '{{icon:visual-studio-code}}']
          ][row][i]} />}
          {item}
        </div>
      ))}
    </div>
  ))}
</div>
```

```aura width=112 height=52 link="https://santhoshh.xyz/" alt="Portfolio"
<div style={{ display: 'flex', alignItems: 'center', justifyContent: 'center', width: '100%', height: '100%', fontFamily: 'Inter', color: '#f4f6ff', fontSize: 14, fontWeight: 700 }}>
  {{button}}
  <img width={18} height={18} src="{{icon:portfolio}}" />
  <span style={{ marginLeft: 5 }}>Portfolio</span>
</div>
```

```aura width=112 height=52 link="mailto:heysanthoshreddy@gmail.com" alt="Email"
<div style={{ display: 'flex', alignItems: 'center', justifyContent: 'center', width: '100%', height: '100%', fontFamily: 'Inter', color: '#f4f6ff', fontSize: 14, fontWeight: 700 }}>
  {{button}}
  <img width={18} height={18} src="{{icon:gmail}}" />
  <span style={{ marginLeft: 5 }}>Email</span>
</div>
```

```aura width=112 height=52 link="https://uiverse.io/profile/santhosh_2608" alt="Uiverse"
<div style={{ display: 'flex', alignItems: 'center', justifyContent: 'center', width: '100%', height: '100%', fontFamily: 'Inter', color: '#f4f6ff', fontSize: 14, fontWeight: 700 }}>
  {{button}}
  <svg width="18" height="18"><path transform="scale(0.75)" d="M12 1L22 6.5V17.5L12 23L2 17.5V6.5Z M2 6.5L12 12L22 6.5M12 12V23" stroke="#94d9ff" strokeWidth="2" fill="none" /></svg>
  <span style={{ marginLeft: 5 }}>Uiverse</span>
</div>
```

```aura width=112 height=52 link="https://x.com/Santhoshh_void" alt="X"
<div style={{ display: 'flex', alignItems: 'center', justifyContent: 'center', width: '100%', height: '100%', fontFamily: 'Inter', color: '#f4f6ff', fontSize: 14, fontWeight: 700 }}>
  {{button}}
  <img width={18} height={18} src="{{icon:x}}" />

</div>
```

```aura width=112 height=52 link="https://www.instagram.com/santhoshreddy.ig/" alt="Instagram"
<div style={{ display: 'flex', alignItems: 'center', justifyContent: 'center', width: '100%', height: '100%', fontFamily: 'Inter', color: '#f4f6ff', fontSize: 14, fontWeight: 700 }}>
  {{button}}
  <img width={18} height={18} src="{{icon:instagram}}" />
  <span style={{ marginLeft: 5 }}>Instagram</span>
</div>
```

```aura width=112 height=52 link="https://www.last.fm/user/santhoshh25" alt="Last.fm"
<div style={{ display: 'flex', alignItems: 'center', justifyContent: 'center', width: '100%', height: '100%', fontFamily: 'Inter', color: '#f4f6ff', fontSize: 14, fontWeight: 700 }}>
  {{button}}
  <img width={18} height={18} src="{{icon:lastdotfm}}" />
  <span style={{ marginLeft: 5 }}>Last.fm</span>
</div>
```
