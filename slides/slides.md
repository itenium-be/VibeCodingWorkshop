---
theme: ./theme
title: Vibe coding
lang: nl
routerMode: hash
siteUrl: https://dev.itenium.be/VibeCodingWorkshop/
layout: cover
---

<span class="kicker">Bibliotheek Haaltert · 1 december</span>

# Vibe coding

Jij beschrijft, de AI bouwt.

<Stamp v-click>zelf gemaakt</Stamp>

<div style="position: absolute; bottom: 1.5rem; left: 3.5rem; padding: .5rem 1.25rem; font-size: 1.8rem; background: var(--z-paper); border: 4px solid var(--z-ink); border-radius: 1rem; box-shadow: var(--z-shadow)">
📶 <strong>Haaltert publiek</strong> · <strong style="font-family: monospace">Haaltertwenstueenfijn2023!</strong>
</div>

---
class: big-cards
---

# Wat is vibe coding?

<div class="grid-3" style="margin-top: 2rem">
  <Card v-click icon="💬" title="Jij vertelt">wat je wil, in gewone taal. Gewoon in het Nederlands.</Card>
  <Card v-click icon="🤖" title="De AI bouwt">een echte app, in een paar minuten.</Card>
  <Card v-click icon="👀" title="Jij kijkt">en zegt wat beter kan. En nog eens. En nog eens.</Card>
</div>

<div v-click class="ribbon">✨ Programmeren hoef je niet te kunnen.<small>Typen kan je al.</small></div>

---
disabled: true
---

# Zelf gemaakt

<div class="grid-2">
  <Card v-click icon="🃏" title="Wiezen-scorebord" :prompts="120" :words="2420" time="9 uur" href="https://laoujin.github.io/WiezeScoren/">De punten voor wiezen bijhouden</Card>
  <Card v-click icon="🎁" title="Secret Santa" :prompts="2" :words="225" time="30 min" href="https://secret-santa.sangu.be/">Lootjes trekken, met een geheime link per persoon</Card>
  <Card v-click icon="💌" title="Uitnodigingen" :prompts="50" :words="876" time="4 uur" href="https://breibeest.github.io/guido-70/31-7/">Een website voor va zijn verjaardag, met QR-code</Card>
  <Card v-click icon="📄" title="PDF Workbench" :prompts="10" :words="455" time="1 uur" href="https://dev.itenium.be/PdfMerge/">PDF's samenvoegen, splitsen, pagina's herschikken</Card>
</div>

---

# Inspiratie

<div class="grid-3" style="row-gap: 2.2rem">
  <Card v-click icon="🥾" title="Wandelroutes Quiz" stamp="Lede">Een wandeling met quizvragen over de plekken onderweg</Card>
  <Card v-click icon="🧠" title="Familiequiz">Wie kent oma het best?</Card>
  <Card v-click icon="🍸" title="Cocktails" href="https://sangu.be/Sanguine-Spirits/">Je favoriete cocktailrecepten</Card>
  <Card v-click icon="🏎️" title="Chaos Race" stamp="Lede">3D race game, met verschillende voertuigen, tracks, powerups</Card>
  <Card v-click icon="📚" title="Leesclub">Wat lezen we, wanneer komen we samen, wie brengt koffie?</Card>
  <Card v-click icon="🧳" title="Reisdagboek">Foto's en verhaaltjes van je reis, per dag</Card>
</div>

---

# Ideeën vinden

<div class="grid-2" style="margin-top: 1.5rem">
  <Card v-click icon="😤" title="Ergernissenlijst">Wat doe je nu op papier, in Excel, of vergeet je steeds?</Card>
  <Card v-click icon="🫶" title="Voor één persoon">Voor je (klein)kind, je club, je tuin of gewoon jezelf.</Card>
  <Card v-click icon="🤖" title="Vraag het de AI">"Ik hou van tuinieren en kaarten. Geef me 10 ideeën voor een app."</Card>
  <Card v-click icon="🔁" title="Maak het simpeler">Een app die je al gebruikt, maar dan zoals jij het wil.</Card>
</div>


---
class: rules
---

# Bezin voor je begint

