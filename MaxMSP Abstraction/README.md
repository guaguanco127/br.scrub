# Max/MSP Abstractions:  
## br.scrub.1.1

By Brian Riordan  
guaguanco127 [at] gmail [dot] com  
brianriordanmusic [at] gmail [dot] com  
[https://www.brianriordanmusic.com/](https://www.brianriordanmusic.com/)

Repository for br.scrub.1.1, with all related files, can be found here: [https://github.com/guaguanco127/br.scrub](https://github.com/guaguanco127/br.scrub)  
Additional programs can be found here: [https://github.com/guaguanco127/br.max](https://github.com/guaguanco127/br.max)

These files were created with Max 9.

## Table of Contents

[What's New in 1.1](#whats-new-in-11)  
[About](#About)  
[What is an abstraction?](#Abstraction)  
[How To Install](#Install)  
[How To Use](#Use)  
[State outlet](#State)  
[Example Patch](#Example)  
[Credits](#Credits)  

## What's New in 1.1

- **No silence when you turn it On.** br.scrub used to stop recording while Off, so after turning it On you heard nothing for a whole Delay time (3 seconds with Delay 3000) while it recorded its first chunk. It now keeps recording your input in the background while Off, so On plays the last Delay ms of audio straight away, the way a delay line does. While Off it still skips the scrubbing itself, so it stays light on CPU.
- **On/Off with Feedback stays click-free.** The feedback now fades in and out with On/Off, so switching in the middle of a chunk can't leave a step in the recording that clicks later.
- **Reset and Clear while Off** happen at once. After a Clear it stays silent until a new chunk has been recorded, the same as when On.
- **One version number.** Every file in this repository is now 1.1.

## <a name="About"></a>About

A stereo delay-line scrubber for Max/MSP, built in gen~. Three buffers take turns: one records the newest Delay ms of your input while the other two loop what they recorded at Rate: slower, faster, backwards, frozen, or so fast it turns into a buzzing tone made of your own sound. Every Delay ms the buffers rotate, so new material keeps arriving. Feedback records old audio into each new chunk, and LP darkens the scrubbed sound and every pass of the feedback.

**Rate:** -500 to 500. 1 = normal, 0.5 = half speed, negative = backwards, 0 = stopped. Read without anti-aliasing on purpose: fast rates get gritty and chaotic, that is the sound. On long chunks a fast Rate buzzes at about |Rate| x 1000 / Delay Hz (-100 on a 3000 ms chunk = 33 Hz). Extreme rates on short chunks alias, and then the pitch also depends on the sample rate (-500 on a 50 ms chunk is 100 Hz at 44.1 kHz but 2 kHz at 48 kHz). Rate glides, so changing it never clicks.

**Curved Rate dial:** the dial is fine near 0 and fast at the ends: 1 sits a fifth of the way up, 10 about halfway, 100 about four fifths, 500 at the end, the same on the negative side. Type into the number under the dial for an exact rate.

**Feedback and Source:** Feedback (0 to 1) records old audio again into each new chunk. Source chooses what: **Input** = the raw old recording, so it comes back two chunks later like an echo; **Output** = the scrubbed sound, so speed changes pile up on every pass (a spiral). Feedback is soft-clipped, so even 1 cannot run away, but it gets loud: high feedback can run 6 to 9 dB hot, a limiter after it helps.

**LP:** a low-pass (100 Hz to 20 kHz) on the scrubbed sound and on everything that is fed back: it darkens right away, and each pass gets darker, which tames the Output spiral. The dry input is never filtered. At 20000 it is completely off.

**The chunk edges:** each recorded chunk fades in and out over Ramp ms, so a loop wraps around through silence: no click, and a soft dip once per chunk that is part of the sound. Two loops are always heard: the newest fades in and the oldest fades out over Overlap ms. Delay, Ramp and Overlap change at the next chunk, so a chunk never changes shape halfway.

**Click-free:** Reset and Clear duck the sound for 10 ms around the jump, On/Off fades over 20 ms, Rate, Feedback, LP and Dry/Wet glide.

**On/Off and Mix Mode:** Off fades out and stops the scrubbing, but keeps recording your input in the background (light on CPU), so turning On plays the last Delay ms right away. Mix Mode sets what you hear while Off: Thru = the input passes, Aux = silence, for an aux send. Dry/Wet (equal power) blends while On.

**Any sample rate:** everything is set in ms and converted with the real sample rate; the buffers hold 3 seconds at 192 kHz.

**Two files:** br.scrub.1.1 is the plain object: the Float control inlets take signals as well as numbers, so an LFO can sweep Rate (or LP, or Feedback). br.scrub.ui.1.1 adds the panel for a [bpatcher], plus a State outlet.

### Controls

**On:** 1 = on, 0 = off (fades out over 20 ms and keeps recording, so On plays right away). Default 1.

**Rate:** -500 to 500. Scrub speed, negative = backwards, 0 = stopped. Default 1.

**Feedback:** 0 to 1. How much old audio is recorded again into each new chunk. Default 0.

**Source:** what is fed back. Input (0) = the raw old recording (echoes); Output (1) = the scrubbed sound (a spiral). Default Input.

**LP:** 100 to 20000 Hz. Low-pass on the scrubbed sound and the feedback. 20000 = off. Default 20000.

**Delay:** 10 to 3000 ms. Chunk length: how much is recorded before the loops rotate. Default 3000.

**Ramp:** 10 to 1500 ms (at most half the chunk). Fade at both edges of each chunk. Short = punchier, the loop point is more audible. Default 100.

**Overlap:** 10 to 1500 ms (at most half the chunk). Crossfade between the newest and the oldest loop. Default 100.

**Reset:** restart the chunk being recorded and both loops from their start.

**Clear:** silence both loops until new chunks are recorded, and restart like Reset.

**Dry/Wet:** 0 to 1 while On, equal power. 1 = only the scrubbed sound. Default 1.

**Mix Mode:** what you hear while Off. Thru (0) = the input passes; Aux (1) = silence. Default Thru.

## <a name="Abstraction"></a>What is an Abstraction?

An abstraction is a subpatcher that is saved as an external file, and can be used just like a standard Max object. As long as your abstraction can be found in the Max file path, you can type its name into a new object box and it will be loaded directly into your patch.  

By saving your logic in an abstraction, you can create modules that can be used in future work with little or no additional programming. This allows you to parlay your Max knowledge into more efficient work in the future, and will help you create programming systems that are modular and easier to maintain.

## <a name="Install"></a>How To Install

1. Make sure you have Max 9 installed in your computer. And, make sure you are using a Max patch that is inside of a folder.  

2. Copy br.scrub.1.1.maxpat and br.scrub.ui.1.1.maxpat into the same folder as the Max patch you are using (the .ui file uses the plain object).

3. For the version with dials, create a bpatcher object. Then, go inside of its inspector, select "choose" next to "Patcher File" and select br.scrub.ui.1.1.maxpat. Size the bpatcher to 352 x 96 to show all of the controls.

4. For the plain object, create an object with its name (br.scrub.1.1, do not include brackets) and control it through its inlets (see below).

## <a name="Use"></a>How To Use

Every control has its own inlet, in the same order on both files. On the .ui file, sending a value to an inlet moves its on-screen control too, so the display always matches the sound (Rate takes the real rate, not the dial position). On the plain object, the Float inlets also take signals. Values outside a control's range are limited to that range. Hover over an inlet or outlet in Max to see its range and default.

| Inlet | Control | Type | Range | Default |
|---|---|---|---|---|
| 1 | Left In | Signal |  |  |
| 2 | Right In | Signal |  |  |
| 3 | On | Int | 0 / 1 | 1 |
| 4 | Rate | Float | -500 - 500 | 1 |
| 5 | Feedback | Float | 0 - 1 | 0 |
| 6 | Source | Int | 0 Input / 1 Output | 0 |
| 7 | LP | Float | 100 - 20000 Hz (20000 off) | 20000 |
| 8 | Delay | Float | 10 - 3000 ms | 3000 |
| 9 | Ramp | Float | 10 - 1500 ms | 100 |
| 10 | Overlap | Float | 10 - 1500 ms | 100 |
| 11 | Reset | Bang |  |  |
| 12 | Clear | Bang |  |  |
| 13 | Dry/Wet | Float | 0 - 1 (1 only the scrub) | 1 |
| 14 | Mix Mode | Int | 0 Thru / 1 Aux | 0 |

| Outlet | Plain object | .ui file | Type |
|---|---|---|---|
| 1 | Left Out | Left Out | Signal |
| 2 | Right Out | Right Out | Signal |
| 3 |  | State: the settings as named messages, see [State outlet](#State) | Message |

**Ideas:**
- Backwards echoes: Rate -1, Feedback 0.9, Source Input, Delay 50 to 500.
- Growl: Rate -15, Feedback 0.8, Source Output, Delay 200.
- Whine: Rate -500 on 50 ms chunks (try it at 44.1 and 48 kHz: different pitch).
- Tame a spiral: Source Output with high Feedback, then bring LP down to 1000 - 3000.
- Slow shimmer: Rate 0.25, Feedback 0.6, short chunks.
- Long wash: Rate -2, Feedback 0.95, Delay 2000, Ramp and Overlap 500.
- Modulate: a slow [cycle~] into the plain object's Rate inlet (it takes signals) sweeps through 0 and back.

## <a name="State"></a>State outlet

The State outlet of the .ui file (outlet 3) sends the current settings as named messages the moment they change, for example `rate -15.`, `lp 2000.`, `source 1`. Use it to keep a display, Mira or another patch in sync. Pick them out by name with [route on rate feedback source lp delay ramp overlap drywet mode], not by position, so your patch keeps working if a later version adds controls. Repeats are filtered out. Reset and Clear are actions, not settings, so they are not in State.

| Message | Type | Range |
|---|---|---|
| on | Int | 0 / 1 |
| rate | Float | -500 to 500 |
| feedback | Float | 0 to 1 |
| source | Int | 0 Input / 1 Output |
| lp | Float | 100 to 20000 Hz |
| delay | Float | 10 to 3000 ms |
| ramp | Float | 10 to 1500 ms |
| overlap | Float | 10 to 1500 ms |
| drywet | Float | 0 to 1 |
| mode | Int | 0 Thru / 1 Aux |

Each message carries the same value its inlet takes (rate is the real rate), so a State message can go straight back into an inlet. The plain object has no State outlet: whatever drives it already knows the values.

## <a name="Example"></a>Example Patch

Open _br.scrub.example.1.1.maxpat (keep it in the same folder as both abstraction files). Pick a source in the menu: drum loop, Anton (both ship with Max), a drone, or your mic. It starts Off. Both outputs start muted at -70 dB: turn on the audio, then raise one slider slowly.

- **A, the version with dials:** click a recipe (it sets Rate, Feedback, Source, LP, Delay, Ramp and Overlap through A's inlets): grainy backwards, backwards smear, growl, whine, slow shimmer, long wash, and back to the defaults.
- **B, the plain object:** a slow sine sweeps Rate between -2 and 2 (through 0, so it stops and turns around), with Feedback 0.6 on 600 ms chunks.
- **p "State outlet":** move A's controls and watch each value come out by name through [route].

## <a name="Credits"></a>Credits

Based on scrubf~ (and scrub~) from PeRColate by Dan Trueman and R. Luke DuBois: the three-buffer scrubbing scheme and the two feedback sources. br.scrub is not a port: it was rebuilt from scratch in gen~ from how those objects work. Added by Brian Riordan: gen~ engine, stereo, sample-rate-independent lengths, rates to +-500 with a curved dial, soft-clipped feedback, LP, click-free Reset and Clear, On/Off with Mix Mode, Dry/Wet, the UI, RNBO and Max for Live versions.
