# 10 Master Genre Playbooks — Complete AI Video Craft Library

Synthesized from `wuwangzhang1216/DirectorSKILL` (`genre-playbooks.md`), `jnMetaCode/ai-shortfilm-prompts`, `jinbaozi/awesome-seedance` (`600+ verified cases`), `HuyLe82US/awesome-seedance-prompts`, `szj2ys/awesome-seedance-prompts`, `tong0619453646-dev/awesome-seedance-2.0-prompts`, `kingvid-ai/awesome-kling-4-prompts`, `apimodels/kling-4-0-prompts` (`275 Kling 4.0 prompts`), `Kingsley-Cyber/Movement_Prose`, `beshuaxian/higgsfield-seedance2-jineng`, `Goku-OpenLab/seedance-2-prompts-datasets` (`2,110+ prompts`), `luhui111/awesome-seedance-2-5-prompts`, `imagineVid/Awesome-seedance-2-5-prompts-and-skills`, `opensource-works/awesome-ai-video-effect-prompts`, `siuserxiaowei/ai-dance-video-prompts`, `BeatAPI/awesome-seedance-2-5-prompts`, `oh-ashen-one/animated-short-storytelling`, `Johncross-Marvin/videoexpress-viral-story-agent`, and `OSideMedia/higgsfield-ai-prompt-skill`.

> **Precedence Rule:** Explicit user instruction > Chosen Director Style Lens (`dramaturgy-directors-fpv.md`) > Genre Playbook below > Global Defaults (`SKILL.md`). Always adapt aspect framing to delivery format (`16:9` widescreen vs. `9:16` vertical depth-framing).

---

## 1. Cinematic / Movie Scenes *(Hollywood-Style Shots & Dramatic Storytelling)*
**Best Engines:** `Seedance 2.5` · `Veo 3.1` · `Sora 2 Pro` · `Runway Gen-4.5`
**Sources:** `DirectorSKILL` · `CSd0109/dark-cinematic-movie-still-prompts` · `ZeroLu/awesome-seedance` · `SauronHan/hs-seedance-2-5` · `chipfighter/video-prompt-skill`

- **Dramatic Engine:** Unresolvable want or high-stakes turning point where subtext shows in physical behavior, not exposition.
- **Craft Dials:** `ARRI Alexa Mini LF / IMAX + 35–50mm anamorphic f/2.0–f/4`, `Kodak Vision3 500T` · **Move:** Motivated slow dolly or reframing following performance; breath-like float · **Light:** Window/practical-motivated `2:1–4:1` ratio, rich shadow depth · **ASL:** `5–12s`, hold 2 beats past the final line · **Blocking:** Give actors a concrete task while speaking (folding a letter, pouring water — when their hands freeze, the emotional blow landed).
- **AI Risk & Fix:** Long naturalistic talking clips drift in identity (`F1`) — build `4–6s` units around ONE observable physical micro-action and let cuts carry scene length.
- **Master Prompt Blueprint (`10s`, `2.39:1` or `16:9`):**
```text
Anamorphic widescreen feature-film scene, ARRI Alexa Mini LF + Panavision C-series 40mm f/2.0,
Kodak Vision3 500T grain, handheld with extremely subtle breath-like camera float.
0.0–3.5s (Medium Shot): Inside a rain-streaked late-night diner booth, warm 3200K tabletop lamp
camera-left (3:1 key ratio) and cool blue neon rain through wet glass behind. A weathered woman
in a damp olive trench coat slowly folds an old creased photograph beside an untouched ceramic
coffee mug; steam curls upward.
3.5–7.5s (Slow Motivated Push-In): Off-screen bell chimes as the diner door opens. Her fingers
freeze mid-fold on the paper; jaw tightens subtly, throat swallows once, eyes lift slowly off-
camera right without turning her shoulders.
7.5–10.0s (Hold): Camera settles motionless on her half-lit gaze as neon raindrops slide down the
window glass behind her; hold naturally on living breath, no freeze-frame.
Sound: Quiet rain hiss on glass, distant diner refrigerator hum, single brass door chime, crisp
paper crease stop, no background music, no dialogue, no subtitles.
```

---

