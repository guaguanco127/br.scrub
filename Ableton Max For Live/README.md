# Ableton Max for Live device: br.scrub.1.1  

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
[What is a Max for Live Device?](#M4L)  
[How To Install](#Install)  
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

A compact stereo audio effect: twelve controls, all Live parameters, so you can automate them or map them to a controller (Reset and Clear are good candidates for buttons or pads). Two parameter banks: **Scrub** = Rate, Feedback, Source, LP, Delay, Ramp, Overlap, Dry/Wet; **Switches** = On, Mix Mode, Reset, Clear. There is no output gain: use Live's mixer. In Live's automation lane, Rate shows the dial position (-1 to 1); the number under the dial shows the real rate. Hover over a control to read what it does in Live's Info View.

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

## <a name="M4L"></a>What Is a Max For Live Device?

Max For Live brings the power and flexibility of Max to Ableton Live. Max For Live gives you access to hundreds of exclusive custom plug-ins (Live Devices) as well as the tools to build your own. These can be MIDI and audio effects, audio and video synthesizers, 3D Jitter visuals, as well as tools that interact with the Live application itself, via the Live API.

## <a name="Install"></a>How To Install

1. Make sure you have Ableton Live Suite installed on your computer, and that Live is closed while installing.

2. For Mac:  
Go to your user folder  
Then Music > Ableton > User Library > Presets > Audio Effects > Max Audio Effect  
Copy br.scrub.1.1.amxd into that folder (the device is frozen: it is the only file you need)

3. For Windows: \Users\[username]\Documents\Ableton\User Library\Presets\Audio Effects\Max Audio Effect  

4. Open Ableton Live. On the left-hand side, look for Max for Live > Max Audio Effect and then the name of this device.

5. Either double-click the device, or drag it onto the track where you want it.

## <a name="Credits"></a>Credits

Based on scrubf~ (and scrub~) from PeRColate by Dan Trueman and R. Luke DuBois: the three-buffer scrubbing scheme and the two feedback sources. br.scrub is not a port: it was rebuilt from scratch in gen~ from how those objects work. Added by Brian Riordan: gen~ engine, stereo, sample-rate-independent lengths, rates to +-500 with a curved dial, soft-clipped feedback, LP, click-free Reset and Clear, On/Off with Mix Mode, Dry/Wet, the UI, RNBO and Max for Live versions.
