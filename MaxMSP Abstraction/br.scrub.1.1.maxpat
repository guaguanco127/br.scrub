{
    "patcher": {
        "fileversion": 1,
        "appversion": {
            "major": 9,
            "minor": 0,
            "revision": 0,
            "architecture": "x64",
            "modernui": 1
        },
        "classnamespace": "box",
        "rect": [
            85.0,
            104.0,
            1100.0,
            380.0
        ],
        "bglocked": 0,
        "openinpresentation": 0,
        "default_fontsize": 12.0,
        "default_fontface": 0,
        "default_fontname": "Arial",
        "gridonopen": 1,
        "gridsize": [
            15.0,
            15.0
        ],
        "gridsnaponopen": 1,
        "objectsnaponopen": 1,
        "statusbarvisible": 2,
        "toolbarvisible": 1,
        "lefttoolbarpinned": 0,
        "toptoolbarpinned": 0,
        "righttoolbarpinned": 0,
        "bottomtoolbarpinned": 0,
        "toolbars_unpinned_last_save": 0,
        "tallnewobj": 0,
        "boxanimatetime": 200,
        "enablehscroll": 1,
        "enablevscroll": 1,
        "devicewidth": 0.0,
        "description": "br.scrub.1.1 -- Created by Brian Riordan, guaguanco127@gmail.com -- https://github.com/guaguanco127/",
        "digest": "",
        "tags": "",
        "style": "",
        "subpatcher_template": "",
        "assistshowspatchername": 0,
        "boxes": [
            {
                "box": {
                    "maxclass": "comment",
                    "id": "obj-signature",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "outlettype": [],
                    "patching_rect": [
                        1080.0,
                        15.0,
                        400.0,
                        33.0
                    ],
                    "text": "br.scrub.1.1 -- Created by Brian Riordan, guaguanco127@gmail.com -- https://github.com/guaguanco127/",
                    "fontname": "Arial",
                    "fontsize": 12.0
                }
            },
            {
                "box": {
                    "maxclass": "inlet",
                    "id": "obj-1",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        15,
                        15,
                        30.0,
                        30.0
                    ],
                    "comment": "Left In (Signal)"
                }
            },
            {
                "box": {
                    "maxclass": "inlet",
                    "id": "obj-2",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        90,
                        15,
                        30.0,
                        30.0
                    ],
                    "comment": "Right In (Signal)"
                }
            },
            {
                "box": {
                    "maxclass": "inlet",
                    "id": "obj-3",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        165,
                        15,
                        30.0,
                        30.0
                    ],
                    "comment": "On (Int) 1 = on, 0 = off: fades out over 20 ms, then stops reading but keeps recording, so turning on plays the last Delay ms at once. Default 1"
                }
            },
            {
                "box": {
                    "maxclass": "inlet",
                    "id": "obj-4",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        240,
                        15,
                        30.0,
                        30.0
                    ],
                    "comment": "Rate (Signal/Float) -500 - 500. Scrub speed: 1 = normal, 0.5 = half speed, negative = backwards, 0 = stopped. High rates buzz like an oscillator made from your input. Glides over 20 ms. Default 1"
                }
            },
            {
                "box": {
                    "maxclass": "inlet",
                    "id": "obj-5",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        315,
                        15,
                        30.0,
                        30.0
                    ],
                    "comment": "Feedback (Signal/Float) 0 - 1. How much old audio is recorded again into each new chunk. Soft-clipped, so even 1 cannot run away (but it gets loud). Default 0"
                }
            },
            {
                "box": {
                    "maxclass": "inlet",
                    "id": "obj-6",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        390,
                        15,
                        30.0,
                        30.0
                    ],
                    "comment": "Source (Int) what is fed back: 0 = Input (the raw old recording, returns two chunks later like an echo), 1 = Output (the scrubbed sound, speed changes pile up). Default 0"
                }
            },
            {
                "box": {
                    "maxclass": "inlet",
                    "id": "obj-7",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        465,
                        15,
                        30.0,
                        30.0
                    ],
                    "comment": "LP (Signal/Float) 100 - 20000 Hz. Low-pass on the scrubbed sound and on what is fed back (the dry input is never filtered): darker right away, and each pass gets darker, which tames the Output spiral. 20000 = off. Glides in octaves over 30 ms. Default 20000"
                }
            },
            {
                "box": {
                    "maxclass": "inlet",
                    "id": "obj-8",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        540,
                        15,
                        30.0,
                        30.0
                    ],
                    "comment": "Delay (Signal/Float) 10 - 3000 ms. Chunk length: how much is recorded before the loops rotate. Takes effect at the next chunk. Default 3000"
                }
            },
            {
                "box": {
                    "maxclass": "inlet",
                    "id": "obj-9",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        615,
                        15,
                        30.0,
                        30.0
                    ],
                    "comment": "Ramp (Signal/Float) 10 - 1500 ms. Fade at both edges of each recorded chunk (max half the chunk). Short = punchier, more audible loop point. Next chunk. Default 100"
                }
            },
            {
                "box": {
                    "maxclass": "inlet",
                    "id": "obj-10",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        690,
                        15,
                        30.0,
                        30.0
                    ],
                    "comment": "Overlap (Signal/Float) 10 - 1500 ms. Crossfade between the newest and the oldest loop when they rotate (max half the chunk). Next chunk. Default 100"
                }
            },
            {
                "box": {
                    "maxclass": "inlet",
                    "id": "obj-11",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        765,
                        15,
                        30.0,
                        30.0
                    ],
                    "comment": "Reset (Bang) restart the chunk being recorded and both loops from their start (ducks 10 ms, no click)"
                }
            },
            {
                "box": {
                    "maxclass": "inlet",
                    "id": "obj-12",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        840,
                        15,
                        30.0,
                        30.0
                    ],
                    "comment": "Clear (Bang) silence both loops until new chunks are recorded, and restart like Reset"
                }
            },
            {
                "box": {
                    "maxclass": "inlet",
                    "id": "obj-13",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        915,
                        15,
                        30.0,
                        30.0
                    ],
                    "comment": "Dry/Wet (Signal/Float) 0 - 1 while On, equal power. 1 = only the scrubbed sound. Default 1"
                }
            },
            {
                "box": {
                    "maxclass": "inlet",
                    "id": "obj-14",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        990,
                        15,
                        30.0,
                        30.0
                    ],
                    "comment": "Mix Mode (Int) what you hear while Off: 0 = Thru (the input passes), 1 = Aux (silence). Default 0"
                }
            },
            {
                "box": {
                    "maxclass": "newobj",
                    "id": "obj-15",
                    "numinlets": 14,
                    "numoutlets": 2,
                    "outlettype": [
                        "signal",
                        "signal"
                    ],
                    "patching_rect": [
                        15.0,
                        190.0,
                        1010.0,
                        22.0
                    ],
                    "text": "gen~ @title br.scrub.1.1",
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 0,
                            "revision": 0,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "dsp.gen",
                        "rect": [
                            100.0,
                            100.0,
                            1400.0,
                            900.0
                        ],
                        "bglocked": 0,
                        "openinpresentation": 0,
                        "default_fontsize": 12.0,
                        "default_fontface": 0,
                        "default_fontname": "Arial",
                        "gridonopen": 1,
                        "gridsize": [
                            15.0,
                            15.0
                        ],
                        "gridsnaponopen": 1,
                        "objectsnaponopen": 1,
                        "statusbarvisible": 2,
                        "toolbarvisible": 1,
                        "lefttoolbarpinned": 0,
                        "toptoolbarpinned": 0,
                        "righttoolbarpinned": 0,
                        "bottomtoolbarpinned": 0,
                        "toolbars_unpinned_last_save": 0,
                        "tallnewobj": 0,
                        "boxanimatetime": 200,
                        "enablehscroll": 1,
                        "enablevscroll": 1,
                        "devicewidth": 0.0,
                        "description": "",
                        "digest": "",
                        "tags": "",
                        "style": "",
                        "subpatcher_template": "",
                        "assistshowspatchername": 0,
                        "boxes": [
                            {
                                "box": {
                                    "maxclass": "newobj",
                                    "id": "obj-1",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        20.0,
                                        20.0,
                                        141.0,
                                        22.0
                                    ],
                                    "text": "in 1 @comment audio L",
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "maxclass": "newobj",
                                    "id": "obj-2",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        176.0,
                                        20.0,
                                        143.0,
                                        22.0
                                    ],
                                    "text": "in 2 @comment audio R",
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "maxclass": "newobj",
                                    "id": "obj-3",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        334.0,
                                        20.0,
                                        200.0,
                                        35.0
                                    ],
                                    "text": "in 3 @comment on @default 1 @min 0 @max 1",
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "linecount": 2
                                }
                            },
                            {
                                "box": {
                                    "maxclass": "newobj",
                                    "id": "obj-4",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        549.0,
                                        20.0,
                                        200.0,
                                        35.0
                                    ],
                                    "text": "in 4 @comment rate @default 1 @min -500 @max 500",
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "linecount": 2
                                }
                            },
                            {
                                "box": {
                                    "maxclass": "newobj",
                                    "id": "obj-5",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        764.0,
                                        20.0,
                                        200.0,
                                        35.0
                                    ],
                                    "text": "in 5 @comment feedback @default 0 @min 0 @max 1",
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "linecount": 2
                                }
                            },
                            {
                                "box": {
                                    "maxclass": "newobj",
                                    "id": "obj-6",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        979.0,
                                        20.0,
                                        200.0,
                                        49.0
                                    ],
                                    "text": "in 6 @comment feedback source 0 input 1 output @default 0 @min 0 @max 1",
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "linecount": 3
                                }
                            },
                            {
                                "box": {
                                    "maxclass": "newobj",
                                    "id": "obj-7",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        470.2692307692308,
                                        157.0,
                                        200.0,
                                        49.0
                                    ],
                                    "text": "in 7 @comment lp hz (20000 = off) @default 20000 @min 100 @max 20000",
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "linecount": 3
                                }
                            },
                            {
                                "box": {
                                    "maxclass": "newobj",
                                    "id": "obj-8",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        685.2692307692307,
                                        157.0,
                                        200.0,
                                        49.0
                                    ],
                                    "text": "in 8 @comment delay ms @default 3000 @min 10 @max 3000",
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "linecount": 3
                                }
                            },
                            {
                                "box": {
                                    "maxclass": "newobj",
                                    "id": "obj-9",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        900.2692307692307,
                                        157.0,
                                        200.0,
                                        35.0
                                    ],
                                    "text": "in 9 @comment ramp ms @default 100 @min 10 @max 1500",
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "linecount": 2
                                }
                            },
                            {
                                "box": {
                                    "maxclass": "newobj",
                                    "id": "obj-10",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        1115.2692307692307,
                                        157.0,
                                        200.0,
                                        49.0
                                    ],
                                    "text": "in 10 @comment overlap ms @default 100 @min 10 @max 1500",
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "linecount": 3
                                }
                            },
                            {
                                "box": {
                                    "maxclass": "newobj",
                                    "id": "obj-11",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        802.8846153846154,
                                        282.0,
                                        130.52884615384616,
                                        62.0
                                    ],
                                    "text": "in 11 @comment reset count (any change = reset) @default 0",
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "linecount": 4
                                }
                            },
                            {
                                "box": {
                                    "maxclass": "newobj",
                                    "id": "obj-12",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        948.4134615384615,
                                        282.0,
                                        130.52884615384616,
                                        62.0
                                    ],
                                    "text": "in 12 @comment clear count (any change = clear) @default 0",
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "linecount": 4
                                }
                            },
                            {
                                "box": {
                                    "maxclass": "newobj",
                                    "id": "obj-13",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        1093.9423076923076,
                                        282.0,
                                        130.52884615384616,
                                        49.0
                                    ],
                                    "text": "in 13 @comment dry/wet @default 1 @min 0 @max 1",
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "linecount": 3
                                }
                            },
                            {
                                "box": {
                                    "maxclass": "newobj",
                                    "id": "obj-14",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        1239.4711538461538,
                                        282.0,
                                        130.52884615384616,
                                        62.0
                                    ],
                                    "text": "in 14 @comment mix mode 0 thru 1 aux @default 0 @min 0 @max 1",
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "linecount": 4
                                }
                            },
                            {
                                "box": {
                                    "maxclass": "codebox",
                                    "id": "obj-15",
                                    "numinlets": 14,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        20.0,
                                        420.0,
                                        1100.0,
                                        640.0
                                    ],
                                    "parameter_enable": 0,
                                    "code": "// br.scrub.1.1 -- stereo delay-line scrubber with feedback\n// Technique: scrubf~ from PeRColate (Dan Trueman + R. Luke DuBois). Rebuilt from scratch in gen~.\n// THREE buffers take turns. One RECORDS the newest Delay ms of input; the other two LOOP what they recorded\n// at Rate (1 = normal, 0.5 = half speed, negative = backwards, 0 = stopped). Every Delay ms they rotate:\n// the one that just finished recording becomes the newest loop, the oldest loop is recorded over.\n// Why no clicks: each recorded chunk fades in and out at its own edges (Ramp ms), so when a loop wraps\n// around it wraps through silence. That makes a soft dip once per chunk -- part of the sound.\n// Two loops are always heard: the newest fades in over Overlap ms at the start of a cycle, the older one\n// fades out over the last Overlap ms. So every chunk plays for two cycles.\n// A new loop starts at the same spot as the loop already playing, so the two stay in step.\n// High Rate turns it into a buzzing oscillator made from your input: pitch is about |Rate| x 1000 / Delay Hz.\n// Read without anti-aliasing (gritty on purpose).\n// Feedback adds old audio back into the chunk being recorded. Source Input = the raw old recording at the\n// same spot (it comes back two chunks later, like an echo); Source Output = the scrubbed sound of the\n// oldest loop (pitch and speed changes pile up on every pass). The feedback goes through tanh, so even\n// Feedback 1 can't run away.\n// LP is a low-pass on the scrubbed sound you hear AND on what is fed back (the dry input is never filtered): it\n// darkens the scrub right away, and each pass gets darker, which tames the Output spiral. 12 dB/oct TPT state-variable filter (from br.stutter's st.filter), cutoff glides in\n// octaves over 30 ms. Between 16 and 20 kHz it fades out to fully bypassed, so at 20000 nothing is filtered.\n// Delay, Ramp and Overlap take effect at the next chunk (so a chunk never changes shape halfway).\n// Reset restarts the chunk being recorded and both loops from their start; Clear also silences both\n// loops until new chunks are recorded. Both duck the sound for 10 ms around the jump, so no click.\n// On 0 = Off: it fades out, then stops READING (the heavy part) but keeps RECORDING the input in the background\n// (plain input, no feedback, little CPU) and keeps rotating the buffers, like a delay line keeps writing. So On\n// plays the last Delay ms straight away -- no Delay-length silence. Reset / Clear pressed while Off happen at once.\n// Mix Mode: Thru = the input passes while Off, Aux = silent while Off.\n// in1 / in2 audio L / R, in3 on 0/1, in4 rate -500..500, in5 feedback 0..1, in6 source 0 Input / 1 Output,\n// in7 lp Hz 100..20000 (20000 = off), in8 delay ms 10..3000, in9 ramp ms 10..1500, in10 overlap ms 10..1500,\n// in11 reset (any change = reset), in12 clear (any change = clear), in13 dry/wet 0..1, in14 mix mode 0 Thru / 1 Aux\n// out1 / out2 audio L / R\n\nData ring(576004, 6);   // 3 s at 192 kHz per buffer. channels 0/1 = buffer 0 L/R, 2/3 = buffer 1, 4/5 = buffer 2\nHistory h0(0);          // read position of each buffer's loop (samples)\nHistory h1(0);\nHistory h2(0);\nHistory hl0(2);         // length of each buffer's chunk (samples)\nHistory hl1(2);\nHistory hl2(2);\nHistory hc0(0);         // 1 = buffer was cleared and holds nothing to hear\nHistory hc1(0);\nHistory hc2(0);\nHistory hrp(0);         // record point inside the chunk being recorded\nHistory hwb(0);         // which buffer is recording (0, 1, 2)\nHistory hrl(2);         // this cycle: chunk length\nHistory hre(1);         // this cycle: record ramp (samples)\nHistory hov(1);         // this cycle: overlap (samples)\nHistory hog(1);         // On fade 0..1\nHistory hpaused(0);\nHistory hdk(1);         // duck for Reset / Clear 0..1\nHistory hpend(0);       // 0 = nothing, 1 = reset waiting, 2 = clear waiting\nHistory prevrst(0);\nHistory prevclr(0);\nHistory sp_s(1);\nHistory sp2_s(1);\nHistory fb_s(0);\nHistory src_s(0);\nHistory dw_s(1);\nHistory md_s(0);\nHistory lp_s(14.2877);  // LP cutoff, smoothed in octaves (log2 Hz; 14.2877 = 20000 Hz)\nHistory lpf_c(-1);      // cutoff the coefficients below were made for\nHistory lpg_c(0);\nHistory z1l(0);         // filter state L / R\nHistory z2l(0);\nHistory z1r(0);\nHistory z2r(0);\nHistory w1l(0);         // wet filter state L / R\nHistory w2l(0);\nHistory w1r(0);\nHistory w2r(0);\nHistory init(0);\n\nNB = 576004;\nc10 = 1 - exp(-1 / max(1, mstosamps(10)));\nc20 = 1 - exp(-1 / max(1, mstosamps(20)));\nc30 = 1 - exp(-1 / max(1, mstosamps(30)));\nostep = 1 / max(1, mstosamps(20));\ndstep = 1 / max(1, mstosamps(10));\n\n// read every History into a local first; they are written back at the very end\np0 = h0;\np1 = h1;\np2 = h2;\nl0 = hl0;\nl1 = hl1;\nl2 = hl2;\nk0 = hc0;\nk1 = hc1;\nk2 = hc2;\nrp = hrp;\nwb = hwb;\nrl = hrl;\nre = hre;\nov = hov;\nog = hog;\npz = hpaused;\ndk = hdk;\npd = hpend;\npr = prevrst;\npc = prevclr;\nsp = sp_s;\nsp2 = sp2_s;\nfb = fb_s;\nsc = src_s;\ndw = dw_s;\nmd = md_s;\nls = lp_s;\nfcl = lpf_c;\ngl = lpg_c;\ns1l = z1l;\ns2l = z2l;\ns1r = z1r;\ns2r = z2r;\nq1l = w1l;\nq2l = w2l;\nq1r = w1r;\nq2r = w2r;\n\n// this cycle's lengths, read from the inlets (used at a chunk start and on Reset)\ndreq = clip(mstosamps(clip(in8, 10, 3000)), 2, NB - 4);\nrreq = mstosamps(clip(in9, 10, 1500));\noreq = mstosamps(clip(in10, 10, 1500));\n\non = in3 > 0.5;\nif (init < 0.5) {\n\t// first sample: start the smoothed values at their targets, ignore whatever counts are waiting\n\tsp = clip(in4, -500, 500);\n\tsp2 = sp;\n\tfb = clip(in5, 0, 1);\n\tsc = clip(in6, 0, 1);\n\tdw = clip(in13, 0, 1);\n\tmd = clip(in14, 0, 1);\n\tls = log2(clip(in7, 100, 20000));\n\tpr = in11;\n\tpc = in12;\n\tog = on;\n\tpz = 1 - on;\n\trl = dreq;\n\tre = max(1, min(rreq, 0.5 * rl));\n\tov = max(1, min(oreq, 0.5 * rl));\n\tl0 = rl;\n\tl1 = rl;\n\tl2 = rl;\n}\n\nx1 = fixnan(in1);\nx2 = fixnan(in2);\n// Rate goes through two smoothers, so speed changes glide (one smoother alone still ticks on a pure tone)\nsp = sp + c20 * (clip(in4, -500, 500) - sp);\nsp2 = sp2 + c20 * (sp - sp2);\nfb = fb + c10 * (clip(in5, 0, 1) - fb);\nsc = sc + c20 * (clip(in6, 0, 1) - sc);\ndw = dw + c10 * (clip(in13, 0, 1) - dw);\nmd = md + c20 * (clip(in14, 0, 1) - md);\nls = ls + c30 * (log2(clip(in7, 100, 20000)) - ls);   // glide in octaves\n\n// --- events: Reset / Clear (any change of the count). Clear wins over Reset ---\nif (abs(in11 - pr) > 0.0001 && pd < 1.5) {\n\tpd = 1;\n}\nif (abs(in12 - pc) > 0.0001) {\n\tpd = 2;\n}\npr = in11;\npc = in12;\n\n// --- On / Off: fade over 20 ms; once silent, pause the reading (recording carries on, see the end) ---\ndoreset = 0;\nif (on > 0.5) {\n\tif (pz > 0.5) {\n\t\tpz = 0;   // waking up: no restart -- the chunks recorded while Off are fresh, so they play at once\n\t}\n\tog = min(og + ostep, 1);\n} else {\n\tog = max(og - ostep, 0);\n\tif (og <= 0) {\n\t\tpz = 1;\n\t}\n}\n\nwetl = 0;\nwetr = 0;\n// everything used inside the block below starts at 0 (GenExpr wants variables set before an if block)\nnb = 0;\nob = 0;\npn = 0;\nlnew = 0;\nkn = 0;\ncn = 0;\ni0 = 0;\nfr = 0;\ni1 = 0;\ny0 = 0;\ny1 = 0;\nnl = 0;\nnr = 0;\npo = 0;\nlold = 0;\nko = 0;\nco = 0;\nol = 0;\norr = 0;\ntail = 0;\natt = 0;\ndec = 0;\ndku = 0;\nri = 0;\nfil = 0;\nfir = 0;\nfl = 0;\nfr2 = 0;\nenv = 0;\ncw = 0;\nfc = 0;\na1 = 0;\na2 = 0;\na3 = 0;\nv1 = 0;\nv2 = 0;\nv3 = 0;\nlpl = 0;\nlpr = 0;\nbyp = 0;\nif (pz < 0.5) {\n\t// duck around Reset / Clear: down 10 ms, jump, up 10 ms\n\tif (pd > 0.5) {\n\t\tdk = max(dk - dstep, 0);\n\t\tif (dk <= 0) {\n\t\t\tif (pd > 1.5) {\n\t\t\t\t// Clear: the two loops have nothing to hear until they are recorded again\n\t\t\t\tk0 = wb == 0 ? 0 : 1;\n\t\t\t\tk1 = wb == 1 ? 0 : 1;\n\t\t\t\tk2 = wb == 2 ? 0 : 1;\n\t\t\t}\n\t\t\tdoreset = 1;\n\t\t\tpd = 0;\n\t\t}\n\t} else {\n\t\tdk = min(dk + dstep, 1);\n\t}\n\tif (doreset > 0.5) {\n\t\t// restart the chunk being recorded (same buffer, no rotation, so no half-recorded chunk is ever heard)\n\t\t// and both loops from their start\n\t\trp = 0;\n\t\trl = dreq;\n\t\tre = max(1, min(rreq, 0.5 * rl));\n\t\tov = max(1, min(oreq, 0.5 * rl));\n\t\tp0 = 0;\n\t\tp1 = 0;\n\t\tp2 = 0;\n\t}\n\n\t// newest loop (fades in) = the buffer recorded last cycle; oldest loop (fades out) = the one before\n\tnb = wb + 2;\n\tif (nb >= 3) {\n\t\tnb = nb - 3;\n\t}\n\tob = wb + 1;\n\tif (ob >= 3) {\n\t\tob = ob - 3;\n\t}\n\t// every loop moves at Rate and wraps inside its own chunk\n\tp0 = wrap(p0 + sp2, 0, l0);\n\tp1 = wrap(p1 + sp2, 0, l1);\n\tp2 = wrap(p2 + sp2, 0, l2);\n\t// the buffer being recorded follows the newest loop, so it starts in step when it is heard\n\tpn = nb == 0 ? p0 : (nb == 1 ? p1 : p2);\n\tif (wb == 0) {\n\t\tp0 = pn;\n\t\tl0 = rl;\n\t\tk0 = 0;\n\t} else if (wb == 1) {\n\t\tp1 = pn;\n\t\tl1 = rl;\n\t\tk1 = 0;\n\t} else {\n\t\tp2 = pn;\n\t\tl2 = rl;\n\t\tk2 = 0;\n\t}\n\n\t// read the newest loop (linear interpolation, wraps inside its chunk)\n\tlnew = nb == 0 ? l0 : (nb == 1 ? l1 : l2);\n\tkn = nb == 0 ? k0 : (nb == 1 ? k1 : k2);\n\tcn = nb * 2;\n\ti0 = floor(pn);\n\tfr = pn - i0;\n\ti1 = i0 + 1 >= lnew ? 0 : i0 + 1;\n\ty0 = peek(ring, i0, cn);\n\ty1 = peek(ring, i1, cn);\n\tnl = y0 + fr * (y1 - y0);\n\ty0 = peek(ring, i0, cn + 1);\n\ty1 = peek(ring, i1, cn + 1);\n\tnr = y0 + fr * (y1 - y0);\n\n\t// read the oldest loop\n\tpo = ob == 0 ? p0 : (ob == 1 ? p1 : p2);\n\tlold = ob == 0 ? l0 : (ob == 1 ? l1 : l2);\n\tko = ob == 0 ? k0 : (ob == 1 ? k1 : k2);\n\tco = ob * 2;\n\ti0 = floor(po);\n\tfr = po - i0;\n\ti1 = i0 + 1 >= lold ? 0 : i0 + 1;\n\ty0 = peek(ring, i0, co);\n\ty1 = peek(ring, i1, co);\n\tol = y0 + fr * (y1 - y0);\n\ty0 = peek(ring, i0, co + 1);\n\ty1 = peek(ring, i1, co + 1);\n\torr = y0 + fr * (y1 - y0);\n\n\t// cleared buffers hold old audio we must not hear (or feed back)\n\tnl = nl * (1 - kn);\n\tnr = nr * (1 - kn);\n\tol = ol * (1 - ko);\n\torr = orr * (1 - ko);\n\n\t// newest fades in over the first Overlap, oldest fades out over the last Overlap of this cycle\n\ttail = rl - rp;\n\tatt = rp < ov ? rp / ov : 1;\n\tdec = tail < ov ? tail / ov : 1;\n\tdku = dk * dk * (3 - 2 * dk);   // S-shaped duck\n\twetl = att * nl + dec * ol;\n\twetr = att * nr + dec * orr;\n\t// LP coefficients (shared by the wet and the feedback filter). tan() only when the cutoff moved\n\tfc = pow(2, ls);\n\tif (abs(fc - fcl) > 0.001) {\n\t\tgl = tan(pi * min(fc, samplerate * 0.45) / samplerate);\n\t\tfcl = fc;\n\t}\n\ta1 = 1 / (1 + gl * (gl + 1.41421356));\n\ta2 = gl * a1;\n\ta3 = gl * a2;\n\t// 16..20 kHz: S-shaped fade to unfiltered; from 19990 Hz up the filters are skipped entirely (exactly the dry scrub)\n\tbyp = clip((fc - 16000) / 3990, 0, 1);\n\tbyp = byp * byp * (3 - 2 * byp);\n\t// LP on what you hear: TPT state-variable low-pass, Q 0.707\n\tv3 = wetl - q2l;\n\tv1 = a1 * q1l + a2 * v3;\n\tv2 = q2l + a2 * q1l + a3 * v3;\n\tq1l = 2 * v1 - q1l;\n\tq2l = 2 * v2 - q2l;\n\tif (byp < 1) {\n\t\twetl = v2 + byp * (wetl - v2);\n\t}\n\tv3 = wetr - q2r;\n\tv1 = a1 * q1r + a2 * v3;\n\tv2 = q2r + a2 * q1r + a3 * v3;\n\tq1r = 2 * v1 - q1r;\n\tq2r = 2 * v2 - q2r;\n\tif (byp < 1) {\n\t\twetr = v2 + byp * (wetr - v2);\n\t}\n\twetl = wetl * dku;\n\twetr = wetr * dku;\n\n\t// feedback: Input = the oldest buffer's raw recording at the record point, Output = the oldest loop as heard\n\tri = wrap(rp, 0, lold);\n\tfil = peek(ring, ri, co);   // peek alone on its line: RNBO refuses peek() inside arithmetic\n\tfir = peek(ring, ri, co + 1);\n\tfil = fil * (1 - ko);\n\tfir = fir * (1 - ko);\n\tfl = fil + sc * (ol - fil);\n\tfr2 = fir + sc * (orr - fir);\n\t// LP on the feedback too (same cutoff, own state): each pass gets darker\n\tv3 = fl - s2l;\n\tv1 = a1 * s1l + a2 * v3;\n\tv2 = s2l + a2 * s1l + a3 * v3;\n\ts1l = 2 * v1 - s1l;\n\ts2l = 2 * v2 - s2l;\n\tlpl = v2;\n\tv3 = fr2 - s2r;\n\tv1 = a1 * s1r + a2 * v3;\n\tv2 = s2r + a2 * s1r + a3 * v3;\n\ts1r = 2 * v1 - s1r;\n\ts2r = 2 * v2 - s2r;\n\tlpr = v2;\n\tif (byp < 1) {\n\t\tfl = lpl + byp * (fl - lpl);\n\t\tfr2 = lpr + byp * (fr2 - lpr);\n\t}\n\t// record: the chunk fades in and out at its edges, so its loop wraps through silence\n\tenv = 1;\n\tif (rp < re) {\n\t\tenv = rp / re;\n\t} else if (tail < re) {\n\t\tenv = tail / re;\n\t}\n\tcw = wb * 2;\n\t// the feedback fades with On / Off (og), so switching mid-chunk never leaves a step in the recording\n\tpoke(ring, (x1 + fb * og * tanh(fl)) * env, rp, cw);\n\tpoke(ring, (x2 + fb * og * tanh(fr2)) * env, rp, cw + 1);\n\n\t// end of the chunk: rotate. This buffer becomes the newest loop; the oldest one is recorded over next\n\trp = rp + 1;\n\tif (rp >= rl) {\n\t\trp = 0;\n\t\twb = wb + 1;\n\t\tif (wb >= 3) {\n\t\t\twb = 0;\n\t\t}\n\t\trl = dreq;\n\t\tre = max(1, min(rreq, 0.5 * rl));\n\t\tov = max(1, min(oreq, 0.5 * rl));\n\t}\n} else {\n\t// Off (paused): reading, LP and feedback are skipped, but the input is still RECORDED and the buffers still\n\t// rotate every Delay ms. So when On comes back, the newest loop already holds the last Delay ms of input.\n\t// Reset / Clear pressed while Off: done at once (nothing is heard, so no duck needed)\n\tif (pd > 0.5) {\n\t\tif (pd > 1.5) {\n\t\t\tk0 = wb == 0 ? 0 : 1;\n\t\t\tk1 = wb == 1 ? 0 : 1;\n\t\t\tk2 = wb == 2 ? 0 : 1;\n\t\t}\n\t\trp = 0;\n\t\trl = dreq;\n\t\tre = max(1, min(rreq, 0.5 * rl));\n\t\tov = max(1, min(oreq, 0.5 * rl));\n\t\tp0 = 0;\n\t\tp1 = 0;\n\t\tp2 = 0;\n\t\tpd = 0;\n\t}\n\tdk = 1;\n\t// the chunk being recorded will be heard later: give it its length, mark it as holding real audio\n\tif (wb == 0) {\n\t\tl0 = rl;\n\t\tk0 = 0;\n\t} else if (wb == 1) {\n\t\tl1 = rl;\n\t\tk1 = 0;\n\t} else {\n\t\tl2 = rl;\n\t\tk2 = 0;\n\t}\n\t// the LP filters start from rest when On comes back\n\tq1l = 0;\n\tq2l = 0;\n\tq1r = 0;\n\tq2r = 0;\n\ts1l = 0;\n\ts2l = 0;\n\ts1r = 0;\n\ts2r = 0;\n\t// record with the same edge ramps as when On (plain input: no feedback while Off)\n\ttail = rl - rp;\n\tenv = 1;\n\tif (rp < re) {\n\t\tenv = rp / re;\n\t} else if (tail < re) {\n\t\tenv = tail / re;\n\t}\n\tcw = wb * 2;\n\tpoke(ring, x1 * env, rp, cw);\n\tpoke(ring, x2 * env, rp, cw + 1);\n\trp = rp + 1;\n\tif (rp >= rl) {\n\t\trp = 0;\n\t\twb = wb + 1;\n\t\tif (wb >= 3) {\n\t\t\twb = 0;\n\t\t}\n\t\trl = dreq;\n\t\tre = max(1, min(rreq, 0.5 * rl));\n\t\tov = max(1, min(oreq, 0.5 * rl));\n\t}\n}\n\n// --- output: equal-power Dry/Wet while On; while Off, Thru = input, Aux = silence ---\nou = og * og * (3 - 2 * og);\nhm = dw * halfpi;\ndg = (1 - md) * (1 - ou) + cos(hm) * ou;\nwg = sin(ou * halfpi) * sin(hm);\nout1 = x1 * dg + wetl * wg;\nout2 = x2 * dg + wetr * wg;\n\nh0 = p0;\nh1 = p1;\nh2 = p2;\nhl0 = l0;\nhl1 = l1;\nhl2 = l2;\nhc0 = k0;\nhc1 = k1;\nhc2 = k2;\nhrp = rp;\nhwb = wb;\nhrl = rl;\nhre = re;\nhov = ov;\nhog = og;\nhpaused = pz;\nhdk = dk;\nhpend = pd;\nprevrst = pr;\nprevclr = pc;\nsp_s = sp;\nsp2_s = sp2;\nfb_s = fb;\nsrc_s = sc;\ndw_s = dw;\nmd_s = md;\nlp_s = ls;\nlpf_c = fcl;\nlpg_c = gl;\nz1l = s1l;\nz2l = s2l;\nz1r = s1r;\nz2r = s2r;\nw1l = q1l;\nw2l = q2l;\nw1r = q1r;\nw2r = q2r;\ninit = 1;\n",
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "maxclass": "newobj",
                                    "id": "obj-16",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "outlettype": [],
                                    "patching_rect": [
                                        20.0,
                                        1090.0,
                                        149.0,
                                        22.0
                                    ],
                                    "text": "out 1 @comment audio L",
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "maxclass": "newobj",
                                    "id": "obj-17",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "outlettype": [],
                                    "patching_rect": [
                                        1101.0,
                                        1090.0,
                                        151.0,
                                        22.0
                                    ],
                                    "text": "out 2 @comment audio R",
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "source": [
                                        "obj-1",
                                        0
                                    ],
                                    "destination": [
                                        "obj-15",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "obj-2",
                                        0
                                    ],
                                    "destination": [
                                        "obj-15",
                                        1
                                    ],
                                    "midpoints": [
                                        185.5,
                                        84.0,
                                        112.65384615384616,
                                        84.0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "obj-3",
                                        0
                                    ],
                                    "destination": [
                                        "obj-15",
                                        2
                                    ],
                                    "midpoints": [
                                        343.5,
                                        96.0,
                                        195.80769230769232,
                                        96.0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "obj-4",
                                        0
                                    ],
                                    "destination": [
                                        "obj-15",
                                        3
                                    ],
                                    "midpoints": [
                                        558.5,
                                        108.0,
                                        278.96153846153845,
                                        108.0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "obj-5",
                                        0
                                    ],
                                    "destination": [
                                        "obj-15",
                                        4
                                    ],
                                    "midpoints": [
                                        773.5,
                                        120.0,
                                        362.11538461538464,
                                        120.0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "obj-6",
                                        0
                                    ],
                                    "destination": [
                                        "obj-15",
                                        5
                                    ],
                                    "midpoints": [
                                        988.5,
                                        132.0,
                                        445.2692307692308,
                                        132.0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "obj-7",
                                        0
                                    ],
                                    "destination": [
                                        "obj-15",
                                        6
                                    ],
                                    "midpoints": [
                                        479.7692307692308,
                                        257.0,
                                        528.4230769230769,
                                        257.0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "obj-8",
                                        0
                                    ],
                                    "destination": [
                                        "obj-15",
                                        7
                                    ],
                                    "midpoints": [
                                        694.7692307692307,
                                        221.0,
                                        611.5769230769231,
                                        221.0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "obj-9",
                                        0
                                    ],
                                    "destination": [
                                        "obj-15",
                                        8
                                    ],
                                    "midpoints": [
                                        909.7692307692307,
                                        233.0,
                                        694.7307692307693,
                                        233.0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "obj-10",
                                        0
                                    ],
                                    "destination": [
                                        "obj-15",
                                        9
                                    ],
                                    "midpoints": [
                                        1124.7692307692307,
                                        245.0,
                                        777.8846153846154,
                                        245.0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "obj-11",
                                        0
                                    ],
                                    "destination": [
                                        "obj-15",
                                        10
                                    ],
                                    "midpoints": [
                                        812.3846153846154,
                                        395.0,
                                        861.0384615384615,
                                        395.0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "obj-12",
                                        0
                                    ],
                                    "destination": [
                                        "obj-15",
                                        11
                                    ],
                                    "midpoints": [
                                        957.9134615384615,
                                        359.0,
                                        944.1923076923077,
                                        359.0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "obj-13",
                                        0
                                    ],
                                    "destination": [
                                        "obj-15",
                                        12
                                    ],
                                    "midpoints": [
                                        1103.4423076923076,
                                        371.0,
                                        1027.3461538461538,
                                        371.0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "obj-14",
                                        0
                                    ],
                                    "destination": [
                                        "obj-15",
                                        13
                                    ],
                                    "midpoints": [
                                        1248.9711538461538,
                                        383.0,
                                        1110.5,
                                        383.0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "obj-15",
                                        0
                                    ],
                                    "destination": [
                                        "obj-16",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "obj-15",
                                        1
                                    ],
                                    "destination": [
                                        "obj-17",
                                        0
                                    ]
                                }
                            }
                        ],
                        "dependency_cache": [],
                        "autosave": 0
                    }
                }
            },
            {
                "box": {
                    "maxclass": "newobj",
                    "id": "obj-16",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        765,
                        70,
                        40.0,
                        22.0
                    ],
                    "text": "i",
                    "fontname": "Arial",
                    "fontsize": 12.0
                }
            },
            {
                "box": {
                    "maxclass": "newobj",
                    "id": "obj-17",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        765,
                        100,
                        40.0,
                        22.0
                    ],
                    "text": "+ 1",
                    "fontname": "Arial",
                    "fontsize": 12.0
                }
            },
            {
                "box": {
                    "maxclass": "newobj",
                    "id": "obj-18",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        765,
                        130,
                        58.0,
                        22.0
                    ],
                    "text": "% 1000",
                    "fontname": "Arial",
                    "fontsize": 12.0
                }
            },
            {
                "box": {
                    "maxclass": "newobj",
                    "id": "obj-19",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        ""
                    ],
                    "patching_rect": [
                        765,
                        160,
                        40.0,
                        22.0
                    ],
                    "text": "t i i",
                    "fontname": "Arial",
                    "fontsize": 12.0
                }
            },
            {
                "box": {
                    "maxclass": "newobj",
                    "id": "obj-20",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        840,
                        70,
                        40.0,
                        22.0
                    ],
                    "text": "i",
                    "fontname": "Arial",
                    "fontsize": 12.0
                }
            },
            {
                "box": {
                    "maxclass": "newobj",
                    "id": "obj-21",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        840,
                        100,
                        40.0,
                        22.0
                    ],
                    "text": "+ 1",
                    "fontname": "Arial",
                    "fontsize": 12.0
                }
            },
            {
                "box": {
                    "maxclass": "newobj",
                    "id": "obj-22",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        840,
                        130,
                        58.0,
                        22.0
                    ],
                    "text": "% 1000",
                    "fontname": "Arial",
                    "fontsize": 12.0
                }
            },
            {
                "box": {
                    "maxclass": "newobj",
                    "id": "obj-23",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        ""
                    ],
                    "patching_rect": [
                        840,
                        160,
                        40.0,
                        22.0
                    ],
                    "text": "t i i",
                    "fontname": "Arial",
                    "fontsize": 12.0
                }
            },
            {
                "box": {
                    "maxclass": "outlet",
                    "id": "obj-24",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "outlettype": [],
                    "patching_rect": [
                        15,
                        250,
                        30.0,
                        30.0
                    ],
                    "comment": "Left Out (Signal)"
                }
            },
            {
                "box": {
                    "maxclass": "outlet",
                    "id": "obj-25",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "outlettype": [],
                    "patching_rect": [
                        995,
                        250,
                        30.0,
                        30.0
                    ],
                    "comment": "Right Out (Signal)"
                }
            },
            {
                "box": {
                    "maxclass": "comment",
                    "id": "obj-27",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "outlettype": [],
                    "patching_rect": [
                        1080,
                        60,
                        51.0,
                        20.0
                    ],
                    "text": "scrub",
                    "fontname": "Arial",
                    "fontsize": 12.0
                }
            },
            {
                "box": {
                    "maxclass": "comment",
                    "id": "obj-28",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "outlettype": [],
                    "patching_rect": [
                        1080.0,
                        90.0,
                        400.0,
                        100.0
                    ],
                    "text": "Scrubs a delay line: three buffers take turns, one records the newest Delay ms while the other two loop what they recorded at Rate (negative = backwards, high = buzz). Feedback records old audio again (Source Input = raw old recording, Output = the scrubbed sound); LP darkens the scrubbed sound and what is fed back. Everything happens in one gen~ (defaults come from its in @default). Reset / Clear bangs become a count because gen~ only reads signals: any change of the count is one event.",
                    "fontname": "Arial",
                    "fontsize": 12.0
                }
            },
            {
                "box": {
                    "maxclass": "comment",
                    "id": "obj-29",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "outlettype": [],
                    "patching_rect": [
                        1080.0,
                        200.0,
                        400.0,
                        74.0
                    ],
                    "text": "Based on: scrubf~ / scrub~ from PeRColate by Dan Trueman and R. Luke DuBois (the three-buffer scrubbing scheme and the two feedback sources). Added by Brian Riordan: gen~ rebuild, sample-rate-fluid lengths, stereo, On/Off, Mix Mode, Dry/Wet, soft-clipped feedback, click-free Reset/Clear, rates to +-500, LP in the feedback path.",
                    "fontname": "Arial",
                    "fontsize": 12.0
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "source": [
                        "obj-1",
                        0
                    ],
                    "destination": [
                        "obj-15",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-2",
                        0
                    ],
                    "destination": [
                        "obj-15",
                        1
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-3",
                        0
                    ],
                    "destination": [
                        "obj-15",
                        2
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-4",
                        0
                    ],
                    "destination": [
                        "obj-15",
                        3
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-5",
                        0
                    ],
                    "destination": [
                        "obj-15",
                        4
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-6",
                        0
                    ],
                    "destination": [
                        "obj-15",
                        5
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-7",
                        0
                    ],
                    "destination": [
                        "obj-15",
                        6
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-8",
                        0
                    ],
                    "destination": [
                        "obj-15",
                        7
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-9",
                        0
                    ],
                    "destination": [
                        "obj-15",
                        8
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-10",
                        0
                    ],
                    "destination": [
                        "obj-15",
                        9
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-13",
                        0
                    ],
                    "destination": [
                        "obj-15",
                        12
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-14",
                        0
                    ],
                    "destination": [
                        "obj-15",
                        13
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-11",
                        0
                    ],
                    "destination": [
                        "obj-16",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-16",
                        0
                    ],
                    "destination": [
                        "obj-17",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-17",
                        0
                    ],
                    "destination": [
                        "obj-18",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-18",
                        0
                    ],
                    "destination": [
                        "obj-19",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-19",
                        1
                    ],
                    "destination": [
                        "obj-16",
                        1
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-19",
                        0
                    ],
                    "destination": [
                        "obj-15",
                        10
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-12",
                        0
                    ],
                    "destination": [
                        "obj-20",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-20",
                        0
                    ],
                    "destination": [
                        "obj-21",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-21",
                        0
                    ],
                    "destination": [
                        "obj-22",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-22",
                        0
                    ],
                    "destination": [
                        "obj-23",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-23",
                        1
                    ],
                    "destination": [
                        "obj-20",
                        1
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-23",
                        0
                    ],
                    "destination": [
                        "obj-15",
                        11
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-15",
                        0
                    ],
                    "destination": [
                        "obj-24",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-15",
                        1
                    ],
                    "destination": [
                        "obj-25",
                        0
                    ]
                }
            }
        ],
        "dependency_cache": [],
        "autosave": 0
    }
}