## 2. Anime Videos *(Anime Battles, Sakuga Action & Character Stories)*
**Best Engines:** `Seedance 2.5` · `Kling 3.0 / 4.0` · `Wan 2.7` · `MiniMax H3`
**Sources:** `Kingsley-Cyber/Movement_Prose` (`SAKUGA-MLLM`) · `beshuaxian/higgsfield-seedance2-jineng` (`08-anime-action`) · `Aribk7/awesome-seedance` · `thoxakihiko/seedance-prompt-forge` · `uniqaiapp/awesome-ai-video-prompts`

- **Dramatic Engine:** High-contrast emotional stillness snapped into explosive kinetic impact frames (`sakuga`).
- **Craft Dials:** Hand-drawn 2D theatrical cel animation, crisp variable ink linework, painterly gouache backgrounds, intentional `24fps` fluid action / `12fps` on-twos anticipation · **Light:** Dual-color rim lighting (e.g., cyan energy core + warm amber cockpit/sparks) · **Pacing:** `0–2s` tight eye/anticipation hook → `2–6s` kinetic clash with speed lines & impact flash frame → `6–10s` aftermath wind/dust settling.
- **AI Risk & Fix:** Anime fights easily morph weapons, lose limbs, or look like generic 3D CGI — specify **exact weapon geometry**, **2-tone cel shading**, **zero 3D CGI**, and put full contact blows cleanly on a quick camera whip or impact frame (`Movement_Prose` floaty-kick counter: name planted pivot foot + recoil weight!).
- **Master Prompt Blueprint (`10s`, `16:9`):**
```text
High-budget Japanese theatrical 2D hand-drawn anime action sequence, crisp black ink linework,
2-tone cel shading, painterly rain-soaked cyberpunk rooftop background, zero 3D CGI render.
0.0–2.0s (Extreme Close-Up): Wind whips damp dark hair across a young swordsman's narrowed eyes;
cyan raindrop streaks slash past frame as his gloved fingers tighten around a matte-black hilt,
blade sliding one inch free with a sharp metallic glint.
2.0–6.0s (Low-Angle Tracking Sakuga Burst): He pivots hard off his planted rear boot — concrete
cracking outward in flying gravel chips — launching forward in an explosive diagonal slash across
a rain-slick rooftop as stark white-and-cyan kinetic smear frames and speed lines tear through
the rain curtain against an armored rival's steel guard.
6.0–10.0s (Dynamic 180° Arc → Slow Settle): Shockwave blows rainwater radially outward in backlit
droplets; both fighters skid back five meters leaving smoking boot tracks on wet concrete, chests
heaving in cold mist under flickering magenta skyline lights.
Sound: Sharp steel unsheath ring, violent air-slice whoosh, resonant blade clash shockwave, heavy
rain roar, no background music, no subtitles.
Negative prompt: 3D CGI, glossy plastic render, extra limbs, rubber sword, distorted hands, text.
```

---

## 3. Realistic Human Videos *(Lifestyle, Portraits, Vlogs & Talking Characters)*
**Best Engines:** `Seedance 2.5` · `Veo 3.1` · `Kling 4.0`
**Sources:** `BeatAPI/awesome-seedance-2-5-prompts` · `ZeroLu/awesome-seedance-2.5` · `kingvid-ai/awesome-kling-4-prompts` · `jinbaozi/awesome-seedance` · `ianscrivener/seedance-prompt`

