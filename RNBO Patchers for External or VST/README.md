# Max/MSP RNBO Patch for External or VST Creation: br.scrub.rnbo.1.1  

By Brian Riordan  
guaguanco127 [at] gmail [dot] com  
brianriordanmusic [at] gmail [dot] com  
[https://www.brianriordanmusic.com/](https://www.brianriordanmusic.com/)

Repository for br.scrub.1.1, with all related files, can be found here: [https://github.com/guaguanco127/br.scrub](https://github.com/guaguanco127/br.scrub)  
Additional programs can be found here: [https://github.com/guaguanco127/br.max](https://github.com/guaguanco127/br.max)

These files were created with Max 9 and RNBO.

## Table of Contents

[What's New in 1.1](#whats-new-in-11)  
[About](#About)  
[What is an External for Max/MSP?](#External)  
[What is a VST or AU Audio Plugin?](#VST)  
[How To Export as a Max/MSP External](#Export)  
[How To Export as a VST or AU Audio Plugin](#ExportVST)  

## What's New in 1.1

- **No silence when you turn it On.** br.scrub used to stop recording while Off, so after turning it On you heard nothing for a whole Delay time (3 seconds with Delay 3000) while it recorded its first chunk. It now keeps recording your input in the background while Off, so On plays the last Delay ms of audio straight away, the way a delay line does. While Off it still skips the scrubbing itself, so it stays light on CPU.
- **On/Off with Feedback stays click-free.** The feedback now fades in and out with On/Off, so switching in the middle of a chunk can't leave a step in the recording that clicks later.
- **Reset and Clear while Off** happen at once. After a Clear it stays silent until a new chunk has been recorded, the same as when On.
- **One version number.** Every file in this repository is now 1.1.

## <a name="About"></a>About

A stereo delay-line scrubber: three buffers take turns, one records the newest Delay ms while the other two loop at Rate (-500 to 500: backwards, frozen, or so fast it buzzes). Feedback records old audio into each new chunk (Source Input = echoes, Output = a spiral), and LP darkens the scrubbed sound and the feedback. Click-free, works at any sample rate.

Inside [rnbo~], the twelve params (On, Rate, Feedback, Source, LP, Delay, Ramp, Overlap, Reset, Clear, DryWet, MixMode) are the plugin parameters, with the same ranges as the Max version; Rate is linear here (the curved dial only exists in the Max .ui and the Max for Live device). Inlets 3 to 14 set the same controls (inlets 11 and 12 take a bang for Reset and Clear), so the external has the same fourteen inlets as the abstraction. The gen~ code inside is the same as br.scrub.1.1.

**On:** off / on. Default on.  
**Rate:** -500 to 500. Default 1.  
**Feedback:** 0 to 1. Default 0.  
**Source:** Input / Output. Default Input.  
**LP:** 100 to 20000 Hz, 20000 = off. Default 20000.  
**Delay:** 10 to 3000 ms. Default 3000.  
**Ramp:** 10 to 1500 ms. Default 100.  
**Overlap:** 10 to 1500 ms. Default 100.  
**Reset / Clear:** each change from off to on fires once; set it back to off before the next.  
**DryWet:** 0 to 1, 1 = only the scrub. Default 1.  
**MixMode:** Thru / Aux, what you hear while Off: the input, or silence. Default Thru.  

Outlets: Left and Right. There is no State output: whatever drives the external or plugin already knows the values, and in a DAW they are normal plugin parameters.

## <a name="External"></a>What is an External for Max/MSP?

An external is a type of object that does not come with your Max/MSP library. Unlike the typical objects that you can call on all versions of Max/MSP, an external must be installed on the user's computer a specific way.

## <a name="VST"></a>What is a VST or AU Audio Plugin?

A VST is a third party audio plugin generally run within a digital audio workstation (DAW). A VST is cross platform for both Windows and Mac. An AU works the same way but is Mac only.

## <a name="Export"></a>How To Export as a Max/MSP External

1. Make sure Max 9 is installed on your computer, and that you have an RNBO license.

2. Open br.scrub.rnbo.1.1.maxpat. Drop a sample of your own onto the [playlist~] and start it to hear it.

3. Double-click the [rnbo~] object while the patch is locked.

4. Click "Show Export Sidebar" on the right-hand side.

5. Select "Max External Export".

6. Name the object br.scrub.1.1~ and export.

**Keep the ~ at the end of the name.** Without it, the external has exactly the same name as the abstraction br.scrub.1.1, and Max loads whichever one it finds first, so you can't be sure which one you're using. The ~ also follows the Max convention for objects that process audio. Any other name is fine as long as it isn't the name of an abstraction you also use.

7. Copy the exported .mxo (Mac) or .mxe64 (Windows) into a folder on Max's search path, for example Documents/Max 9/Externals, and add that folder in Options > File Preferences if it isn't listed. Then create an object called br.scrub.1.1~ in any patch. It has the same inlets as the abstraction, except that the controls take numbers only.

## <a name="ExportVST"></a>How To Export as a VST or AU Audio Plugin

**Please note that you can only use an audio plugin on the same computer that you created it with RNBO. Sending an audio plugin to another computer will not work and be flagged as an unrecognized developer**

1. Make sure Max 9 is installed on your computer, and that you have an RNBO license.

2. Open br.scrub.rnbo.1.1.maxpat.

3. Double-click the [rnbo~] object while the patch is locked.

4. Select "Audio Plugin Export".

5. Choose VST3 or AU and the platform, name your plugin, and export. The parameters show up in your DAW for automation.

## <a name="Credits"></a>Credits

Based on scrubf~ (and scrub~) from PeRColate by Dan Trueman and R. Luke DuBois: the three-buffer scrubbing scheme and the two feedback sources. br.scrub is not a port: it was rebuilt from scratch in gen~ from how those objects work. Added by Brian Riordan: gen~ engine, stereo, sample-rate-independent lengths, rates to +-500 with a curved dial, soft-clipped feedback, LP, click-free Reset and Clear, On/Off with Mix Mode, Dry/Wet, the UI, RNBO and Max for Live versions.
