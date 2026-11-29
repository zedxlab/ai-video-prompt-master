# Master Voice Consistency, Multilingual Lip-Sync & Multi-Shot Continuity

Synthesized from live Seedance 2.5 production testing (`Sher-e-Kolkata` 21-clip Hindi movie), `wavespeed.ai` Seedance 2.5 Lip-Sync Guide, `agbelemi/google-flow-scripting-skill`, `mxcapellani/veo3-cinematic-prompt-skill`, and `jnMetaCode/ai-shortfilm-prompts`.

---

## 1. The Multi-Shot Continuity Planner (Fill Out BEFORE Clip 01)

Independent video generations have **ZERO guaranteed implicit memory**. Never write *"the same man as earlier"* without binding an explicit reference asset. Always lock three registries before generating Clip 01:

### A. Visual Subject & Prop Registry
| Canonical Handle | Ref Image(s) | Visual Identity & Material Wardrobe | 2+ Imperfection / Consistency Anchors |
|---|---|---|---|
| `@HeroLead` (`Image 1`) | `01-hero.png` | Exact face, hair/fur, outfit materials & colors | e.g., heavy gold Cuban chain + faint cheekbone scar |
| `@RivalBoss` (`Image 2`) | `02-rival.png` | Exact contrasting silhouette & palette | e.g., maroon textured blazer + distinct brow notch |
| `@KeyProp` (`Image 3`) | `03-prop.png` | Exact size, color, material, surface wear | e.g., scuffed brass clasps on dark brown leather case |

### B. Unified Atmosphere & Color Grade Lock
- **ONE locked grade across every clip in the same act/location.** Changing color temperatures between shots shatters multi-clip edits.
- When marking passage of time (seasons/years), **lock the interior light & grade** while changing only what passes outside the window (rain → autumn leaves → snow).
- **Generate Shot 1 AND the Final Shot first** to lock visual anchors for the whole film.

### C. Master Voice Identity Sheet (Permanent Across All Batches)
Define every recurring speaker's permanent vocal DNA once, and paste ONLY the active speakers' entries into each clip prompt:
```text
MASTER VOICE CONSISTENCY PROMPT:
Maintain the exact same voice identity for every character across every clip and batch.
Do not change pitch, tone, accent, age impression, speaking speed, vocal texture, or personality.
Use natural, authentic native [LANGUAGE] pronunciation and accurate lip-sync.
Keep each character's voice individually recognizable — never make them sound similar:

1. [CHARACTER A] (Image 1): Deep, heavy, mature [nationality/gender] voice. Calm, authoritative,
   confident tone. Slow, controlled, clear pronunciation. Never needs to shout; commanding delivery.
2. [CHARACTER B] (Image 2): Deep, slightly rough [nationality/gender] voice. Serious, loyal,
   respectful and alert. Medium-slow pace, firm pronunciation.
3. [CHARACTER C] (Image 3): Medium-pitched energetic [nationality/gender] voice. Chatty, humorous.
   Fast, expressive street-style cadence.
```

---

## 2. The 9 Golden Rules of Native Lip-Sync (Zero-TTS Workflow)

1. **One Speaker Per Cut / Shot:** Never let two characters speak simultaneously or overlap. Cut cleanly between speakers (`0–4.5s` Speaker A → `4.5–9.0s` Speaker B → `9.0–15.0s` Speaker C).
2. **Closed-Mouth Lock:** Explicitly write: `"Only the character currently speaking moves their mouth; all listening characters remain completely silent with closed mouths."`
3. **Lip-Sync Camera Framing:** Use **steady medium close-up or tighter**, face turned toward camera (≤30° angle), mouth well-lit, zero hands/cups/microphones blocking lips, no rapid head whips during dialogue.
4. **Acoustic Breath Budget (Prevent Clipped Endings!):**
   - English: `~6–10 words` per `3–4s` beat (`16–20 words` max per 15s clip for crispest sync).
   - Hindi / Japanese / Non-English: **1 short natural clause (`6–12 words`) per `4.5–5.5s` beat** — ALWAYS leave `~1.0s` of breathing air at the end of every speaker window so the final syllable never clips!
5. **Write Non-English Dialogue in Native Script:**
   - **Hindi:** Write pure **Devanagari** (`"शेरू भाई! खबर पक्की है..."`) — Romanized Hinglish degrades Indian pronunciation and introduces foreign accents.
   - **Japanese / Korean / Arabic / Portuguese:** Always use the exact native script + specify authentic regional diction (e.g., `"natural Indian Hindi pronunciation"`, `"natural Brazilian Portuguese"`).
6. **Verbatim Only — Zero Hallucinated Chatter:** Always state: `"Speak ONLY the exact quoted dialogue provided above. Do not add extra dialogue, narration, background conversations, or random words."`
7. **Always Ban Baked Subtitles:** Include `"No subtitles, no captions, no on-screen text"` — AI-rendered subtitles are almost always misspelled; add clean captions later in FFmpeg/Remotion.
8. **Kill Background Music During Raw Dialogue Generation (CRITICAL FOR SEEDANCE 2.5!):**
   - Requesting `"Bollywood music"` / `"dramatic pop score"` triggers ByteDance's **`OutputAudioSensitiveContentDetected`** copyright block AND muddies non-English speech clarity!
   - **Always write:** `"No background music, no musical score, no singing — crystal-clear spoken [LANGUAGE] dialogue and subtle quiet natural ambience only."`
   - Mix clean original/royalty-free BGM underneath in FFmpeg post-production with `-18 to -24 dBFS` sidechain ducking!