- **Dramatic Engine:** Candid human authenticity — natural micro-expressions, imperfect framing, real everyday tasks.
- **Craft Dials:** Front-facing smartphone (`9:16`, natural HDR, slight autofocus breathing) OR `50–85mm` natural daylight portrait · **Light:** Soft unstyled window or golden-hour side light (`2:1–3:1`), zero glossy 3-point studio sheen · **Mandatory Imperfections:** Visible skin pores, faint smile lines, stray wind-blown hairs, natural fabric creases, unhurried blinks.
- **AI Risk & Fix:** Over-smoothed "AI model" plastic skin and frozen stare — anchor **8-view reference sheets** for recurring lifestyle characters, limit dialogue to `10–12 words / 5s` in native script, and describe exact everyday hand-object micro-beats (lifting tea cup, tucking hair, casual thumb scroll).
- **Master Prompt Blueprint (`10s`, `9:16`):**
```text
Candid 2020s vertical smartphone lifestyle footage, 9:16, 24fps, slight handheld micro-float and
subtle natural exposure shift, zero studio lighting, unedited real-world color.
Subject: A 26-year-old South Asian man in a slightly wrinkled cream linen overshirt sitting on a
sunlit balcony overlooking morning city rooftops; visible skin texture, light uneven stubble,
stray wind-tousled hair strands.
0.0–3.5s: Medium close-up from casual handheld eye-level; warm morning sunlight from side-left
illuminates steam curling from an earthenware chai cup as he takes a relaxed sip, squinting
briefly against the breeze.
3.5–7.0s: He lowers the cup to the weathered wooden railing, glances warmly toward the phone lens
with a genuine understated half-smile, and rubs the back of his neck casually while blinking
naturally.
7.0–10.0s: He turns back toward the sunlit skyline as distant pigeons glide past out of focus;
end naturally mid-breath, no freeze-frame.
Sound: Gentle morning breeze on phone mic, distant city birdsong and faint street hum, soft clay
cup clink on wood, quiet exhale, no background music, no voiceover, no subtitles.
Negative prompt: glossy commercial ad, airbrushed skin, beauty filter, studio ring light, text.
```

---

## 4. Funny / Comedy Videos *(Memes, Deadpan Skits & Viral Parodies)*
**Best Engines:** `Seedance 2.5` · `Veo 3.1` · `Kling 3.0 / 4.0`
**Sources:** `DirectorSKILL` (Comedy Playbook) · `jinbaozi/awesome-seedance` (`seedance-meme-comedy` / `twist-comedy-skit`) · `opensource-works/awesome-ai-video-effect-prompts` · `HuyLe82US/awesome-seedance-prompts` · `siuserxiaowei/ai-dance-video-prompts`

- **Dramatic Engine:** A person dead-serious about an absurd plan, OR violent **tonal whiplash** (terrifying setup → mundane wholesome kindness).
- **Craft Dials (CRITICAL — Opposite of Drama!):** **Wider & LOCKED static camera (`27–35mm`, deep focus `f/8` — NEVER shallow DOF!)** so both the oblivious speaker AND the deadpan reactor / background disaster are crystal sharp in the SAME frame · **Move:** NONE during the punchline (camera movement steals comedic timing!) · **Light:** Clean, flat, bright `2:1` high-key daylight/office fluorescence · **Sound:** ZERO comedic "boing" score — dead silent room tone makes deadpan humor land 10× harder!
- **AI Risk & Fix:** AI ruins slapstick pratfalls (`F14`) and ruins timing with jittery cuts — shoot the whole setup+punchline in **ONE locked wide/medium-wide frame**, keep the absurdity visually simple and legible, and let **1.5–2 seconds of awkward stillness** hold at the end!
- **Master Prompt Blueprint (`10s`, `9:16` or `16:9`):**
```text
Locked static 32mm deep-focus shot (f/8 — both foreground and background tack sharp), eye level,
flat even bright fluorescent office lighting (2:1 ratio), deadpan documentary sitcom camera with
ZERO camera movement and ZERO zoom throughout.
0.0–4.5s: In a cluttered beige office breakroom, a proud man in a crisp tie faces camera center-left
explaining earnestly with confident hand gestures while holding a pristine white coffee mug labeled
nothing, completely oblivious to the background.
4.5–7.5s: Directly behind him on the far counter (clearly sharp in deep focus), an office espresso
machine quietly begins shooting a comical single steady arc of foamy milk straight into a potted
plastic fern while a deadpan coworker in a cardigan stands beside it sipping tea without blinking
or lifting a finger to stop it.
7.5–10.0s: The oblivious man finishes his point with a satisfied proud nod and raises his mug to
toast the camera, while the coworker in the background stares silently straight into the lens for
two full awkward seconds. Hold locked frame; zero music.
Sound: Quiet fluorescent office buzz, steady muffled foam hiss from machine, faint awkward silence,
no laugh track, no background music, no subtitles.
Negative prompt: shallow depth of field, blurred background, camera pan, zoom, slapstick morphing.
```

---

## 5. Horror & Thriller *(Suspense, Paranormal Anomalies & Psychological Dread)*
**Best Engines:** `Seedance 2.5` · `Veo 3.1` · `Kling 3.0 / 4.0`
**Sources:** `DirectorSKILL` (Horror & Psychological Thriller) · `jinbaozi/awesome-seedance` (`seedance-horror-suspense`) · `HuyLe82US/awesome-seedance-prompts` (Reflection Anomaly) · `kingvid-ai/awesome-kling-4-prompts` · `opensource-works/awesome-ai-video-effect-prompts`

