param([string]$Repo)
$ErrorActionPreference = 'Stop'
$out = Join-Path $Repo 'assets'
$img = Join-Path $out 'img'
$enc = New-Object System.Text.UTF8Encoding $false

# palette
$BG = '#0a1020'; $GRID = '#131c33'; $GOLD = '#f5c451'; $SKY = '#5eb3e4'; $CORAL = '#e8553d'
$TXT = '#e8ecf4'; $MUTED = '#8a97b3'; $CARD = '#0f1830'; $LINE = '#24314f'
$SANS = "Segoe UI, Helvetica Neue, Arial, sans-serif"
$MONO = "Consolas, Menlo, Courier New, monospace"
$D = '&#183;'

function Save($name, $body) { [IO.File]::WriteAllText((Join-Path $out $name), $body, $enc); "  $name" }
function B64($file) { $mt = if ($file -like '*.jpg') { 'image/jpeg' } else { 'image/png' }; "data:$mt;base64," + [Convert]::ToBase64String([IO.File]::ReadAllBytes((Join-Path $img $file))) }

function Open-Svg($w, $h, $title) {
@"
<svg xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" width="$w" height="$h" viewBox="0 0 $w $h" role="img" aria-label="$title">
<title>$title</title>
<defs>
<pattern id="g" width="50" height="50" patternUnits="userSpaceOnUse"><path d="M50 0H0V50" fill="none" stroke="$GRID" stroke-width="1"/></pattern>
<marker id="ar" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto"><path d="M0 0L10 5L0 10z" fill="$GOLD"/></marker>
</defs>
<rect width="$w" height="$h" fill="$BG"/><rect width="$w" height="$h" fill="url(#g)"/>
"@
}
function Rails($w, $h, [bool]$left, [bool]$right) {
  $s = ''
  if ($left)  { $s += "<line x1='30' y1='0' x2='30' y2='$h' stroke='$GOLD' stroke-width='2' opacity='.75'/><line x1='38' y1='0' x2='38' y2='$h' stroke='$LINE' stroke-width='1'/>" }
  if ($right) { $a = $w - 30; $b = $w - 38; $s += "<line x1='$a' y1='0' x2='$a' y2='$h' stroke='$GOLD' stroke-width='2' opacity='.75'/><line x1='$b' y1='0' x2='$b' y2='$h' stroke='$LINE' stroke-width='1'/>" }
  $s
}
$rnd = New-Object System.Random 42
function Stars($w, $h, $n, $x0 = 45, $x1 = -1) {
  if ($x1 -lt 0) { $x1 = $w - 45 }
  $s = ''
  for ($i = 0; $i -lt $n; $i++) {
    $x = $rnd.Next($x0, $x1); $y = $rnd.Next(5, $h - 5)
    $r = @(0.6, 0.8, 1, 1.2, 1.6)[$rnd.Next(0, 5)]; $o = @(0.35, 0.5, 0.7, 0.9)[$rnd.Next(0, 4)]
    $s += "<circle cx='$x' cy='$y' r='$r' fill='#ffffff' opacity='$o'/>"
  }
  $s
}

"Generating SVGs in $out"

