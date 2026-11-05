{
    "patcher": {
        "fileversion": 1,
        "appversion": {
            "major": 9,
            "minor": 1,
            "revision": 4,
            "architecture": "x64",
            "modernui": 1
        },
        "classnamespace": "box",
        "rect": [
            134.0,
            159.0,
            860.0,
            620.0
        ],
        "description": "br.scrub.rnbo.1.1 -- Created by Brian Riordan, guaguanco127@gmail.com -- https://github.com/guaguanco127/",
        "autosave": 0,
        "parameters": {
            "obj-gain": [
                "Out",
                "Out",
                0
            ],
            "inherited_shortname": 1
        },
        "boxes": [
            {
                "box": {
                    "id": "obj-signature",
                    "maxclass": "comment",
                    "text": "br.scrub.rnbo.1.1 -- Created by Brian Riordan, guaguanco127@gmail.com\nhttps://github.com/guaguanco127/",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        250.0,
                        15.0,
                        520.0,
                        33.0
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "linecount": 2
                }
            },
            {
                "box": {
                    "id": "obj-intro",
                    "maxclass": "comment",
                    "text": "RNBO version of br.scrub.1.1 (same gen~ code). Drop a sample onto the playlist~, start it, raise the slider slowly. Rate -500..500 (1 = normal, negative = backwards, fast = buzz); Feedback with Source Input / Output; LP darkens the feedback (20000 = off); Delay = chunk length; Reset and Clear are the buttons. Based on scrubf~ (PeRColate, Trueman / DuBois).",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        250.0,
                        55.0,
                        560.0,
                        61.0
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "linecount": 4
                }
            },
            {
                "box": {
                    "id": "obj-drop",
                    "maxclass": "comment",
                    "text": "Drop sample into here",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        30.0,
                        15.0,
                        150.0,
                        20.0
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0
                }
            },
            {
                "box": {
                    "id": "obj-pl",
                    "maxclass": "playlist~",
                    "mode": "basic",
                    "quality": "basic",
                    "numinlets": 1,
                    "numoutlets": 5,
                    "outlettype": [
                        "signal",
                        "signal",
                        "signal",
                        "",
                        "dictionary"
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        30.0,
                        40.0,
                        150.0,
                        30.0
                    ]
                }
            },
            {
                "box": {
                    "id": "obj-dac",
                    "maxclass": "ezdac~",
                    "numinlets": 2,
                    "numoutlets": 0,
                    "patching_rect": [
                        30.0,
                        530.0,
                        45.0,
                        45.0
                    ]
                }
            },
            {
                "box": {
                    "id": "obj-gain",
                    "maxclass": "live.gain~",
                    "numinlets": 2,
                    "numoutlets": 5,
                    "outlettype": [
                        "signal",
                        "signal",
                        "",
                        "float",
                        "list"
                    ],
                    "parameter_enable": 1,
                    "lastchannelcount": 0,
                    "patching_rect": [
                        30.0,
                        380.0,
                        48.0,
                        136.0
                    ],
                    "varname": "live.gain~",
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_initial": [
                                -70.0
                            ],
                            "parameter_initial_enable": 1,
                            "parameter_longname": "Out",
                            "parameter_mmax": 6.0,
                            "parameter_mmin": -70.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Out",
                            "parameter_type": 0,
                            "parameter_unitstyle": 4
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-attr0",
                    "maxclass": "attrui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "attr": "On",
                    "parameter_enable": 0,
                    "patching_rect": [
                        250.0,
                        130.0,
                        180.0,
                        22.0
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0
                }
            },
            {
                "box": {
                    "id": "obj-attr1",
                    "maxclass": "attrui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "attr": "Rate",
                    "parameter_enable": 0,
                    "patching_rect": [
                        250.0,
                        154.0,
                        180.0,
                        22.0
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0
                }
            },
            {
                "box": {
                    "id": "obj-attr2",
                    "maxclass": "attrui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "attr": "Feedback",
                    "parameter_enable": 0,
                    "patching_rect": [
                        250.0,
                        178.0,
                        180.0,
                        22.0
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0
                }
            },
            {
                "box": {
                    "id": "obj-attr3",
                    "maxclass": "attrui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "attr": "Source",
                    "parameter_enable": 0,
                    "patching_rect": [
                        250.0,
                        202.0,
                        180.0,
                        22.0
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0
                }
            },
            {
                "box": {
                    "id": "obj-attr4",
                    "maxclass": "attrui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "attr": "LP",
                    "parameter_enable": 0,
                    "patching_rect": [
                        250.0,
                        226.0,
                        180.0,
                        22.0
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0
                }
            },
            {
                "box": {
                    "id": "obj-attr5",
                    "maxclass": "attrui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "attr": "Delay",
                    "parameter_enable": 0,
                    "patching_rect": [
                        450.0,
                        130.0,
                        180.0,
                        22.0
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0
                }
            },
            {
                "box": {
                    "id": "obj-attr6",
                    "maxclass": "attrui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "attr": "Ramp",
                    "parameter_enable": 0,
                    "patching_rect": [
                        450.0,
                        154.0,
                        180.0,
                        22.0
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0
                }
            },
            {
                "box": {
                    "id": "obj-attr7",
                    "maxclass": "attrui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "attr": "Overlap",
                    "parameter_enable": 0,
                    "patching_rect": [
                        450.0,
                        178.0,
                        180.0,
                        22.0
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0
                }
            },
            {
                "box": {
                    "id": "obj-attr8",
                    "maxclass": "attrui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "attr": "DryWet",
                    "parameter_enable": 0,
                    "patching_rect": [
                        450.0,
                        202.0,
                        180.0,
                        22.0
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0
                }
            },
            {
                "box": {
                    "id": "obj-attr9",
                    "maxclass": "attrui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "attr": "MixMode",
                    "parameter_enable": 0,
                    "patching_rect": [
                        450.0,
                        226.0,
                        180.0,
                        22.0
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0
                }
            },
            {
                "box": {
                    "id": "obj-reset",
                    "maxclass": "button",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        "bang"
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        650.0,
                        260.0,
                        24.0,
                        24.0
                    ]
                }
            },
            {
                "box": {
                    "id": "obj-resetc",
                    "maxclass": "comment",
                    "text": "Reset",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        678.0,
                        262.0,
                        50.0,
                        20.0
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0
                }
            },
            {
                "box": {
                    "id": "obj-clear",
                    "maxclass": "button",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        "bang"
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        740.0,
                        260.0,
                        24.0,
                        24.0
                    ]
                }
            },
            {
                "box": {
                    "id": "obj-clearc",
                    "maxclass": "comment",
                    "text": "Clear",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        768.0,
                        262.0,
                        50.0,
                        20.0
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0
                }
            },
            {
                "box": {
                    "autosave": 1,
                    "id": "obj-rnbo",
                    "maxclass": "newobj",
                    "numinlets": 14,
                    "numoutlets": 3,
                    "outlettype": [
                        "signal",
                        "signal",
                        "list"
                    ],
                    "patching_rect": [
                        30.0,
                        330.0,
                        780.0,
                        22.0
                    ],
                    "rnboversion": "1.4.3",
                    "text": "rnbo~",
                    "varname": "rnbo~",
                    "inletInfo": {
                        "IOInfo": [
                            {
                                "type": "signal",
                                "index": 1,
                                "tag": "in1",
                                "comment": "Left In (Signal)"
                            },
                            {
                                "type": "signal",
                                "index": 2,
                                "tag": "in2",
                                "comment": "Right In (Signal)"
                            },
                            {
                                "type": "event",
                                "index": 3,
                                "tag": "in3",
                                "comment": "On (Int) 1 = on; 0 = off: fades out over 20 ms; then stops reading but keeps recording; so turning on plays the last Delay ms at once. Default 1"
                            },
                            {
                                "type": "event",
                                "index": 4,
                                "tag": "in4",
                                "comment": "Rate (Signal/Float) -500 - 500. Scrub speed: 1 = normal; 0.5 = half speed; negative = backwards; 0 = stopped. High rates buzz like an oscillator made from your input. The dial is curved (fine near 0); type into the number under it for an exact value. Default 1"
                            },
                            {
                                "type": "event",
                                "index": 5,
                                "tag": "in5",
                                "comment": "Feedback (Signal/Float) 0 - 1. How much old audio is recorded again into each new chunk. Soft-clipped; so even 1 cannot run away (but it gets loud). Default 0"
                            },
                            {
                                "type": "event",
                                "index": 6,
                                "tag": "in6",
                                "comment": "Source (Int) what is fed back: 0 = Input (the raw old recording; returns two chunks later like an echo); 1 = Output (the scrubbed sound; speed changes pile up). Default 0"
                            },
                            {
                                "type": "event",
                                "index": 7,
                                "tag": "in7",
                                "comment": "LP (Signal/Float) 100 - 20000 Hz. Low-pass on the scrubbed sound and on what is fed back (the dry input is never filtered): darker right away; and each pass gets darker; which tames the Output spiral. 20000 = off. Default 20000"
                            },
                            {
                                "type": "event",
                                "index": 8,
                                "tag": "in8",
                                "comment": "Delay (Signal/Float) 10 - 3000 ms. Chunk length: how much is recorded before the loops rotate. Takes effect at the next chunk. Default 3000"
                            },
                            {
                                "type": "event",
                                "index": 9,
                                "tag": "in9",
                                "comment": "Ramp (Signal/Float) 10 - 1500 ms. Fade at both edges of each recorded chunk (max half the chunk). Short = punchier; more audible loop point. Next chunk. Default 100"
                            },
                            {
                                "type": "event",
                                "index": 10,
                                "tag": "in10",
                                "comment": "Overlap (Signal/Float) 10 - 1500 ms. Crossfade between the newest and the oldest loop when they rotate (max half the chunk). Next chunk. Default 100"
                            },
                            {
                                "type": "event",
                                "index": 11,
                                "tag": "in11",
                                "comment": "Reset (Bang) restart the chunk being recorded and both loops from their start (ducks 10 ms; no click)"
                            },
                            {
                                "type": "event",
                                "index": 12,
                                "tag": "in12",
                                "comment": "Clear (Bang) silence both loops until new chunks are recorded; and restart like Reset"
                            },
                            {
                                "type": "event",
                                "index": 13,
                                "tag": "in13",
                                "comment": "Dry/Wet (Signal/Float) 0 - 1 while On; equal power. 1 = only the scrubbed sound. Default 1"
                            },
                            {
                                "type": "event",
                                "index": 14,
                                "tag": "in14",
                                "comment": "Mix Mode (Int) what you hear while Off: 0 = Thru (the input passes); 1 = Aux (silence). Default 0"
                            }
                        ]
                    },
                    "outletInfo": {
                        "IOInfo": [
                            {
                                "type": "signal",
                                "index": 1,
                                "tag": "out1",
                                "comment": "Left Out (Signal)"
                            },
                            {
                                "type": "signal",
                                "index": 2,
                                "tag": "out2",
                                "comment": "Right Out (Signal)"
                            }
                        ]
                    },
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_invisible": 1,
                            "parameter_longname": "rnbo~",
                            "parameter_modmode": 0,
                            "parameter_shortname": "rnbo~",
                            "parameter_type": 3
                        }
                    },
                    "saved_object_attributes": {
                        "optimization": "O1",
                        "parameter_enable": 1,
                        "uuid": "62bb3673-67e9-4a86-83dc-91bd06270ee6"
                    },
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 4,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "rnbo",
                        "rect": [
                            60.0,
                            100.0,
                            2900.0,
                            560.0
                        ],
                        "default_fontname": "Lato",
                        "title": "untitled",
                        "boxes": [
                            {
                                "box": {
                                    "id": "r-in1",
                                    "maxclass": "newobj",
                                    "text": "in~ 1 @comment \"Left In (Signal)\"",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "signal"
                                    ],
                                    "patching_rect": [
                                        30.0,
                                        20.0,
                                        180.0,
                                        38.0
                                    ],
                                    "linecount": 2,
                                    "rnbo_classname": "in~",
                                    "rnbo_extra_attributes": {
                                        "meta": ""
                                    },
                                    "rnbo_serial": 1,
                                    "rnbo_uniqueid": "in~_r-in1",
                                    "fontname": "Lato",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "r-in2",
                                    "maxclass": "newobj",
                                    "text": "in~ 2 @comment \"Right In (Signal)\"",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "signal"
                                    ],
                                    "patching_rect": [
                                        230.0,
                                        20.0,
                                        180.0,
                                        38.0
                                    ],
                                    "linecount": 2,
                                    "rnbo_classname": "in~",
                                    "rnbo_extra_attributes": {
                                        "meta": ""
                                    },
                                    "rnbo_serial": 2,
                                    "rnbo_uniqueid": "in~_r-in2",
                                    "fontname": "Lato",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "r-in3",
                                    "maxclass": "newobj",
                                    "text": "in 3 @comment \"On (Int) 1 = on; 0 = off: fades out over 20 ms; then stops reading but keeps recording; so turning on plays the last Delay ms at once. Default 1\"",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        430.0,
                                        20.0,
                                        190.0,
                                        94.0
                                    ],
                                    "linecount": 6,
                                    "rnbo_classname": "in",
                                    "rnbo_extra_attributes": {
                                        "meta": ""
                                    },
                                    "rnbo_serial": 1,
                                    "rnbo_uniqueid": "in_r-in3",
                                    "fontname": "Lato",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "p-On",
                                    "maxclass": "newobj",
                                    "text": "param On 1 @enum off on @order 1",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        430.0,
                                        140.0,
                                        180.0,
                                        52.0
                                    ],
                                    "linecount": 2,
                                    "varname": "On",
                                    "rnbo_classname": "param",
                                    "rnbo_serial": 1,
                                    "rnbo_uniqueid": "On",
                                    "rnbo_extra_attributes": {
                                        "enum": "off on",
                                        "fromnormalized": "",
                                        "exponent": 1.0,
                                        "displayname": "",
                                        "ctlin": -1.0,
                                        "tonormalized": "",
                                        "steps": 0.0,
                                        "unit": "",
                                        "sendinit": 1,
                                        "meta": "",
                                        "displayorder": "-",
                                        "preset": 1
                                    },
                                    "fontname": "Lato",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "r-in4",
                                    "maxclass": "newobj",
                                    "text": "in 4 @comment \"Rate (Signal/Float) -500 - 500. Scrub speed: 1 = normal; 0.5 = half speed; negative = backwards; 0 = stopped. High rates buzz like an oscillator made from your input. The dial is curved (fine near 0); type into the number under it for an exact value. Default 1\"",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        630.0,
                                        20.0,
                                        190.0,
                                        94.0
                                    ],
                                    "linecount": 6,
                                    "rnbo_classname": "in",
                                    "rnbo_extra_attributes": {
                                        "meta": ""
                                    },
                                    "rnbo_serial": 2,
                                    "rnbo_uniqueid": "in_r-in4",
                                    "fontname": "Lato",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "p-Rate",
                                    "maxclass": "newobj",
                                    "text": "param Rate 1 @min -500.0 @max 500.0 @order 2",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        630.0,
                                        140.0,
                                        180.0,
                                        52.0
                                    ],
                                    "linecount": 2,
                                    "varname": "Rate",
                                    "rnbo_classname": "param",
                                    "rnbo_serial": 2,
                                    "rnbo_uniqueid": "Rate",
                                    "rnbo_extra_attributes": {
                                        "enum": "",
                                        "fromnormalized": "",
                                        "exponent": 1.0,
                                        "displayname": "",
                                        "ctlin": -1.0,
                                        "tonormalized": "",
                                        "steps": 0.0,
                                        "unit": "",
                                        "sendinit": 1,
                                        "meta": "",
                                        "displayorder": "-",
                                        "preset": 1
                                    },
                                    "fontname": "Lato",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "r-in5",
                                    "maxclass": "newobj",
                                    "text": "in 5 @comment \"Feedback (Signal/Float) 0 - 1. How much old audio is recorded again into each new chunk. Soft-clipped; so even 1 cannot run away (but it gets loud). Default 0\"",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        830.0,
                                        20.0,
                                        190.0,
                                        94.0
                                    ],
                                    "linecount": 6,
                                    "rnbo_classname": "in",
                                    "rnbo_extra_attributes": {
                                        "meta": ""
                                    },
                                    "rnbo_serial": 3,
                                    "rnbo_uniqueid": "in_r-in5",
                                    "fontname": "Lato",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "p-Feedback",
                                    "maxclass": "newobj",
                                    "text": "param Feedback 0 @min 0.0 @max 1.0 @order 3",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        830.0,
                                        140.0,
                                        180.0,
                                        52.0
                                    ],
                                    "linecount": 2,
                                    "varname": "Feedback",
                                    "rnbo_classname": "param",
                                    "rnbo_serial": 3,
                                    "rnbo_uniqueid": "Feedback",
                                    "rnbo_extra_attributes": {
                                        "enum": "",
                                        "fromnormalized": "",
                                        "exponent": 1.0,
                                        "displayname": "",
                                        "ctlin": -1.0,
                                        "tonormalized": "",
                                        "steps": 0.0,
                                        "unit": "",
                                        "sendinit": 1,
                                        "meta": "",
                                        "displayorder": "-",
                                        "preset": 1
                                    },
                                    "fontname": "Lato",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "r-in6",
                                    "maxclass": "newobj",
                                    "text": "in 6 @comment \"Source (Int) what is fed back: 0 = Input (the raw old recording; returns two chunks later like an echo); 1 = Output (the scrubbed sound; speed changes pile up). Default 0\"",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        1030.0,
                                        20.0,
                                        190.0,
                                        94.0
                                    ],
                                    "linecount": 6,
                                    "rnbo_classname": "in",
                                    "rnbo_extra_attributes": {
                                        "meta": ""
                                    },
                                    "rnbo_serial": 4,
                                    "rnbo_uniqueid": "in_r-in6",
                                    "fontname": "Lato",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "p-Source",
                                    "maxclass": "newobj",
                                    "text": "param Source 0 @enum Input Output @order 4",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        1030.0,
                                        140.0,
                                        180.0,
                                        52.0
                                    ],
                                    "linecount": 2,
                                    "varname": "Source",
                                    "rnbo_classname": "param",
                                    "rnbo_serial": 4,
                                    "rnbo_uniqueid": "Source",
                                    "rnbo_extra_attributes": {
                                        "enum": "Input Output",
                                        "fromnormalized": "",
                                        "exponent": 1.0,
                                        "displayname": "",
                                        "ctlin": -1.0,
                                        "tonormalized": "",
                                        "steps": 0.0,
                                        "unit": "",
                                        "sendinit": 1,
                                        "meta": "",
                                        "displayorder": "-",
                                        "preset": 1
                                    },
                                    "fontname": "Lato",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "r-in7",
                                    "maxclass": "newobj",
                                    "text": "in 7 @comment \"LP (Signal/Float) 100 - 20000 Hz. Low-pass on the scrubbed sound and on what is fed back (the dry input is never filtered): darker right away; and each pass gets darker; which tames the Output spiral. 20000 = off. Default 20000\"",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        1230.0,
                                        20.0,
                                        190.0,
                                        94.0
                                    ],
                                    "linecount": 6,
                                    "rnbo_classname": "in",
                                    "rnbo_extra_attributes": {
                                        "meta": ""
                                    },
                                    "rnbo_serial": 5,
                                    "rnbo_uniqueid": "in_r-in7",
                                    "fontname": "Lato",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "p-LP",
                                    "maxclass": "newobj",
                                    "text": "param LP 20000 @min 100.0 @max 20000.0 @exponent 4.0 @order 5",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        1230.0,
                                        140.0,
                                        180.0,
                                        52.0
                                    ],
                                    "linecount": 2,
                                    "varname": "LP",
                                    "rnbo_classname": "param",
                                    "rnbo_serial": 5,
                                    "rnbo_uniqueid": "LP",
                                    "rnbo_extra_attributes": {
                                        "enum": "",
                                        "fromnormalized": "",
                                        "exponent": 4.0,
                                        "displayname": "",
                                        "ctlin": -1.0,
                                        "tonormalized": "",
                                        "steps": 0.0,
                                        "unit": "",
                                        "sendinit": 1,
                                        "meta": "",
                                        "displayorder": "-",
                                        "preset": 1
                                    },
                                    "fontname": "Lato",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "r-in8",
                                    "maxclass": "newobj",
                                    "text": "in 8 @comment \"Delay (Signal/Float) 10 - 3000 ms. Chunk length: how much is recorded before the loops rotate. Takes effect at the next chunk. Default 3000\"",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        1430.0,
                                        20.0,
                                        190.0,
                                        94.0
                                    ],
                                    "linecount": 6,
                                    "rnbo_classname": "in",
                                    "rnbo_extra_attributes": {
                                        "meta": ""
                                    },
                                    "rnbo_serial": 6,
                                    "rnbo_uniqueid": "in_r-in8",
                                    "fontname": "Lato",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "p-Delay",
                                    "maxclass": "newobj",
                                    "text": "param Delay 3000 @min 10.0 @max 3000.0 @exponent 3.0 @order 6",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        1430.0,
                                        140.0,
                                        180.0,
                                        52.0
                                    ],
                                    "linecount": 2,
                                    "varname": "Delay",
                                    "rnbo_classname": "param",
                                    "rnbo_serial": 6,
                                    "rnbo_uniqueid": "Delay",
                                    "rnbo_extra_attributes": {
                                        "enum": "",
                                        "fromnormalized": "",
                                        "exponent": 3.0,
                                        "displayname": "",
                                        "ctlin": -1.0,
                                        "tonormalized": "",
                                        "steps": 0.0,
                                        "unit": "",
                                        "sendinit": 1,
                                        "meta": "",
                                        "displayorder": "-",
                                        "preset": 1
                                    },
                                    "fontname": "Lato",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "r-in9",
                                    "maxclass": "newobj",
                                    "text": "in 9 @comment \"Ramp (Signal/Float) 10 - 1500 ms. Fade at both edges of each recorded chunk (max half the chunk). Short = punchier; more audible loop point. Next chunk. Default 100\"",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        1630.0,
                                        20.0,
                                        190.0,
                                        94.0
                                    ],
                                    "linecount": 6,
                                    "rnbo_classname": "in",
                                    "rnbo_extra_attributes": {
                                        "meta": ""
                                    },
                                    "rnbo_serial": 7,
                                    "rnbo_uniqueid": "in_r-in9",
                                    "fontname": "Lato",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "p-Ramp",
                                    "maxclass": "newobj",
                                    "text": "param Ramp 100 @min 10.0 @max 1500.0 @exponent 2.0 @order 7",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        1630.0,
                                        140.0,
                                        180.0,
                                        52.0
                                    ],
                                    "linecount": 2,
                                    "varname": "Ramp",
                                    "rnbo_classname": "param",
                                    "rnbo_serial": 7,
                                    "rnbo_uniqueid": "Ramp",
                                    "rnbo_extra_attributes": {
                                        "enum": "",
                                        "fromnormalized": "",
                                        "exponent": 2.0,
                                        "displayname": "",
                                        "ctlin": -1.0,
                                        "tonormalized": "",
                                        "steps": 0.0,
                                        "unit": "",
                                        "sendinit": 1,
                                        "meta": "",
                                        "displayorder": "-",
                                        "preset": 1
                                    },
                                    "fontname": "Lato",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "r-in10",
                                    "maxclass": "newobj",
                                    "text": "in 10 @comment \"Overlap (Signal/Float) 10 - 1500 ms. Crossfade between the newest and the oldest loop when they rotate (max half the chunk). Next chunk. Default 100\"",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        1830.0,
                                        20.0,
                                        190.0,
                                        94.0
                                    ],
                                    "linecount": 6,
                                    "rnbo_classname": "in",
                                    "rnbo_extra_attributes": {
                                        "meta": ""
                                    },
                                    "rnbo_serial": 8,
                                    "rnbo_uniqueid": "in_r-in10",
                                    "fontname": "Lato",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "p-Overlap",
                                    "maxclass": "newobj",
                                    "text": "param Overlap 100 @min 10.0 @max 1500.0 @exponent 2.0 @order 8",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        1830.0,
                                        140.0,
                                        180.0,
                                        52.0
                                    ],
                                    "linecount": 2,
                                    "varname": "Overlap",
                                    "rnbo_classname": "param",
                                    "rnbo_serial": 8,
                                    "rnbo_uniqueid": "Overlap",
                                    "rnbo_extra_attributes": {
                                        "enum": "",
                                        "fromnormalized": "",
                                        "exponent": 2.0,
                                        "displayname": "",
                                        "ctlin": -1.0,
                                        "tonormalized": "",
                                        "steps": 0.0,
                                        "unit": "",
                                        "sendinit": 1,
                                        "meta": "",
                                        "displayorder": "-",
                                        "preset": 1
                                    },
                                    "fontname": "Lato",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "r-in11",
                                    "maxclass": "newobj",
                                    "text": "in 11 @comment \"Reset (Bang) restart the chunk being recorded and both loops from their start (ducks 10 ms; no click)\"",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        2030.0,
                                        20.0,
                                        190.0,
                                        94.0
                                    ],
                                    "linecount": 6,
                                    "rnbo_classname": "in",
                                    "rnbo_extra_attributes": {
                                        "meta": ""
                                    },
                                    "rnbo_serial": 9,
                                    "rnbo_uniqueid": "in_r-in11",
                                    "fontname": "Lato",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "p-Reset",
                                    "maxclass": "newobj",
                                    "text": "param Reset 0 @enum off on @order 9",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        2030.0,
                                        140.0,
                                        180.0,
                                        52.0
                                    ],
                                    "linecount": 2,
                                    "varname": "Reset",
                                    "rnbo_classname": "param",
                                    "rnbo_serial": 9,
                                    "rnbo_uniqueid": "Reset",
                                    "rnbo_extra_attributes": {
                                        "enum": "off on",
                                        "fromnormalized": "",
                                        "exponent": 1.0,
                                        "displayname": "",
                                        "ctlin": -1.0,
                                        "tonormalized": "",
                                        "steps": 0.0,
                                        "unit": "",
                                        "sendinit": 1,
                                        "meta": "",
                                        "displayorder": "-",
                                        "preset": 1
                                    },
                                    "fontname": "Lato",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "r-resetchg",
                                    "maxclass": "newobj",
                                    "text": "change",
                                    "numinlets": 1,
                                    "numoutlets": 3,
                                    "outlettype": [
                                        "",
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        2030.0,
                                        200.0,
                                        60.0,
                                        22.0
                                    ],
                                    "fontname": "Lato",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "r-resett",
                                    "maxclass": "newobj",
                                    "text": "trigger b",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "bang"
                                    ],
                                    "patching_rect": [
                                        2100.0,
                                        200.0,
                                        70.0,
                                        22.0
                                    ],
                                    "fontname": "Lato",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "r-resetone",
                                    "maxclass": "message",
                                    "text": "1",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        2100.0,
                                        230.0,
                                        30.0,
                                        22.0
                                    ],
                                    "fontname": "Lato",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "r-resetacc",
                                    "maxclass": "newobj",
                                    "text": "accum",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        2030.0,
                                        260.0,
                                        60.0,
                                        22.0
                                    ],
                                    "fontname": "Lato",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "r-in12",
                                    "maxclass": "newobj",
                                    "text": "in 12 @comment \"Clear (Bang) silence both loops until new chunks are recorded; and restart like Reset\"",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        2230.0,
                                        20.0,
                                        190.0,
                                        94.0
                                    ],
                                    "linecount": 6,
                                    "rnbo_classname": "in",
                                    "rnbo_extra_attributes": {
                                        "meta": ""
                                    },
                                    "rnbo_serial": 10,
                                    "rnbo_uniqueid": "in_r-in12",
                                    "fontname": "Lato",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "p-Clear",
                                    "maxclass": "newobj",
                                    "text": "param Clear 0 @enum off on @order 10",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        2230.0,
                                        140.0,
                                        180.0,
                                        52.0
                                    ],
                                    "linecount": 2,
                                    "varname": "Clear",
                                    "rnbo_classname": "param",
                                    "rnbo_serial": 10,
                                    "rnbo_uniqueid": "Clear",
                                    "rnbo_extra_attributes": {
                                        "enum": "off on",
                                        "fromnormalized": "",
                                        "exponent": 1.0,
                                        "displayname": "",
                                        "ctlin": -1.0,
                                        "tonormalized": "",
                                        "steps": 0.0,
                                        "unit": "",
                                        "sendinit": 1,
                                        "meta": "",
                                        "displayorder": "-",
                                        "preset": 1
                                    },
                                    "fontname": "Lato",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "r-clearchg",
                                    "maxclass": "newobj",
                                    "text": "change",
                                    "numinlets": 1,
                                    "numoutlets": 3,
                                    "outlettype": [
                                        "",
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        2230.0,
                                        200.0,
                                        60.0,
                                        22.0
                                    ],
                                    "fontname": "Lato",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "r-cleart",
                                    "maxclass": "newobj",
                                    "text": "trigger b",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "bang"
                                    ],
                                    "patching_rect": [
                                        2300.0,
                                        200.0,
                                        70.0,
                                        22.0
                                    ],
                                    "fontname": "Lato",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "r-clearone",
                                    "maxclass": "message",
                                    "text": "1",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        2300.0,
                                        230.0,
                                        30.0,
                                        22.0
                                    ],
                                    "fontname": "Lato",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "r-clearacc",
                                    "maxclass": "newobj",
                                    "text": "accum",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        2230.0,
                                        260.0,
                                        60.0,
                                        22.0
                                    ],
                                    "fontname": "Lato",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "r-in13",
                                    "maxclass": "newobj",
                                    "text": "in 13 @comment \"Dry/Wet (Signal/Float) 0 - 1 while On; equal power. 1 = only the scrubbed sound. Default 1\"",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        2430.0,
                                        20.0,
                                        190.0,
                                        94.0
                                    ],
                                    "linecount": 6,
                                    "rnbo_classname": "in",
                                    "rnbo_extra_attributes": {
                                        "meta": ""
                                    },
                                    "rnbo_serial": 11,
                                    "rnbo_uniqueid": "in_r-in13",
                                    "fontname": "Lato",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "p-DryWet",
                                    "maxclass": "newobj",
                                    "text": "param DryWet 1 @min 0.0 @max 1.0 @order 11",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        2430.0,
                                        140.0,
                                        180.0,
                                        52.0
                                    ],
                                    "linecount": 2,
                                    "varname": "DryWet",
                                    "rnbo_classname": "param",
                                    "rnbo_serial": 11,
                                    "rnbo_uniqueid": "DryWet",
                                    "rnbo_extra_attributes": {
                                        "enum": "",
                                        "fromnormalized": "",
                                        "exponent": 1.0,
                                        "displayname": "",
                                        "ctlin": -1.0,
                                        "tonormalized": "",
                                        "steps": 0.0,
                                        "unit": "",
                                        "sendinit": 1,
                                        "meta": "",
                                        "displayorder": "-",
                                        "preset": 1
                                    },
                                    "fontname": "Lato",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "r-in14",
                                    "maxclass": "newobj",
                                    "text": "in 14 @comment \"Mix Mode (Int) what you hear while Off: 0 = Thru (the input passes); 1 = Aux (silence). Default 0\"",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        2630.0,
                                        20.0,
                                        190.0,
                                        94.0
                                    ],
                                    "linecount": 6,
                                    "rnbo_classname": "in",
                                    "rnbo_extra_attributes": {
                                        "meta": ""
                                    },
                                    "rnbo_serial": 12,
                                    "rnbo_uniqueid": "in_r-in14",
                                    "fontname": "Lato",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "p-MixMode",
                                    "maxclass": "newobj",
                                    "text": "param MixMode 0 @enum Thru Aux @order 12",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        2630.0,
                                        140.0,
                                        180.0,
                                        52.0
                                    ],
                                    "linecount": 2,
                                    "varname": "MixMode",
                                    "rnbo_classname": "param",
                                    "rnbo_serial": 12,
                                    "rnbo_uniqueid": "MixMode",
                                    "rnbo_extra_attributes": {
                                        "enum": "Thru Aux",
                                        "fromnormalized": "",
                                        "exponent": 1.0,
                                        "displayname": "",
                                        "ctlin": -1.0,
                                        "tonormalized": "",
                                        "steps": 0.0,
                                        "unit": "",
                                        "sendinit": 1,
                                        "meta": "",
                                        "displayorder": "-",
                                        "preset": 1
                                    },
                                    "fontname": "Lato",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "r-gen",
                                    "maxclass": "newobj",
                                    "numinlets": 14,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "signal",
                                        "signal"
                                    ],
                                    "patching_rect": [
                                        30.0,
                                        330.0,
                                        2800.0,
                                        23.0
                                    ],
                                    "text": "gen~ @title br.scrub.1.1",
                                    "rnbo_classname": "gen~",
                                    "rnbo_extra_attributes": {
                                        "exposeparams": 0
                                    },
                                    "rnbo_serial": 1,
                                    "rnbo_uniqueid": "br.scrub.1.1",
                                    "varname": "br.scrub.1.1",
                                    "genpatcher": {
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
                                }
                            },
                            {
                                "box": {
                                    "id": "r-out1",
                                    "maxclass": "newobj",
                                    "text": "out~ 1 @comment \"Left Out (Signal)\"",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "outlettype": [],
                                    "patching_rect": [
                                        30.0,
                                        390.0,
                                        220.0,
                                        38.0
                                    ],
                                    "linecount": 2,
                                    "rnbo_classname": "out~",
                                    "rnbo_extra_attributes": {
                                        "meta": "",
                                        "comment": ""
                                    },
                                    "rnbo_serial": 1,
                                    "rnbo_uniqueid": "out~_r-out1",
                                    "fontname": "Lato",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "r-out2",
                                    "maxclass": "newobj",
                                    "text": "out~ 2 @comment \"Right Out (Signal)\"",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "outlettype": [],
                                    "patching_rect": [
                                        260.0,
                                        390.0,
                                        220.0,
                                        38.0
                                    ],
                                    "linecount": 2,
                                    "rnbo_classname": "out~",
                                    "rnbo_extra_attributes": {
                                        "meta": "",
                                        "comment": ""
                                    },
                                    "rnbo_serial": 2,
                                    "rnbo_uniqueid": "out~_r-out2",
                                    "fontname": "Lato",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "r-note",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        30.0,
                                        450.0,
                                        1100.0,
                                        64.0
                                    ],
                                    "linecount": 4,
                                    "text": "gen~ code MUST MATCH br.scrub.1.1 (open both: same gen~ patcher and codebox). The params have the same names, ranges and defaults as br.scrub.ui.1.1; inlets 3 to 14 set them, so the external has the same 14 inlets as the abstraction (controls as numbers; inlets 11 and 12 = Reset and Clear, bangs). Rate is linear here (plugin hosts show -500..500 evenly); the curved dial lives only in the .ui. Reset / Clear as plugin parameters: each 0 -> 1 fires once (set it back to 0 before the next). The gen~ sees a running count: any new number = one Reset / Clear.",
                                    "fontname": "Lato",
                                    "fontsize": 12.0
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "source": [
                                        "r-in3",
                                        0
                                    ],
                                    "destination": [
                                        "p-On",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "p-On",
                                        0
                                    ],
                                    "destination": [
                                        "r-gen",
                                        2
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "r-in4",
                                        0
                                    ],
                                    "destination": [
                                        "p-Rate",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "p-Rate",
                                        0
                                    ],
                                    "destination": [
                                        "r-gen",
                                        3
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "r-in5",
                                        0
                                    ],
                                    "destination": [
                                        "p-Feedback",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "p-Feedback",
                                        0
                                    ],
                                    "destination": [
                                        "r-gen",
                                        4
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "r-in6",
                                        0
                                    ],
                                    "destination": [
                                        "p-Source",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "p-Source",
                                        0
                                    ],
                                    "destination": [
                                        "r-gen",
                                        5
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "r-in7",
                                        0
                                    ],
                                    "destination": [
                                        "p-LP",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "p-LP",
                                        0
                                    ],
                                    "destination": [
                                        "r-gen",
                                        6
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "r-in8",
                                        0
                                    ],
                                    "destination": [
                                        "p-Delay",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "p-Delay",
                                        0
                                    ],
                                    "destination": [
                                        "r-gen",
                                        7
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "r-in9",
                                        0
                                    ],
                                    "destination": [
                                        "p-Ramp",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "p-Ramp",
                                        0
                                    ],
                                    "destination": [
                                        "r-gen",
                                        8
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "r-in10",
                                        0
                                    ],
                                    "destination": [
                                        "p-Overlap",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "p-Overlap",
                                        0
                                    ],
                                    "destination": [
                                        "r-gen",
                                        9
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "p-Reset",
                                        0
                                    ],
                                    "destination": [
                                        "r-resetchg",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "r-resetchg",
                                        1
                                    ],
                                    "destination": [
                                        "r-resett",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "r-in11",
                                        0
                                    ],
                                    "destination": [
                                        "r-resett",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "r-resett",
                                        0
                                    ],
                                    "destination": [
                                        "r-resetone",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "r-resetone",
                                        0
                                    ],
                                    "destination": [
                                        "r-resetacc",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "r-resetacc",
                                        0
                                    ],
                                    "destination": [
                                        "r-gen",
                                        10
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "p-Clear",
                                        0
                                    ],
                                    "destination": [
                                        "r-clearchg",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "r-clearchg",
                                        1
                                    ],
                                    "destination": [
                                        "r-cleart",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "r-in12",
                                        0
                                    ],
                                    "destination": [
                                        "r-cleart",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "r-cleart",
                                        0
                                    ],
                                    "destination": [
                                        "r-clearone",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "r-clearone",
                                        0
                                    ],
                                    "destination": [
                                        "r-clearacc",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "r-clearacc",
                                        0
                                    ],
                                    "destination": [
                                        "r-gen",
                                        11
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "r-in13",
                                        0
                                    ],
                                    "destination": [
                                        "p-DryWet",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "p-DryWet",
                                        0
                                    ],
                                    "destination": [
                                        "r-gen",
                                        12
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "r-in14",
                                        0
                                    ],
                                    "destination": [
                                        "p-MixMode",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "p-MixMode",
                                        0
                                    ],
                                    "destination": [
                                        "r-gen",
                                        13
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "r-in1",
                                        0
                                    ],
                                    "destination": [
                                        "r-gen",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "r-in2",
                                        0
                                    ],
                                    "destination": [
                                        "r-gen",
                                        1
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "r-gen",
                                        0
                                    ],
                                    "destination": [
                                        "r-out1",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "r-gen",
                                        1
                                    ],
                                    "destination": [
                                        "r-out2",
                                        0
                                    ]
                                }
                            }
                        ]
                    }
                }
            },
            {
                "box": {
                    "id": "obj-export",
                    "maxclass": "comment",
                    "text": "EXPORT NAME: br.scrub.1.1~\nMax External Export asks for a name: keep the ~ at the end. Without it the external has the same name as the abstraction and Max loads whichever it finds first.",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        250.0,
                        380.0,
                        340.0,
                        75.0
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "linecount": 5
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "source": [
                        "obj-attr0",
                        0
                    ],
                    "destination": [
                        "obj-rnbo",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-attr1",
                        0
                    ],
                    "destination": [
                        "obj-rnbo",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-attr2",
                        0
                    ],
                    "destination": [
                        "obj-rnbo",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-attr3",
                        0
                    ],
                    "destination": [
                        "obj-rnbo",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-attr4",
                        0
                    ],
                    "destination": [
                        "obj-rnbo",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-attr5",
                        0
                    ],
                    "destination": [
                        "obj-rnbo",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-attr6",
                        0
                    ],
                    "destination": [
                        "obj-rnbo",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-attr7",
                        0
                    ],
                    "destination": [
                        "obj-rnbo",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-attr8",
                        0
                    ],
                    "destination": [
                        "obj-rnbo",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-attr9",
                        0
                    ],
                    "destination": [
                        "obj-rnbo",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-reset",
                        0
                    ],
                    "destination": [
                        "obj-rnbo",
                        10
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-clear",
                        0
                    ],
                    "destination": [
                        "obj-rnbo",
                        11
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-pl",
                        0
                    ],
                    "destination": [
                        "obj-rnbo",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-pl",
                        1
                    ],
                    "destination": [
                        "obj-rnbo",
                        1
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-rnbo",
                        0
                    ],
                    "destination": [
                        "obj-gain",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-rnbo",
                        1
                    ],
                    "destination": [
                        "obj-gain",
                        1
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-gain",
                        0
                    ],
                    "destination": [
                        "obj-dac",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-gain",
                        1
                    ],
                    "destination": [
                        "obj-dac",
                        1
                    ]
                }
            }
        ]
    }
}