- **Dramatic Engine:** Withheld information + violated safe space + uncanny latency (the mirror lags behind, the dark hallway stays disturbingly empty).
- **Craft Dials:** **Locked wide `24–35mm`** with a deliberate load-bearing dark empty third of the frame (never `85mm+` — shallow compression destroys dread!) · **Move:** Static or an almost imperceptible slow push-in (`15–20%` over `8s`) · **Light:** Single visible practical (`8:1–16:1` ratio: range hood, bathroom mirror bulb, flickering CRT TV), steep falloff into true shadow, desaturated blue-green palette · **Sound:** Sound leads picture; low room hum (`60–120 Hz` audible on phones!) that cuts to **dead silence** 0.5s before the uncanny beat.
- **AI Risk & Fix:** Video models hate mystery and hallucinate cheesy gore monsters into dark corners uninvited — **explicitly state `"the unlit hallway behind remains completely empty"`**, ban gore/monsters in build shots, and hinge the scare on **ONE tiny unmistakable physical anomaly** (mirror reflection delaying 2 seconds, shadow not matching pose, door latch clicking slowly on its own).
- **Master Prompt Blueprint (`12s`, `9:16` — Mirror-Latency Paranormal Blueprint):**
```text
Fixed static 28mm eye-level camera inside a dimly lit home bathroom at 2:00 AM, single harsh warm
overhead mirror vanity bulb (10:1 key ratio), desaturated greenish-slate shadows, subtle authentic
handheld smartphone sensor grain, ZERO camera movement.
0.0–5.0s: A tired young woman in a wrinkled grey t-shirt stands at the sink brushing her teeth in
front of the large bathroom mirror; her reflection matches every movement in exact real-time sync.
The unlit bedroom doorway visible behind her in the mirror stays completely empty and still.
5.0–9.0s: She rinses quickly, turns off the faucet, and turns away to step out of the mirror's
view toward the left exit — BUT her reflection inside the mirror DOES NOT TURN. The reflection
stays frozen facing forward for two agonizing seconds, slowly tilting its head two inches sideways
with a faint dead-eyed smile before snapping instantaneously empty.
9.0–12.0s: At the doorway edge she freezes mid-step as if sensing cold air, turning her head slowly
back toward the now-completely-empty mirror; hold on her widened trembling gaze in dead silence.
Sound: Soft toothbrush bristle scrub, faucet turn-off clunk, faint fluorescent bulb hum that cuts
completely to dead silence at 5.5s, tiny wet drop falling in sink at 10.5s, no music, no jump-scare
screech, no subtitles.
Negative prompt: gore, monster face, demonic CGI, sudden camera zoom, flashing strobe, watermark.
```

---

## 6. Fantasy & Mythology *(Dragons, Gods, Celestial Realms & Supernatural Worlds)*
**Best Engines:** `Seedance 2.5` · `Veo 3.1` · `Kling 4.0` · `Sora 2 Pro`
**Sources:** `DirectorSKILL` (Fantasy Playbook) · `tong0619453646-dev/awesome-seedance-2.0-prompts` · `szj2ys/awesome-seedance-prompts` · `kingvid-ai/awesome-kling-4-prompts` · `jinbaozi/awesome-seedance` (`seedance-epic-fantasy-scifi`)