<div class="grid-3">
  <div class="col">
    <Card v-click icon="🔐" title="Geheimen">Wachtwoorden, pincodes, bankgegevens</Card>
    <div v-click class="rule"><Squiggle /><div class="note stop">Deel nooit geheimen met de AI</div></div>
  </div>
  <div class="col">
    <Card v-click icon="💳" title="Betalingen">Geld ontvangen of betalen via je app</Card>
    <div v-click class="rule"><Squiggle flip /><div class="note stop">Dit gaan we niet doen</div></div>
  </div>
  <div class="col">
    <Card v-click icon="🔌" title="Integraties">E-mail, agenda, sms, Google Sheets</Card>
    <div v-click class="rule"><Squiggle /><div class="note ask">Geavanceerd: check met de lesgever</div></div>
  </div>
</div>

---
class: rules
---

# We gebruiken Lovable

<div class="grid-3" style="margin-top: 2rem; align-items: start">
  <div class="col">
    <Card v-click icon="🙈" title="Persoonlijk">Foto's, adressen, telefoonnummers</Card>
    <div v-click class="rule"><Squiggle /><div class="note ask">De AI maakt een loginscherm</div></div>
  </div>
  <div class="col">
    <Card v-click icon="🗣️" title="Gewoon in het Nederlands">Lovable is Engelstalig</Card>
    <div v-click class="rule"><Squiggle flip /><div class="note ask">De AI begrijpt perfect Nederlands</div></div>
  </div>
  <div class="col">
    <Card v-click icon="🎟️" title="Free vs Pro">Vandaag werk je met ons Pro-plan</Card>
    <div v-click class="rule"><Squiggle /><div class="note ask">Later gratis verder, na een Remix</div></div>
  </div>
</div>

---

# Je eerste bericht

<div class="lovable-send">
  <div class="lovable-box">
    <TypeText placeholder="Ask Lovable to build" :script="{ 1: 'Stippel een wandelroute uit in Lede waarbij er op bepaalde punten een relevante multiple choice vraag gesteld wordt over die plaats' }" />
    <div class="lovable-bar">
      <span class="lovable-plus">+</span>
      <span class="lovable-target lovable-mode">Build<svg viewBox="0 0 24 24"><path d="m6 9 6 6 6-6" /></svg><span v-click="2" class="lovable-mark"><span class="callout callout-below"><span class="callout-n">2</span>Kies</span></span></span>
      <span>🎤</span>
      <span class="lovable-target lovable-send-btn">↑<span v-click="6" class="lovable-mark"><span class="callout callout-right"><span class="callout-n">3</span>Verstuur</span></span></span>
    </div>
  </div>
  <span v-click="1" class="callout" style="left: 0; top: -1.2rem"><span class="callout-n">1</span>Typ je idee</span>
</div>

<div class="grid-3">
  <Card v-click="3" icon="💬" title="Chat" tag="gratis">Praat over je idee. Je app verandert niet.</Card>
  <Card v-click="4" icon="🔨" title="Build">Lovable bouwt of verandert meteen je app.</Card>
  <Card v-click="5" icon="📋" title="Plan">Eerst een plan voor grote dingen. Jij keurt het goed.</Card>
</div>

---
disabled: true
---

# Slim beginnen

<div class="grid-2" style="margin-top: 1.5rem; gap: 1.4rem">
  <Card v-click icon="💬" :step="1" title="Brainstormen">Bespreek je idee met ChatGPT: "Stel me vragen tot mijn idee duidelijk is."</Card>
  <Card v-click icon="✍️" :step="2" title="Laat je bericht schrijven">"Schrijf nu één bericht dat ik in Lovable kan plakken."</Card>
  <Card v-click icon="🎨" :step="3" title="Vraag ontwerpen" hint="combineer de beste delen">In Lovable: "Maak 3 verschillende ontwerpen, dan kies ik er één."</Card>
  <Card v-click icon="🖼️" title="Tekeningen nodig?" hint="veel tekeningen nodig? Vraag de lesgever">Vraag het Lovable: "Zet een tekening van een vrolijke cactus bovenaan."</Card>
</div>

---
clicks: 4
---

# Traktors Website

<div class="ink-stamp">Zoals gezien in<b>Lede</b></div>