9. **Zero-TTS Native Voice-Anchor Chaining (`@Audio`):**
   - Step 1: Generate **Canary Clip 01** natively (Zero TTS) with your top lead speakers and verify pure native accent & timbre.
   - Step 2: Extract clean `5–8s` solo speech clips from your own approved native render (`ffmpeg -ss ... -to ... -vn -c:a libmp3lame -b:a 192k lead_voice_ref.mp3`).
   - Step 3: Attach those native clips as `Audio 1`, `Audio 2` in Seedance 2.5 `references` (`"Character A from Image 1, voiced by Audio 1"`) to lock consistent native vocal timbre across the entire 20+ clip movie — 100% TTS-free!

---

## 3. Troubleshooting Lip-Sync & Audio Failures

| Failure Symptom | Root Cause | Immediate Fix |
|---|---|---|
| `OutputAudioSensitiveContentDetected` (Seedance 2.5) | Prompt mentioned film/Bollywood/pop music → audio copyright filter triggered | Remove ALL music/score words; add `"No background music, no musical score — pure spoken dialogue and quiet natural ambience only"` |
| Foreign / English accent on Hindi or regional dialogue | Romanized transliteration (`"Sheru bhai..."`) instead of native script | Switch quoted dialogue to pure native script (`"शेरू भाई..."`) + remove loud BGM |
| Clipped last word / rushed speech | Too many words crammed into a `3s` beat | Trim 3–4 words OR widen speaker window to `4.5–5.5s` |
| Wrong character's mouth moves / double talking | Wide group shot with 2+ faces + unclear speaker ownership | Switch to clean 1-speaker medium close-up cuts + `"Only [Speaker] moves their mouth; others keep mouths closed"` |
| Audio pops/clicks between stitched clips | Hard splice on raw AAC packets without edge fade | Normalize all clips to `44100 Hz` stereo + `afade=t=in:st=0:d=0.05` and `afade=t=out` + `dynaudnorm` before lossless concat |
| Video plays black / fails in mobile Chrome or web viewer | Raw Seedance output is 10-bit HEVC (`yuv420p10le`) | Re-encode master delivery to **8-bit H.264 High (`yuv420p`) + AAC + `-movflags +faststart`** |
| Neutral ref-sheet look flattens dramatic scene | Reusing flat-light ref prompt tokens inside dramatic video prompt | **Visual Fingerprint Phase Isolation:** Keep neutral `#737373` light on Ref Sheets ONLY; remove flat-light keywords during scene keyframes/video! |

---

## 5. Continuity Geometry & Multi-Episode Bible (`DirectorSKILL` · `OnlyShot` · `ManjuForge` · `higgsfield`)

AI video models have **zero spatial memory** of where the previous shot placed the camera — you MUST engineer continuity explicitly across every cut:

### A. Four Sacred Continuity Geometry Laws
1. **180° Axis of Action:** Lock which side of frame each speaker occupies (`"Character A stays frame-left looking right; Character B stays frame-right looking left"`) across the entire conversation — never accidentally flip sides!
2. **30° Cut Rule:** Between consecutive shots of the same subject, shift camera angle ≥30° OR change shot scale dramatically (`Medium → Tight Close-Up`) so cuts feel intentional instead of broken jump-cuts.
3. **Screen Direction Lock:** If a hero walks/drives `left → right` in Shot 1, keep them moving `left → right` in Shot 2 unless you explicitly show the turn on screen.
4. **Eyeline Match:** State the exact off-screen gaze direction (`"looks slightly right of camera lens toward unseen listener"`) on every dialogue close-up.

### B. Industrial Ref-Sheet & Scale-Lock Asset Pack (`higgsfield` + `OnlyShot`)
- **Plain-Grey Sheet Law:** Generate individual full-body turnaround PNGs on flat `#737373` neutral grey (or true transparent RGBA) — never busy backgrounds.
- **Two-Close-Up Creature/Hero Sheet + Face-Lock Crop:** Pair full-body sheets with a crisp tight facial close-up so micro-details (scars, fur stripes, jewelry, eye flecks) never blur.
- **Size-Ref Frame:** Whenever two characters of very different heights appear together (e.g., giant lion vs. small monkey), generate ONE neutral side-by-side scale reference frame so relative heights never fluctuate across shots!
- **Variable Shot Rhythm:** Never lock every shot of a series to robotic `5s / 5s / 5s` — vary beat lengths intentionally (`4s` reactions, `5–6s` dialogue turns, `7–10s` dramatic reveals / emotional holds).
- **Multi-Episode Memory Ledger (`ManjuForge`):** For episodic dramas (5–30 episodes), track persistent files (`story-bible.md`, `cast-sheet.md`, `voice-registry.md`, `prop-inventory.md`, `location-bible.md`, `shot-ledger.csv`, `foreshadowing-log.md`) so props, injuries, wardrobe, and plot payoffs never break across episodes.

### C. Avatar & Digital-Human Dual Hard Gates (`duix-skills` · `avatar-skills` · `HeyGen MCP`)
- When driving paid avatar/lip-sync platforms (`HeyGen MCP`, `Duix`, `Sync Labs`, `ElevenLabs` voice clones):
  1. **Hard Gate 1 (Voice & Asset Validation):** Confirm clean single-face reference frame (zero burned subtitles, sharp lighting, empty hands) AND user-approved voice ID before running.
  2. **Hard Gate 2 (Cost Dry-Run):** Always show estimated duration/credit cost before firing batch avatar renders.