- **Dramatic Engine:** Photograph the impossible as though it were physically real, heavy, weathered, and costly.
- **Craft Dials:** Ground normal moments on `35–50mm` human eye-level, saving ONE earned `18–24mm` low-angle crane reveal for monumental scale · **Scale Law:** Mythic gods, temples, and dragons ONLY look colossal when framed from human ground level beside tiny scale anchors (birds, pine trees, weathered stone pillars, lone cloaked warrior) · **Palette:** Weathered earth, slate stone, ash, oxidized bronze — so **ONE single divine/magic color** (molten gold, bioluminescent indigo, emerald lightning) reads as an awe-inspiring event rather than neon soup · **Sound:** Give magic tactile organic material weight (cracking basalt, rushing water, deep resonant bronze bell, wind pressure) — not generic synth whooshes.
- **AI Risk & Fix:** Mythic anatomy/wings/armor morph rapidly — write **ONE locked definition block per entity**, keep costumes weathered with mud/rain/scratches, and limit active mythic entities to ≤2 per shot.
- **Master Prompt Blueprint (`12s`, `16:9`):**
```text
Grounded live-action mythological epic film, IMAX large-format 24mm low-angle wide prime lens,
natural overcast storm lighting with one motivated warm divine gold source, weathered tactile
earth-and-slate palette, subtle handheld breath-like presence.
0.0–4.0s (Ground-Level Wide Behind Lone Scale Figure): A tiny cloaked traveler in rain-darkened
homespun wool stands atop a jagged rain-slick cliff edge overlooking a mist-choked ancient canyon
of moss-covered carved basalt temple ruins; wind whips grass and rain diagonally across frame.
4.0–8.5s (Slow Sweeping Tilt-Up Reveal): Deep beneath the canyon mist, an immense obsidian-and-
weathered-gold serpentine sky dragon — wingspan dwarfing the cliff pillars — rises deliberately
through heavy storm clouds; tiny white mountain birds scatter beside its massive ridged shoulders
for true monumental scale as warm molten-amber light glows faintly between its chest scales.
8.5–12.0s (Hold on Monumental Scale): The ancient dragon banks gracefully overhead, its sheer
downdraft parting the rain mist and flattening the cliff grass around the tiny awe-struck traveler
below; hold steady on the immense living frame without cutting.
Sound: Driving highland wind and rain, heavy distant thunder roll, immense leathery wingbeat air
pressure thump, deep resonant stone-and-ember rumble, no background music, no voiceover, no text.
Negative prompt: plastic video-game CGI, cartoon dragon, neon rainbow magic, extra wings, text.
```

---

## 7. Action & Adventure *(Superhero Stunts, Martial Arts, Chases & Bullet-Time)*
**Best Engines:** `Kling 3.0 / 4.0` · `Seedance 2.5` · `Runway Gen-4.5` · `Veo 3.1`
**Sources:** `DirectorSKILL` (Action Playbook) · `apimodels/kling-4-0-prompts` (`275 prompts`) · `divolleggett/awesome-seedance-2-prompts` · `szj2ys/awesome-seedance-prompts` · `jinbaozi/awesome-seedance` (`Sports & Stunts`) · `Kingsley-Cyber/Movement_Prose`

- **Dramatic Engine:** Clear physical objective + ticking clock + readable geography (`Hero / Threat / Exit`).
- **Craft Dials:** Wide geography setup first (`21–35mm` inside combat for visceral punch; `85–135mm` for oncoming vehicles/threats) · **Move:** Track at exact subject speed, whip pan on strikes, or execute controlled **frozen-apex bullet-time orbit** (debris/rain suspended mid-air while camera sweeps 180°, then time snaps back!) · **Light:** `4:1` hard key separating **BOTH** fighters clearly against desaturated environment · **Kinetic Loop Rule:** Write stunts in exact physical sequence **`run-up → takeoff → apex → impact → planted landing`** and spend negatives banning hovering/teleporting/sliding feet.
- **AI Risk & Fix:** Direct two-body collisions inside a single continuous clip cause limb tangling (`F3/F10`) — choreograph **beats of 3**, show clear single-body trajectories, place heavy strikes cleanly at the cut/reaction, and let tactile foley + dust shockwaves sell impact!
- **Master Prompt Blueprint (`12s`, `16:9` — Parkour & Kinetic Stunt Sequence):**
```text
Grounded live-action blockbuster action film, ARRI Alexa Mini LF + 24mm spherical prime f/2.8,
high-shutter crisp motion detail, warm late-afternoon hard low sun (4:1 key ratio) cutting through
dusty urban rooftops, camera tracking laterally left-to-right at exact runner velocity.
0.0–3.5s (Wide Geography + Run-Up): Screen left-to-right across weathered concrete rooftops above a
sunlit city canyon; a runner in a dark matte utility jacket and scuffed sneakers sprints hard,
vaulting cleanly over a rusted AC unit with one firm palm plant — zero hesitation, dust kicking
up off gravel.
3.5–7.0s (Apex Gap Leap + Speed Ramp): At the building ledge he drives off his planted right foot
in a powerful athletic leap across a four-meter rooftop alley gap; at mid-air apex the camera
briefly slows to crisp 40% speed, sweeping smoothly under his stretched silhouette against warm
backlit haze as loose jacket fabric ripples.
7.0–12.0s (Planted Landing + Momentum Recovery): Time snaps instantly to 100% real-time; both
sneakers plant heavily onto the opposite roof with true knee compression, rolling smoothly through
a shoulder tuck into a forward sprint past hanging laundry toward a sunlit stairwell exit frame-
right.
Sound: Rapid heavy sneaker footfalls on concrete gravel, crisp jacket wind snap, muffled metal AC
palm slap, rushing alley wind at apex, heavy thud landing roll, no background music, no text.
Negative prompt: floating mid-air, hovering, teleporting, sliding feet, extra limbs, rubber body.
```