# ---------- header ----------
$h = 400
$pil = B64 'elephant-trunk.jpg'
Save 'header.svg' ((Open-Svg 1000 $h 'Federico Casadei, frontend engineer') + (Stars 1000 $h 90 45 560) + @"
<defs>
<linearGradient id="fx" x1="0" y1="0" x2="1" y2="0"><stop offset="0" stop-color="#fff" stop-opacity="0"/><stop offset=".45" stop-color="#fff" stop-opacity="1"/></linearGradient>
<linearGradient id="fy" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#000" stop-opacity="0"/><stop offset=".12" stop-color="#000" stop-opacity="0"/><stop offset=".88" stop-color="#000" stop-opacity="0"/><stop offset="1" stop-color="#000" stop-opacity="1"/></linearGradient>
<mask id="pm"><rect x="520" y="0" width="442" height="$h" fill="url(#fx)"/></mask>
<clipPath id="pc"><rect x="38" y="0" width="924" height="$h"/></clipPath>
</defs>
<g clip-path="url(#pc)">
<image x="520" y="-21" width="442" height="442" preserveAspectRatio="xMidYMid slice" mask="url(#pm)" href="$pil"/>
<rect x="520" y="0" width="442" height="$h" fill="$BG" opacity=".9" mask="url(#pmy)"/>
</g>
<defs><mask id="pmy"><rect x="520" y="0" width="442" height="$h" fill="url(#fyw)"/></mask>
<linearGradient id="fyw" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#fff" stop-opacity=".9"/><stop offset=".14" stop-color="#fff" stop-opacity="0"/><stop offset=".86" stop-color="#fff" stop-opacity="0"/><stop offset="1" stop-color="#fff" stop-opacity=".9"/></linearGradient></defs>
$(Rails 1000 $h $true $true)
<text x="948" y="388" font-family="$MONO" font-size="10.5" fill="#ffffff" opacity=".75" text-anchor="end">Elephant&#8217;s Trunk (IC 1396) $D photo: Gentile Claudio, CC0, via Wikimedia Commons</text><text x="70" y="120" font-family="$MONO" font-size="14" fill="$GOLD" letter-spacing="3">@FCPORT</text>
<text x="68" y="190" font-family="$SANS" font-size="58" font-weight="800" fill="$TXT" letter-spacing="2">FEDERICO CASADEI</text>
<text x="70" y="235" font-family="$SANS" font-size="20" fill="$TXT">Frontend engineer (aka colours engineer).</text>
<text x="70" y="262" font-family="$SANS" font-size="20" fill="$TXT">Mostly Angular. Lately also Flutter apps on Supabase.</text>
<line x1="70" y1="295" x2="110" y2="295" stroke="$GOLD" stroke-width="2"/>
<text x="70" y="325" font-family="$MONO" font-size="14" fill="$MUTED" letter-spacing="1">ANGULAR $D TYPESCRIPT $D FLUTTER $D SUPABASE</text>
<text x="70" y="350" font-family="$MONO" font-size="14" fill="$MUTED" letter-spacing="1">also: astrophotography, &#26085;&#26412;&#35486;, D&amp;D master</text>
</svg>
"@)

# ---------- buttons ----------
function Button($name, $label, $w, $left, $right) {
  $h = 100; $pw = if ($w -ge 500) { 220 } else { 150 }; $px = ($w - $pw) / 2; $cx = $w / 2
  Save $name ((Open-Svg $w $h $label) + (Rails $w $h $left $right) + @"
<rect x="$px" y="28" width="$pw" height="44" rx="22" fill="$CARD" stroke="$GOLD" stroke-width="1.5"/>
<text x="$cx" y="55" font-family="$MONO" font-size="14" font-weight="700" fill="$GOLD" text-anchor="middle" letter-spacing="2">$label</text>
</svg>
"@)
}
Button 'btn-site.svg'   'WEBSITE' 250 $true  $false
Button 'btn-mail.svg'   'EMAIL'   250 $false $false
Button 'btn-medium.svg' 'MEDIUM'  250 $false $false
Button 'btn-repos.svg'  'ALL REPOS' 250 $false $true
Button 'btn-omni-site.svg' 'OMNISM.IT &#8599;' 1000 $true $true
Button 'btn-tz-live.svg' 'TRY IT LIVE &#8599;' 500 $true $false
Button 'btn-tz-repo.svg' 'SOURCE CODE &#8599;' 500 $false $true

# ---------- stats ----------
$h = 150
$tiles = @(
  @('1,000+', 'downloads', 'Omni'),
  @('400+', 'monthly users', 'Omni'),
  @('19', 'lessons', 'Tsundoku Zero'),
  @('372', 'exercises', 'Tsundoku Zero'))
$t = ''
for ($i = 0; $i -lt 4; $i++) {
  $x = 70 + $i * 220; $cx = $x + 100
  $t += "<rect x='$x' y='20' width='200' height='110' rx='6' fill='$CARD' stroke='$LINE'/>"
  $t += "<text x='$cx' y='66' font-family='$SANS' font-size='34' font-weight='800' fill='$GOLD' text-anchor='middle'>$($tiles[$i][0])</text>"
  $t += "<text x='$cx' y='92' font-family='$SANS' font-size='14' fill='$TXT' text-anchor='middle'>$($tiles[$i][1])</text>"
  $t += "<text x='$cx' y='114' font-family='$MONO' font-size='12' fill='$MUTED' text-anchor='middle'>$($tiles[$i][2])</text>"
}
Save 'stats.svg' ((Open-Svg 1000 $h 'Omni: 1,000+ downloads, 400+ monthly users. Tsundoku Zero: 19 lessons, 372 exercises') + (Rails 1000 $h $true $true) + $t + '</svg>')

# ---------- section titles ----------
function Section($name, $tag, $title, $sub, $alt) {
  $h = 150
  Save $name ((Open-Svg 1000 $h $alt) + (Stars 1000 $h 18 600) + (Rails 1000 $h $true $true) + @"
<line x1="70" y1="50" x2="110" y2="50" stroke="$GOLD" stroke-width="2"/>
<text x="122" y="55" font-family="$MONO" font-size="14" fill="$GOLD" letter-spacing="3">$tag</text>
<text x="68" y="100" font-family="$SANS" font-size="36" font-weight="800" fill="$TXT" letter-spacing="1">$title</text>
<text x="70" y="130" font-family="$SANS" font-size="17" fill="$MUTED">$sub</text>
</svg>
"@)
}
Section 'sec-omni.svg' '01' 'OMNI' 'An app for people who live in San Marino. Free, on iOS and Android.' 'Omni, an app for people who live in San Marino'
Section 'sec-tz.svg' '02' "TSUNDOKU ZERO  &#31309;&#12435;&#35501;&#12476;&#12525;" 'A web app to practise Japanese grammar, following the Cure Dolly lessons.' 'Tsundoku Zero, a web app to practise Japanese grammar'
Section 'sec-other.svg' '03' 'OTHER PROJECTS' 'Smaller stuff, some finished, some not.' 'Other projects'

# ---------- showcase images ----------
function Showcase($name, $file, $iw, $ih, $alt) {
  $h = $ih + 50; $x = (1000 - $iw) / 2
  Save $name ((Open-Svg 1000 $h $alt) + (Rails 1000 $h $true $true) + @"
<clipPath id="c"><rect x="$x" y="25" width="$iw" height="$ih" rx="10"/></clipPath>
<image x="$x" y="25" width="$iw" height="$ih" clip-path="url(#c)" preserveAspectRatio="xMidYMid slice" href="$(B64 $file)"/>
<rect x="$x" y="25" width="$iw" height="$ih" rx="10" fill="none" stroke="$GOLD" stroke-opacity=".5" stroke-width="1.5"/>
</svg>
"@)
}
Showcase 'omni-showcase.svg' 'omni-og.png' 857 450 "Omni: L'app gratuita per vivere San Marino"
Showcase 'tz-showcase.svg' 'tsundoku-dashboard.png' 860 605 'Tsundoku Zero dashboard: the pile of exercises to review, the streak, the current lesson'

# ---------- tsundoku SRS ----------
$h = 300
$days = @(0, 1, 3, 7, 16, 35); $lbl = @('now', '1 day', '3 days', '7 days', '16 days', '35 days')
$s = "<line x1='90' y1='150' x2='740' y2='150' stroke='$LINE' stroke-width='2'/>"
for ($i = 0; $i -lt 6; $i++) {
  $x = [math]::Round(90 + 650 * [math]::Sqrt($days[$i] / 35))
  $r = 5 + $i * 1.6; $col = if ($i -eq 5) { $GOLD } else { $CORAL }
  $s += "<circle cx='$x' cy='150' r='$($r+7)' fill='$col' opacity='.15'/><circle cx='$x' cy='150' r='$r' fill='$col'/>"
  $s += "<text x='$x' y='118' font-family='$MONO' font-size='12' fill='$TXT' text-anchor='middle'>L$i</text>"
  $s += "<text x='$x' y='192' font-family='$MONO' font-size='12' fill='$MUTED' text-anchor='middle'>$($lbl[$i])</text>"
}
$tan = B64 'tanuki-reading.png'
Save 'tz-srs.svg' ((Open-Svg 1000 $h 'Tsundoku Zero review schedule: an exercise comes back after 0, 1, 3, 7, 16 or 35 days depending on its level') + (Rails 1000 $h $true $true) + @"
<text x="70" y="55" font-family="$MONO" font-size="13" fill="$GOLD" letter-spacing="3">WHEN AN EXERCISE COMES BACK</text>
$s
<text x="70" y="235" font-family="$SANS" font-size="15" fill="$TXT">Get it right and it moves up a level. Get it wrong and it goes back to level 0.</text>
<text x="70" y="262" font-family="$MONO" font-size="12.5" fill="$MUTED">ENGLISH / ITALIAN $D FURIGANA $D NO ACCOUNT NEEDED TO TRY IT</text>
<image x="790" y="45" width="150" height="145" href="$tan"/>
</svg>
"@)

# ---------- other project cards ----------
function Card($name, $side, $tag, $title, $l1, $l2, $foot, $alt) {
  $w = 500; $h = 200
  $x = if ($side -eq 'L') { 70 } else { 30 }; $tx = $x + 22
  Save $name ((Open-Svg $w $h $alt) + (Rails $w $h ($side -eq 'L') ($side -eq 'R')) + @"
<rect x="$x" y="15" width="400" height="170" rx="6" fill="$CARD" stroke="$LINE"/>
<rect x="$x" y="15" width="3" height="170" fill="$GOLD"/>
<text x="$tx" y="45" font-family="$MONO" font-size="11.5" fill="$GOLD" letter-spacing="2">$tag</text>
<text x="$tx" y="76" font-family="$SANS" font-size="21" font-weight="700" fill="$TXT">$title</text>
<text x="$tx" y="104" font-family="$SANS" font-size="14" fill="$MUTED">$l1</text>
<text x="$tx" y="124" font-family="$SANS" font-size="14" fill="$MUTED">$l2</text>
<line x1="$tx" y1="145" x2="$($x+378)" y2="145" stroke="$LINE"/>
<text x="$tx" y="168" font-family="$MONO" font-size="11.5" fill="$SKY" letter-spacing="1">$foot</text>
</svg>
"@)
}
Card 'card-astrochills.svg' 'L' 'GAME' 'astrochills-gd-3d' '3D game in Godot.' 'Still in progress.' 'GDSCRIPT' 'astrochills-gd-3d: 3D game in Godot, still in progress'
Card 'card-mioassistente.svg' 'R' 'ANDROID APP' 'MioAssistente' 'Say &#8220;Ehi Hermes&#8221; and it asks the Hermes' 'agent on my PC, then reads the reply.' 'KOTLIN' 'MioAssistente: Android app that asks the Hermes agent on my PC and reads the reply'
Card 'card-sofle.svg' 'L' 'GUIDE' 'sofle-dongle-guide' 'Firmware and pairing steps for the ZitaoTech' 'Sofle with the TFT dongle.' 'ZMK' 'sofle-dongle-guide: firmware and pairing steps for the ZitaoTech Sofle with the TFT dongle'
Card 'card-gesture.svg' 'R' 'WEBSITE' 'gesture-control' 'A page you navigate with hand gestures,' 'using the webcam.' 'HTML, JS' 'gesture-control: a page you navigate with hand gestures using the webcam'
Card 'card-dnd.svg' 'L' 'TOOL' 'dnd-master-qa' 'Something I made to help me' 'run my D&amp;D sessions.' 'TYPESCRIPT' 'dnd-master-qa: a tool to help run D&amp;D sessions'
Card 'card-stack.svg' 'R' 'STACK' 'What I use' 'Angular, TypeScript, HTML/CSS' 'Flutter, Dart, Supabase, Node, NestJS' 'ALSO USED: REACT, VUE, KOTLIN, GODOT' 'Stack: Angular, TypeScript, HTML/CSS, Flutter, Dart, Supabase, Node, NestJS'

# ---------- footer ----------
$h = 200
Save 'footer.svg' ((Open-Svg 1000 $h 'Contact: contact@federicocasadei.dev') + (Stars 1000 $h 60) + (Rails 1000 $h $true $true) + @"
<line x1="70" y1="35" x2="930" y2="35" stroke="$GOLD" stroke-width="1" stroke-dasharray="6 6" opacity=".6"/>
<text x="500" y="100" font-family="$SANS" font-size="18" fill="$TXT" text-anchor="middle">Write me at</text>
<text x="500" y="135" font-family="$MONO" font-size="18" fill="$GOLD" text-anchor="middle" letter-spacing="1">contact@federicocasadei.dev</text>
</svg>
"@)
"done"