<div class="traktors">
  <div class="tractor-tile">
    <div class="tractor-photo">🚜<span class="tractor-over" :class="{ shown: $clicks >= 2, moved: $clicks >= 4 }">Nieuw binnen!<span class="tractor-hand">👈</span></span></div>
    <b>John Deere 6120M</b>
    <small>2015 · 120 pk · 4.200 uur</small>
  </div>
  <div class="lovable-box">
    <TypeText placeholder="Ask Lovable to build" :script="{ 1: 'Ik wil tekst kunnen ingeven die op de foto geplaatst wordt', 3: 'Ik wil zelf kunnen kiezen waar die geplaatst wordt' }" />
    <div class="lovable-bar"><span class="lovable-plus">+</span><span>Build</span><span>🎤</span><span class="lovable-send-btn" :class="{ pressed: $clicks === 2 || $clicks >= 4 }">↑<template v-if="$clicks === 2 || $clicks === 4"><span :key="$clicks" class="click-ripple" /><svg :key="$clicks" class="click-cursor" viewBox="0 0 24 24"><path d="M4 2 L4 19 L8.5 15 L11.5 22 L14.5 20.7 L11.5 14 L17.5 14 Z" /></svg></template></span></div>
  </div>
  <Magic :at="2" style="--magic-delay: .7s" />
  <Magic :at="4" style="--magic-delay: .7s" />
</div>

---
disabled: true
class: big-cards
---

# Vastgelopen?

<div class="grid-3" style="margin-top: 2rem">
  <Card v-click icon="📸" title="Plak een screenshot">Windows + Shift + S, daarna Ctrl + V in de chat</Card>
  <Card v-click icon="🗣️" title="Zeg wat je ziet">"Als ik op Opslaan klik, gebeurt er niets"</Card>
  <Card v-click icon="⏪" title="Ga terug">Klik bij een eerder bericht op Restore</Card>
</div>

<div v-click class="ribbon">🙋 En anders: steek je hand op!</div>

---

# Aan de slag!

<svg class="road" viewBox="0 0 980 416">
  <g v-click="2" class="road-seg">
    <mask id="road-1"><path class="road-draw" pathLength="1" d="M140 250 C 260 60, 380 60, 490 200" /></mask>
    <path class="road-dots" mask="url(#road-1)" d="M140 250 C 260 60, 380 60, 490 200" />
  </g>
  <g v-click="3" class="road-seg">
    <mask id="road-2"><path class="road-draw" pathLength="1" d="M490 200 C 600 340, 720 360, 840 160" /></mask>
    <path class="road-dots" mask="url(#road-2)" d="M490 200 C 600 340, 720 360, 840 160" />
  </g>
</svg>

<div v-click="1" class="station station-hinted" style="left: 2.5rem; top: 15rem; background: var(--z-sky)">
  <span class="station-tag">Beginnen</span>
  <div class="station-icon">🔑</div>
  <h3>Inloggen</h3>
  <span class="pill">lovable.dev</span>
  <span class="card-hint">💡 Hint: Geen Lovable-mail? Vraag de lesgever.</span>
</div>

<div v-click="2" class="station after-road" style="left: 23.4rem; top: 8.4rem; background: var(--z-mint)">
  <span class="station-tag">Bouwen</span>
  <div class="station-icon">🛠️</div>
  <h3>Zoals besproken</h3>
  <div class="mode-chips"><span>💬 Chat<span class="free-badge">gratis</span></span><span>🔨 Build</span><span>📋 Plan</span></div>
  <p class="mode-note">1 wijziging per keer</p>
</div>

<div v-click="3" class="station after-road" style="right: 2.5rem; top: 14rem; background: var(--z-pink)">
  <span class="station-tag">Mee naar huis</span>
  <div class="station-icon">🏠</div>
  <h3>Remix &amp; Publish</h3>
  <div class="station-steps">
    <div><span class="station-n">1</span><LovableButton icon="fork">Remix</LovableButton> naar je eigen account</div>
    <div><span class="station-n">2</span><LovableButton icon="globe">Publish</LovableButton> → <span class="pill">jouwnaam.lovable.app</span></div>
  </div>
</div>

---
layout: center
---

# Alles nog eens nalezen?

<QrCode />