---

## 8. Nature & Wildlife *(Animals, Underwater Ecosystems & Landscapes)*
**Best Engines:** `Veo 3.1` · `Seedance 2.5` · `Kling 3.0` · `Sora 2`
**Sources:** `Goku-OpenLab/seedance-2-prompts-datasets` (`2,110+ prompts` — BBC Otter Doc) · `luhui111/awesome-seedance-2-5-prompts` (Deep-Sea Coral Reef) · `imagineVid/Awesome-seedance-2-5-prompts-and-skills` (4-Season Oner & Mid-Leap Leopard) · `Serennity007/awesome-video-prompts` · `jinbaozi/awesome-seedance` (`seedance-pet-animal`)

- **Dramatic Engine:** Unhurried observational patience revealing authentic animal behavior, light caustics, and natural scale.
- **Craft Dials:** `200–400mm` natural telephoto wildlife lens (`f/2.8` creamy bokeh) for land mammals · Wide underwater rectilinear dome port (`16–24mm`) with volumetric god-ray water shafts & tiny suspended plankton particles for marine life · **Locks:** Lock **exact animal count** (`"exactly one snow leopard"` or `"exactly one mother sea otter and one pup"`), natural wild behavior (never human/cartoon eyes!), and coherent horizon/water physics.
- **AI Risk & Fix:** AI duplicates animals (`F9`), bends legs unnaturally (`F14`), or puts cartoonish human expressions on wildlife — add **`natural wildlife anatomy, authentic wild behavior, zero human objects, zero cartoon eyes, exact count of [N]`**!
- **Master Prompt Blueprint (`12s`, `16:9` — Underwater Coral Reef & Marine Life):**
```text
Natural-history marine documentary footage, wide-angle underwater cinema dome lens (20mm f/2.8),
true optical underwater depth falloff (vivid crisp foreground coral fading softly into deep teal-
blue distance), zero artificial lighting, gentle neutral-buoyancy camera glide.
0.0–4.5s: Slowly drifting just above a thriving sunlit tropical reef of branching staghorn coral,
textured brain coral, and gently swaying purple sea fans; natural noon sunlight pierces the
rippling ocean surface above in shifting volumetric caustic beams across sand and coral ridges,
tiny natural marine snow particles suspended in current.
4.5–9.0s: One lone green sea turtle glides calmly from frame-left across the sunlit reef channel,
slow deliberate flipper strokes displacing tiny schools of shimmering silver reef fish smoothly out
of its path with true hydrodynamic drag.
9.0–12.0s: Camera eases slightly upward beside the turtle as it rises gently toward the shimmering
sunlit surface beams; steady calm pace, zero sudden camera turns.
Sound: Muffled deep underwater current rumble, delicate crackling reef shrimp clicks, soft bubble
trails, zero background music, zero narration, zero subtitles.
Negative prompt: cartoon fish, neon fake colors, extra flippers, duplicated turtles, scuba divers,
plastic texture, subtitles, watermark.
```

---

## 9. Product & Advertisement Videos *(Commercial Showcases, Fashion & Viral UGC)*
**Best Engines:** `Veo 3.1` (liquids/condensation/cloth) · `Seedance 2.5` (30s UGC/brand films) · `Kling 3.0` (360° orbits) · `Remotion/Blender` (exact UI/prices)
**Sources:** `LichAmnesia/awesome-ad-video-prompts` · `cliprise/*` (Ads/Product/Fashion) · `iart-ai/ecommerce-video-skills` · `freeonlinehub/ViralVideoPrompts` · `Creatify-AI/ai-ad-prompt-guide` · `scenario-labs/skills` (`scenario-video-ads`, `scenario-ugc`) · `luhui111/awesome-seedance-2-5-prompts`

- **Full Dedicated Playbooks:** Load `references/ads-commercials-ugc.md` (10 D2C formats, 7 UGC/Avatar speaker lanes, Fashion Lookbooks, Amazon/Shopify PDP demos, Surreal Viral Ads) AND `references/mockups-product-motion.md` (SaaS demos, 3D packaging, Blender baked physics, screenshot-to-demo).
- **3 Golden Laws:**
  1. **Mandatory Product Fidelity Guard:** *"The hero product maintains 100% rigid geometry, exact proportions, finish, and clean surface across every frame — zero warping, melting, duplication, or fake garbled label text."*
  2. **Composite Exact Copy in Post:** Leave clean negative space on the final `1.5s` hero rest frame and add exact prices/logos/CTAs via FFmpeg or Remotion — NEVER let diffusion spell prices!
  3. **Hook in ≤1.5 Seconds:** Open directly on tactile physical motion (espresso crema bloom, serum droplet impact, fabric sweep, sneaker sole strike), never on a dead static still.

---

## 10. Storytelling / Short Films *(Multi-Scene Narratives with Consistent Characters)*
**Best Engines:** `Seedance 2.5` (`ref2vid` up to 30 img refs) · `Google Veo 3.1 / Flow` (`@PascalCase`) · `Kling 3.0` (`I2V`)
**Sources:** `zenstory-ai/drama-skills` · `A-cat-with-carrots/OnlyShot` · `agbelemi/google-flow-scripting-skill` · `OSideMedia/higgsfield-ai-prompt-skill` (`higgsfield-pipeline`) · `oh-ashen-one/animated-short-storytelling` · `Johncross-Marvin/videoexpress-viral-story-agent` · `mengxiujie/ManjuForge` · `jnMetaCode/ai-shortfilm-prompts`

- **Full Dedicated Continuity Playbook:** Load `references/voice-lipsync-continuity.md` + `references/dramaturgy-directors-fpv.md` + `references/failure-diagnosis-qc.md`.
- **The Battle-Tested 7-Stage Multi-Scene Short Film Pipeline (5–20 Min Ready!):**
  1. **Script + Retention QA Gate First:** Write the full timed script (`0–10s` hook, story promise, midpoint turn, payoff, final motif image) BEFORE generating a single asset.
  2. **Cast & World Bible + Plain-Grey Ref Sheets:** Create individual full-body turnaround PNGs (`#737373` grey or transparent RGBA) + tight **Face-Lock Crops** + **Size-Ref Frames** (for contrasting character heights) + **Prop & Location Bibles**.
  3. **Top-Down Spatial Blocking Schema:** For 3+ character scenes, sketch exact meter positions (`"A stands 2m left of B; C enters doorway 3m behind B"`) and lock **180° Axis / 30° Cut / Screen Direction / Eyeline Match**.
  4. **Phase 1.5 Storyboard Keyframes (18× Cost Reduction!):** Generate & approve candidate stills per shot FIRST (`GENERATE THE STORYBOARD IMAGE NOW.` in `2×2` grids or per-shot keyframes) with **Visual Fingerprint Phase Isolation** (remove flat ref-sheet light tokens so dramatic scene light shines!).
  5. **Two-Slot / Omni-Ref Shot Rotation:** Even with 10–15 recurring cast members, shoot clean 1–2 character setups + reverse/reaction cuts (`image2video` 80%, `frames2video` 10%, `multimodal2video` 10%) with **variable shot lengths** (`4s / 5s / 6s / 7s / 8–10s`).
  6. **Master Voice Consistency & Zero-TTS Native Lip-Sync:** Lock voice identities verbatim + pass previous dialogue audio as `@Audio` anchor + pure native script + `"No background music"` on Seedance 2.5.
  7. **Post-Production Assembly & Pass³ QC (`FFmpeg`):** Normalize all clips to unified color grade + `-16 LUFS` stereo + `30–60ms` edge fades + sidechain-ducked score (`-20 dBFS`) + burned captions LAST + **8-bit H.264 `yuv420p` `+faststart`** delivery + `LEARNINGS.md` log!
