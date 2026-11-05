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
        "openrect": [
            85.0,
            104.0,
            352.0,
            96.0
        ],
        "openrectmode": 0,
        "openinpresentation": 1,
        "devicewidth": 352.0,
        "description": "br.scrub.ui.1.1 -- Created by Brian Riordan, guaguanco127@gmail.com -- https://github.com/guaguanco127/",
        "boxes": [
            {
                "box": {
                    "fontsize": 12.0,
                    "id": "obj-1",
                    "maxclass": "live.numbox",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "parameter_enable": 1,
                    "patching_rect": [
                        983.0,
                        676.0,
                        54.0,
                        18.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        2.0,
                        72.0,
                        48.0,
                        18.0
                    ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Rate Display",
                            "parameter_mmax": 500.0,
                            "parameter_mmin": -500.0,
                            "parameter_modmode": 3,
                            "parameter_shortname": "Rate",
                            "parameter_type": 0,
                            "parameter_unitstyle": 1,
                            "parameter_invisible": 2
                        }
                    },
                    "varname": "Rate Display"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-signature",
                    "linecount": 2,
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1100.0,
                        15.0,
                        520.0,
                        33.0
                    ],
                    "text": "br.scrub.ui.1.1 -- Created by Brian Riordan, guaguanco127@gmail.com -- https://github.com/guaguanco127/"
                }
            },
            {
                "box": {
                    "comment": "Left In (Signal)",
                    "id": "in-0",
                    "index": 1,
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        "signal"
                    ],
                    "patching_rect": [
                        15.0,
                        15.0,
                        30.0,
                        30.0
                    ]
                }
            },
            {
                "box": {
                    "comment": "Right In (Signal)",
                    "id": "in-1",
                    "index": 2,
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        "signal"
                    ],
                    "patching_rect": [
                        90.0,
                        15.0,
                        30.0,
                        30.0
                    ]
                }
            },
            {
                "box": {
                    "comment": "On (Int) 1 = on, 0 = off: fades out over 20 ms, then stops reading but keeps recording, so turning on plays the last Delay ms at once. Default 1",
                    "id": "in-2",
                    "index": 3,
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        165.0,
                        15.0,
                        30.0,
                        30.0
                    ]
                }
            },
            {
                "box": {
                    "comment": "Rate (Float) -500 - 500. Scrub speed: 1 = normal, 0.5 = half speed, negative = backwards, 0 = stopped. High rates buzz like an oscillator made from your input. The dial is curved (fine near 0); type into the number under it for an exact value. Default 1",
                    "id": "in-3",
                    "index": 4,
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        "float"
                    ],
                    "patching_rect": [
                        240.0,
                        15.0,
                        30.0,
                        30.0
                    ]
                }
            },
            {
                "box": {
                    "comment": "Feedback (Float) 0 - 1. How much old audio is recorded again into each new chunk. Soft-clipped, so even 1 cannot run away (but it gets loud). Default 0",
                    "id": "in-4",
                    "index": 5,
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        "float"
                    ],
                    "patching_rect": [
                        315.0,
                        15.0,
                        30.0,
                        30.0
                    ]
                }
            },
            {
                "box": {
                    "comment": "Source (Int) what is fed back: 0 = Input (the raw old recording, returns two chunks later like an echo), 1 = Output (the scrubbed sound, speed changes pile up). Default 0",
                    "id": "in-5",
                    "index": 6,
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        "float"
                    ],
                    "patching_rect": [
                        390.0,
                        15.0,
                        30.0,
                        30.0
                    ]
                }
            },
            {
                "box": {
                    "comment": "LP (Float) 100 - 20000 Hz. Low-pass on the scrubbed sound and on what is fed back (the dry input is never filtered): darker right away, and each pass gets darker, which tames the Output spiral. 20000 = off. Default 20000",
                    "id": "in-6",
                    "index": 7,
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        "float"
                    ],
                    "patching_rect": [
                        465.0,
                        15.0,
                        30.0,
                        30.0
                    ]
                }
            },
            {
                "box": {
                    "comment": "Delay (Float) 10 - 3000 ms. Chunk length: how much is recorded before the loops rotate. Takes effect at the next chunk. Default 3000",
                    "id": "in-7",
                    "index": 8,
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        "float"
                    ],
                    "patching_rect": [
                        540.0,
                        15.0,
                        30.0,
                        30.0
                    ]
                }
            },
            {
                "box": {
                    "comment": "Ramp (Float) 10 - 1500 ms. Fade at both edges of each recorded chunk (max half the chunk). Short = punchier, more audible loop point. Next chunk. Default 100",
                    "id": "in-8",
                    "index": 9,
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        "float"
                    ],
                    "patching_rect": [
                        615.0,
                        15.0,
                        30.0,
                        30.0
                    ]
                }
            },
            {
                "box": {
                    "comment": "Overlap (Float) 10 - 1500 ms. Crossfade between the newest and the oldest loop when they rotate (max half the chunk). Next chunk. Default 100",
                    "id": "in-9",
                    "index": 10,
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        "float"
                    ],
                    "patching_rect": [
                        690.0,
                        15.0,
                        30.0,
                        30.0
                    ]
                }
            },
            {
                "box": {
                    "comment": "Reset (Bang) restart the chunk being recorded and both loops from their start (ducks 10 ms, no click)",
                    "id": "in-10",
                    "index": 11,
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        765.0,
                        15.0,
                        30.0,
                        30.0
                    ]
                }
            },
            {
                "box": {
                    "comment": "Clear (Bang) silence both loops until new chunks are recorded, and restart like Reset",
                    "id": "in-11",
                    "index": 12,
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        840.0,
                        15.0,
                        30.0,
                        30.0
                    ]
                }
            },
            {
                "box": {
                    "comment": "Dry/Wet (Float) 0 - 1 while On, equal power. 1 = only the scrubbed sound. Default 1",
                    "id": "in-12",
                    "index": 13,
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        915.0,
                        15.0,
                        30.0,
                        30.0
                    ]
                }
            },
            {
                "box": {
                    "comment": "Mix Mode (Int) what you hear while Off: 0 = Thru (the input passes), 1 = Aux (silence). Default 0",
                    "id": "in-13",
                    "index": 14,
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        990.0,
                        15.0,
                        30.0,
                        30.0
                    ]
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-core",
                    "maxclass": "newobj",
                    "numinlets": 14,
                    "numoutlets": 2,
                    "outlettype": [
                        "signal",
                        "signal"
                    ],
                    "patching_rect": [
                        15.0,
                        380.0,
                        1010.0,
                        22.0
                    ],
                    "text": "br.scrub.1.1"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "ctl-on",
                    "maxclass": "live.text",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        ""
                    ],
                    "parameter_enable": 1,
                    "patching_rect": [
                        165.0,
                        60.0,
                        44.0,
                        18.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        48.0,
                        4.0,
                        30.0,
                        18.0
                    ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_enum": [
                                "val1",
                                "val2"
                            ],
                            "parameter_initial": [
                                1
                            ],
                            "parameter_initial_enable": 1,
                            "parameter_longname": "On",
                            "parameter_mmax": 1,
                            "parameter_modmode": 0,
                            "parameter_shortname": "On",
                            "parameter_type": 2
                        }
                    },
                    "text": "Off",
                    "texton": "On",
                    "varname": "On"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "store-on",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        "int"
                    ],
                    "patching_rect": [
                        165.0,
                        120.0,
                        50.0,
                        22.0
                    ],
                    "text": "i 1"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "st-on-t",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "int",
                        "int"
                    ],
                    "patching_rect": [
                        165.0,
                        150.0,
                        40.0,
                        22.0
                    ],
                    "text": "t i i"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "st-on-c",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [
                        "",
                        "int",
                        "int"
                    ],
                    "patching_rect": [
                        185.0,
                        320.0,
                        66.0,
                        22.0
                    ],
                    "text": "change -1"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "st-on-p",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        185.0,
                        348.0,
                        76.0,
                        22.0
                    ],
                    "text": "prepend on"
                }
            },
            {
                "box": {
                    "activeneedlecolor": [
                        1.0,
                        1.0,
                        1.0,
                        1.0
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "ctl-feedback",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "parameter_enable": 1,
                    "patching_rect": [
                        315.0,
                        60.0,
                        44.0,
                        52.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        196.0,
                        26.0,
                        44.0,
                        52.0
                    ],
                    "saved_attribute_attributes": {
                        "activeneedlecolor": {
                            "expression": ""
                        },
                        "textcolor": {
                            "expression": ""
                        },
                        "valueof": {
                            "parameter_initial": [
                                0.0
                            ],
                            "parameter_initial_enable": 1,
                            "parameter_longname": "FB",
                            "parameter_mmax": 1.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "FB",
                            "parameter_type": 0,
                            "parameter_unitstyle": 1
                        }
                    },
                    "textcolor": [
                        1.0,
                        1.0,
                        1.0,
                        1.0
                    ],
                    "varname": "Feedback"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "store-feedback",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        "float"
                    ],
                    "patching_rect": [
                        315.0,
                        120.0,
                        50.0,
                        22.0
                    ],
                    "text": "f 0."
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "st-feedback-t",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "float",
                        "float"
                    ],
                    "patching_rect": [
                        315.0,
                        150.0,
                        40.0,
                        22.0
                    ],
                    "text": "t f f"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "st-feedback-c",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [
                        "",
                        "int",
                        "int"
                    ],
                    "patching_rect": [
                        335.0,
                        260.0,
                        66.0,
                        22.0
                    ],
                    "text": "change 0."
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "st-feedback-p",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        335.0,
                        288.0,
                        124.0,
                        22.0
                    ],
                    "text": "prepend feedback"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "ctl-source",
                    "maxclass": "live.text",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        ""
                    ],
                    "parameter_enable": 1,
                    "patching_rect": [
                        390.0,
                        60.0,
                        44.0,
                        18.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        82.0,
                        4.0,
                        52.0,
                        18.0
                    ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_enum": [
                                "val1",
                                "val2"
                            ],
                            "parameter_initial": [
                                0
                            ],
                            "parameter_initial_enable": 1,
                            "parameter_longname": "Source",
                            "parameter_mmax": 1,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Source",
                            "parameter_type": 2
                        }
                    },
                    "text": "Input",
                    "texton": "Output",
                    "varname": "Source"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "store-source",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        "int"
                    ],
                    "patching_rect": [
                        390.0,
                        120.0,
                        50.0,
                        22.0
                    ],
                    "text": "i 0"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "st-source-t",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "int",
                        "int"
                    ],
                    "patching_rect": [
                        390.0,
                        150.0,
                        40.0,
                        22.0
                    ],
                    "text": "t i i"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "st-source-c",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [
                        "",
                        "int",
                        "int"
                    ],
                    "patching_rect": [
                        410.0,
                        320.0,
                        66.0,
                        22.0
                    ],
                    "text": "change -1"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "st-source-p",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        410.0,
                        348.0,
                        108.0,
                        22.0
                    ],
                    "text": "prepend source"
                }
            },
            {
                "box": {
                    "activeneedlecolor": [
                        1.0,
                        1.0,
                        1.0,
                        1.0
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "ctl-lp",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "parameter_enable": 1,
                    "patching_rect": [
                        465.0,
                        60.0,
                        44.0,
                        52.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        244.0,
                        26.0,
                        44.0,
                        52.0
                    ],
                    "saved_attribute_attributes": {
                        "activeneedlecolor": {
                            "expression": ""
                        },
                        "textcolor": {
                            "expression": ""
                        },
                        "valueof": {
                            "parameter_exponent": 4.0,
                            "parameter_initial": [
                                20000.0
                            ],
                            "parameter_initial_enable": 1,
                            "parameter_longname": "LP",
                            "parameter_mmax": 20000.0,
                            "parameter_mmin": 100.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "LP",
                            "parameter_type": 0,
                            "parameter_unitstyle": 3
                        }
                    },
                    "textcolor": [
                        1.0,
                        1.0,
                        1.0,
                        1.0
                    ],
                    "varname": "LP"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "store-lp",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        "float"
                    ],
                    "patching_rect": [
                        465.0,
                        120.0,
                        52.0,
                        22.0
                    ],
                    "text": "f 20000."
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "st-lp-t",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "float",
                        "float"
                    ],
                    "patching_rect": [
                        465.0,
                        150.0,
                        40.0,
                        22.0
                    ],
                    "text": "t f f"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "st-lp-c",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [
                        "",
                        "int",
                        "int"
                    ],
                    "patching_rect": [
                        485.0,
                        200.0,
                        66.0,
                        22.0
                    ],
                    "text": "change 0."
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "st-lp-p",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        485.0,
                        228.0,
                        76.0,
                        22.0
                    ],
                    "text": "prepend lp"
                }
            },
            {
                "box": {
                    "activeneedlecolor": [
                        1.0,
                        1.0,
                        1.0,
                        1.0
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "ctl-delay",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "parameter_enable": 1,
                    "patching_rect": [
                        540.0,
                        60.0,
                        44.0,
                        52.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        52.0,
                        26.0,
                        44.0,
                        52.0
                    ],
                    "saved_attribute_attributes": {
                        "activeneedlecolor": {
                            "expression": ""
                        },
                        "textcolor": {
                            "expression": ""
                        },
                        "valueof": {
                            "parameter_exponent": 3.0,
                            "parameter_initial": [
                                3000.0
                            ],
                            "parameter_initial_enable": 1,
                            "parameter_longname": "Delay",
                            "parameter_mmax": 3000.0,
                            "parameter_mmin": 10.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Delay",
                            "parameter_type": 0,
                            "parameter_unitstyle": 2
                        }
                    },
                    "textcolor": [
                        1.0,
                        1.0,
                        1.0,
                        1.0
                    ],
                    "varname": "Delay"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "store-delay",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        "float"
                    ],
                    "patching_rect": [
                        540.0,
                        120.0,
                        50.0,
                        22.0
                    ],
                    "text": "f 3000."
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "st-delay-t",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "float",
                        "float"
                    ],
                    "patching_rect": [
                        540.0,
                        150.0,
                        40.0,
                        22.0
                    ],
                    "text": "t f f"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "st-delay-c",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [
                        "",
                        "int",
                        "int"
                    ],
                    "patching_rect": [
                        560.0,
                        260.0,
                        66.0,
                        22.0
                    ],
                    "text": "change 0."
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "st-delay-p",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        560.0,
                        288.0,
                        100.0,
                        22.0
                    ],
                    "text": "prepend delay"
                }
            },
            {
                "box": {
                    "activeneedlecolor": [
                        1.0,
                        1.0,
                        1.0,
                        1.0
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "ctl-ramp",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "parameter_enable": 1,
                    "patching_rect": [
                        615.0,
                        60.0,
                        44.0,
                        52.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        100.0,
                        26.0,
                        44.0,
                        52.0
                    ],
                    "saved_attribute_attributes": {
                        "activeneedlecolor": {
                            "expression": ""
                        },
                        "textcolor": {
                            "expression": ""
                        },
                        "valueof": {
                            "parameter_exponent": 2.0,
                            "parameter_initial": [
                                100.0
                            ],
                            "parameter_initial_enable": 1,
                            "parameter_longname": "Ramp",
                            "parameter_mmax": 1500.0,
                            "parameter_mmin": 10.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Ramp",
                            "parameter_type": 0,
                            "parameter_unitstyle": 2
                        }
                    },
                    "textcolor": [
                        1.0,
                        1.0,
                        1.0,
                        1.0
                    ],
                    "varname": "Ramp"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "store-ramp",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        "float"
                    ],
                    "patching_rect": [
                        615.0,
                        120.0,
                        50.0,
                        22.0
                    ],
                    "text": "f 100."
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "st-ramp-t",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "float",
                        "float"
                    ],
                    "patching_rect": [
                        615.0,
                        150.0,
                        40.0,
                        22.0
                    ],
                    "text": "t f f"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "st-ramp-c",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [
                        "",
                        "int",
                        "int"
                    ],
                    "patching_rect": [
                        635.0,
                        320.0,
                        66.0,
                        22.0
                    ],
                    "text": "change 0."
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "st-ramp-p",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        635.0,
                        348.0,
                        92.0,
                        22.0
                    ],
                    "text": "prepend ramp"
                }
            },
            {
                "box": {
                    "activeneedlecolor": [
                        1.0,
                        1.0,
                        1.0,
                        1.0
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "ctl-overlap",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "parameter_enable": 1,
                    "patching_rect": [
                        690.0,
                        60.0,
                        44.0,
                        52.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        148.0,
                        26.0,
                        44.0,
                        52.0
                    ],
                    "saved_attribute_attributes": {
                        "activeneedlecolor": {
                            "expression": ""
                        },
                        "textcolor": {
                            "expression": ""
                        },
                        "valueof": {
                            "parameter_exponent": 2.0,
                            "parameter_initial": [
                                100.0
                            ],
                            "parameter_initial_enable": 1,
                            "parameter_longname": "Overlap",
                            "parameter_mmax": 1500.0,
                            "parameter_mmin": 10.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Overlap",
                            "parameter_type": 0,
                            "parameter_unitstyle": 2
                        }
                    },
                    "textcolor": [
                        1.0,
                        1.0,
                        1.0,
                        1.0
                    ],
                    "varname": "Overlap"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "store-overlap",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        "float"
                    ],
                    "patching_rect": [
                        690.0,
                        120.0,
                        50.0,
                        22.0
                    ],
                    "text": "f 100."
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "st-overlap-t",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "float",
                        "float"
                    ],
                    "patching_rect": [
                        690.0,
                        150.0,
                        40.0,
                        22.0
                    ],
                    "text": "t f f"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "st-overlap-c",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [
                        "",
                        "int",
                        "int"
                    ],
                    "patching_rect": [
                        710.0,
                        200.0,
                        66.0,
                        22.0
                    ],
                    "text": "change 0."
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "st-overlap-p",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        710.0,
                        228.0,
                        116.0,
                        22.0
                    ],
                    "text": "prepend overlap"
                }
            },
            {
                "box": {
                    "activeneedlecolor": [
                        1.0,
                        1.0,
                        1.0,
                        1.0
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "ctl-drywet",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "parameter_enable": 1,
                    "patching_rect": [
                        915.0,
                        60.0,
                        44.0,
                        52.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        292.0,
                        26.0,
                        44.0,
                        52.0
                    ],
                    "saved_attribute_attributes": {
                        "activeneedlecolor": {
                            "expression": ""
                        },
                        "textcolor": {
                            "expression": ""
                        },
                        "valueof": {
                            "parameter_initial": [
                                1.0
                            ],
                            "parameter_initial_enable": 1,
                            "parameter_longname": "Dry/Wet",
                            "parameter_mmax": 1.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Dry/Wet",
                            "parameter_type": 0,
                            "parameter_unitstyle": 1
                        }
                    },
                    "textcolor": [
                        1.0,
                        1.0,
                        1.0,
                        1.0
                    ],
                    "varname": "Dry/Wet"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "store-drywet",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        "float"
                    ],
                    "patching_rect": [
                        915.0,
                        120.0,
                        50.0,
                        22.0
                    ],
                    "text": "f 1."
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "st-drywet-t",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "float",
                        "float"
                    ],
                    "patching_rect": [
                        915.0,
                        150.0,
                        40.0,
                        22.0
                    ],
                    "text": "t f f"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "st-drywet-c",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [
                        "",
                        "int",
                        "int"
                    ],
                    "patching_rect": [
                        935.0,
                        200.0,
                        66.0,
                        22.0
                    ],
                    "text": "change 0."
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "st-drywet-p",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        935.0,
                        228.0,
                        108.0,
                        22.0
                    ],
                    "text": "prepend drywet"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "ctl-mode",
                    "maxclass": "live.text",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        ""
                    ],
                    "parameter_enable": 1,
                    "patching_rect": [
                        990.0,
                        60.0,
                        44.0,
                        18.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        300.0,
                        4.0,
                        40.0,
                        18.0
                    ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_enum": [
                                "val1",
                                "val2"
                            ],
                            "parameter_initial": [
                                0
                            ],
                            "parameter_initial_enable": 1,
                            "parameter_longname": "Mix Mode",
                            "parameter_mmax": 1,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Mix Mode",
                            "parameter_type": 2
                        }
                    },
                    "text": "Thru",
                    "texton": "Aux",
                    "varname": "Mix Mode"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "store-mode",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        "int"
                    ],
                    "patching_rect": [
                        990.0,
                        120.0,
                        50.0,
                        22.0
                    ],
                    "text": "i 0"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "st-mode-t",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "int",
                        "int"
                    ],
                    "patching_rect": [
                        990.0,
                        150.0,
                        40.0,
                        22.0
                    ],
                    "text": "t i i"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "st-mode-c",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [
                        "",
                        "int",
                        "int"
                    ],
                    "patching_rect": [
                        1010.0,
                        260.0,
                        66.0,
                        22.0
                    ],
                    "text": "change -1"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "st-mode-p",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        1010.0,
                        288.0,
                        92.0,
                        22.0
                    ],
                    "text": "prepend mode"
                }
            },
            {
                "box": {
                    "activeneedlecolor": [
                        1.0,
                        1.0,
                        1.0,
                        1.0
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "ctl-rate",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "parameter_enable": 1,
                    "patching_rect": [
                        240.0,
                        60.0,
                        44.0,
                        41.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        4.0,
                        26.0,
                        44.0,
                        41.0
                    ],
                    "saved_attribute_attributes": {
                        "activeneedlecolor": {
                            "expression": ""
                        },
                        "textcolor": {
                            "expression": ""
                        },
                        "valueof": {
                            "parameter_initial": [
                                0.2117290786085244
                            ],
                            "parameter_initial_enable": 1,
                            "parameter_longname": "Rate",
                            "parameter_mmax": 1.0,
                            "parameter_mmin": -1.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Rate",
                            "parameter_type": 0,
                            "parameter_unitstyle": 1
                        }
                    },
                    "shownumber": 0,
                    "textcolor": [
                        1.0,
                        1.0,
                        1.0,
                        1.0
                    ],
                    "varname": "Rate"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "rate-clip",
                    "maxclass": "newobj",
                    "numinlets": 3,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        1100.0,
                        440.0,
                        95.0,
                        22.0
                    ],
                    "text": "clip -500. 500."
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "rate-inv",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        1100.0,
                        470.0,
                        300.0,
                        22.0
                    ],
                    "text": "expr log(1.+4.*abs($f1))/log(2001.)*(($f1>=0.)*2.-1.)"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "rate-curve",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        1100.0,
                        500.0,
                        420.0,
                        22.0
                    ],
                    "text": "expr floor((0.25*(pow(2001.\\, abs($f1))-1.)*(($f1>=0.)*2.-1.))*1000.+0.5)/1000."
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "store-rate",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        "float"
                    ],
                    "patching_rect": [
                        240.0,
                        150.0,
                        50.0,
                        22.0
                    ],
                    "text": "f 1."
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "st-rate-t",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [
                        "float",
                        "float",
                        "float"
                    ],
                    "patching_rect": [
                        240.0,
                        178.0,
                        50.0,
                        22.0
                    ],
                    "text": "t f f f"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "st-rate-c",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [
                        "",
                        "int",
                        "int"
                    ],
                    "patching_rect": [
                        260.0,
                        200.0,
                        66.0,
                        22.0
                    ],
                    "text": "change 0."
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "st-rate-p",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        260.0,
                        228.0,
                        100.0,
                        22.0
                    ],
                    "text": "prepend rate"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "rate-set",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        1100.0,
                        640.0,
                        80.0,
                        22.0
                    ],
                    "text": "prepend set"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "rate-c1",
                    "linecount": 6,
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1100.0,
                        530.0,
                        360.0,
                        87.0
                    ],
                    "text": "Rate dial = a POSITION -1..1. curve: rate = sign x 0.25 x (2001^|pos| - 1), rounded to 0.001: 1 sits at 21 % of a side, 10 at 49 %, 100 at 79 %, 500 at the end. inverse turns a typed rate (inlet or the number box) back into a position. The Rate Display (live.numbox, Hidden: not automated, not stored) only displays a drag ([prepend set] never sends), so nothing loops."
                }
            },
            {
                "box": {
                    "id": "ctl-reset",
                    "maxclass": "live.button",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "parameter_enable": 1,
                    "patching_rect": [
                        765.0,
                        60.0,
                        20.0,
                        20.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        140.0,
                        3.0,
                        20.0,
                        20.0
                    ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_enum": [
                                "off",
                                "on"
                            ],
                            "parameter_longname": "Reset",
                            "parameter_mmax": 1,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Reset",
                            "parameter_type": 2
                        }
                    },
                    "varname": "Reset"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "lbl-reset",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        787.0,
                        60.0,
                        40.0,
                        20.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        162.0,
                        3.0,
                        40.0,
                        20.0
                    ],
                    "text": "Reset",
                    "textcolor": [
                        1.0,
                        1.0,
                        1.0,
                        1.0
                    ]
                }
            },
            {
                "box": {
                    "id": "ctl-clear",
                    "maxclass": "live.button",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "parameter_enable": 1,
                    "patching_rect": [
                        840.0,
                        60.0,
                        20.0,
                        20.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        202.0,
                        3.0,
                        20.0,
                        20.0
                    ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_enum": [
                                "off",
                                "on"
                            ],
                            "parameter_longname": "Clear",
                            "parameter_mmax": 1,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Clear",
                            "parameter_type": 2
                        }
                    },
                    "varname": "Clear"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "lbl-clear",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        862.0,
                        60.0,
                        40.0,
                        20.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        224.0,
                        3.0,
                        37.0,
                        20.0
                    ],
                    "text": "Clear",
                    "textcolor": [
                        1.0,
                        1.0,
                        1.0,
                        1.0
                    ]
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-rc",
                    "linecount": 2,
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        765.0,
                        90.0,
                        182.0,
                        33.0
                    ],
                    "text": "Reset and Clear are actions, not settings: no store, not in State"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-lb",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        "bang"
                    ],
                    "patching_rect": [
                        1120.0,
                        150.0,
                        72.0,
                        22.0
                    ],
                    "text": "loadbang"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-dl",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        1120.0,
                        175.0,
                        72.0,
                        22.0
                    ],
                    "text": "deferlow"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-tbs",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 10,
                    "outlettype": [
                        "bang",
                        "bang",
                        "bang",
                        "bang",
                        "bang",
                        "bang",
                        "bang",
                        "bang",
                        "bang",
                        "bang"
                    ],
                    "patching_rect": [
                        1120.0,
                        200.0,
                        230.0,
                        22.0
                    ],
                    "text": "t b b b b b b b b b b"
                }
            },
            {
                "box": {
                    "comment": "Left Out (Signal)",
                    "id": "out-0",
                    "index": 1,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        15.0,
                        440.0,
                        30.0,
                        30.0
                    ]
                }
            },
            {
                "box": {
                    "comment": "Right Out (Signal)",
                    "id": "out-1",
                    "index": 2,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        105.0,
                        440.0,
                        30.0,
                        30.0
                    ]
                }
            },
            {
                "box": {
                    "comment": "State (Message): on, rate, feedback, source, lp, delay, ramp, overlap, drywet, mode, sent the moment a control changes. Pick them out by name: [route on rate feedback source lp delay ramp overlap drywet mode]",
                    "id": "out-state",
                    "index": 3,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1005.0,
                        440.0,
                        30.0,
                        30.0
                    ]
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-why",
                    "linecount": 4,
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1100.0,
                        55.0,
                        414.0,
                        60.0
                    ],
                    "text": "[br.scrub.1.1] is the real object: the gen~ lives inside it. This file only adds the panel, keeps each control's value in an [f]/[i] and re-sends them all at load (deferlow), and reports changes on the State outlet as <name> <value>."
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-reset",
                    "linecount": 2,
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1160.0,
                        255.0,
                        460.0,
                        33.0
                    ],
                    "text": "Dials: hold Shift while dragging for fine steps; double-click a dial to type a value (Rate: type into the number under it)."
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "lbl-title",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1106.0,
                        300.0,
                        70.0,
                        20.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        2.0,
                        3.0,
                        44.0,
                        20.0
                    ],
                    "text": "scrub",
                    "textcolor": [
                        1.0,
                        1.0,
                        1.0,
                        1.0
                    ]
                }
            },
            {
                "box": {
                    "annotation": "br.scrub.ui.1.1 -- Created by Brian Riordan, guaguanco127@gmail.com -- https://github.com/guaguanco127/",
                    "background": 1,
                    "bgcolor": [
                        0.0,
                        0.0,
                        0.0,
                        1.0
                    ],
                    "bordercolor": [
                        0.0,
                        0.0,
                        0.0,
                        1.0
                    ],
                    "hint": "br.scrub.ui.1.1 -- Created by Brian Riordan, guaguanco127@gmail.com -- https://github.com/guaguanco127/",
                    "id": "obj-panel",
                    "maxclass": "panel",
                    "mode": 0,
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1280.0,
                        300.0,
                        128.0,
                        128.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        0.0,
                        0.0,
                        352.0,
                        96.0
                    ],
                    "rounded": 7
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [
                        "obj-core",
                        11
                    ],
                    "source": [
                        "ctl-clear",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "store-delay",
                        0
                    ],
                    "source": [
                        "ctl-delay",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "store-drywet",
                        0
                    ],
                    "source": [
                        "ctl-drywet",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "store-feedback",
                        0
                    ],
                    "source": [
                        "ctl-feedback",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "store-lp",
                        0
                    ],
                    "source": [
                        "ctl-lp",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "store-mode",
                        0
                    ],
                    "source": [
                        "ctl-mode",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "store-on",
                        0
                    ],
                    "source": [
                        "ctl-on",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "store-overlap",
                        0
                    ],
                    "source": [
                        "ctl-overlap",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "store-ramp",
                        0
                    ],
                    "source": [
                        "ctl-ramp",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "rate-curve",
                        0
                    ],
                    "source": [
                        "ctl-rate",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-core",
                        10
                    ],
                    "source": [
                        "ctl-reset",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "store-source",
                        0
                    ],
                    "source": [
                        "ctl-source",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-core",
                        0
                    ],
                    "source": [
                        "in-0",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-core",
                        1
                    ],
                    "source": [
                        "in-1",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-core",
                        10
                    ],
                    "source": [
                        "in-10",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-core",
                        11
                    ],
                    "source": [
                        "in-11",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "ctl-drywet",
                        0
                    ],
                    "source": [
                        "in-12",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "ctl-mode",
                        0
                    ],
                    "source": [
                        "in-13",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "ctl-on",
                        0
                    ],
                    "source": [
                        "in-2",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "rate-clip",
                        0
                    ],
                    "source": [
                        "in-3",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "ctl-feedback",
                        0
                    ],
                    "source": [
                        "in-4",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "ctl-source",
                        0
                    ],
                    "source": [
                        "in-5",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "ctl-lp",
                        0
                    ],
                    "source": [
                        "in-6",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "ctl-delay",
                        0
                    ],
                    "source": [
                        "in-7",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "ctl-ramp",
                        0
                    ],
                    "source": [
                        "in-8",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "ctl-overlap",
                        0
                    ],
                    "source": [
                        "in-9",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "rate-clip",
                        0
                    ],
                    "source": [
                        "obj-1",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "out-0",
                        0
                    ],
                    "source": [
                        "obj-core",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "out-1",
                        0
                    ],
                    "source": [
                        "obj-core",
                        1
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-tbs",
                        0
                    ],
                    "source": [
                        "obj-dl",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-dl",
                        0
                    ],
                    "source": [
                        "obj-lb",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "store-delay",
                        0
                    ],
                    "source": [
                        "obj-tbs",
                        5
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "store-drywet",
                        0
                    ],
                    "source": [
                        "obj-tbs",
                        8
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "store-feedback",
                        0
                    ],
                    "source": [
                        "obj-tbs",
                        2
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "store-lp",
                        0
                    ],
                    "source": [
                        "obj-tbs",
                        4
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "store-mode",
                        0
                    ],
                    "source": [
                        "obj-tbs",
                        9
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "store-on",
                        0
                    ],
                    "source": [
                        "obj-tbs",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "store-overlap",
                        0
                    ],
                    "source": [
                        "obj-tbs",
                        7
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "store-ramp",
                        0
                    ],
                    "source": [
                        "obj-tbs",
                        6
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "store-rate",
                        0
                    ],
                    "source": [
                        "obj-tbs",
                        1
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "store-source",
                        0
                    ],
                    "source": [
                        "obj-tbs",
                        3
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "rate-inv",
                        0
                    ],
                    "source": [
                        "rate-clip",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "store-rate",
                        0
                    ],
                    "source": [
                        "rate-curve",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "ctl-rate",
                        0
                    ],
                    "source": [
                        "rate-inv",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-1",
                        0
                    ],
                    "source": [
                        "rate-set",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "st-delay-p",
                        0
                    ],
                    "source": [
                        "st-delay-c",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "out-state",
                        0
                    ],
                    "source": [
                        "st-delay-p",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-core",
                        7
                    ],
                    "source": [
                        "st-delay-t",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "st-delay-c",
                        0
                    ],
                    "source": [
                        "st-delay-t",
                        1
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "st-drywet-p",
                        0
                    ],
                    "source": [
                        "st-drywet-c",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "out-state",
                        0
                    ],
                    "source": [
                        "st-drywet-p",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-core",
                        12
                    ],
                    "source": [
                        "st-drywet-t",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "st-drywet-c",
                        0
                    ],
                    "source": [
                        "st-drywet-t",
                        1
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "st-feedback-p",
                        0
                    ],
                    "source": [
                        "st-feedback-c",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "out-state",
                        0
                    ],
                    "source": [
                        "st-feedback-p",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-core",
                        4
                    ],
                    "source": [
                        "st-feedback-t",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "st-feedback-c",
                        0
                    ],
                    "source": [
                        "st-feedback-t",
                        1
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "st-lp-p",
                        0
                    ],
                    "source": [
                        "st-lp-c",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "out-state",
                        0
                    ],
                    "source": [
                        "st-lp-p",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-core",
                        6
                    ],
                    "source": [
                        "st-lp-t",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "st-lp-c",
                        0
                    ],
                    "source": [
                        "st-lp-t",
                        1
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "st-mode-p",
                        0
                    ],
                    "source": [
                        "st-mode-c",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "out-state",
                        0
                    ],
                    "source": [
                        "st-mode-p",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-core",
                        13
                    ],
                    "source": [
                        "st-mode-t",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "st-mode-c",
                        0
                    ],
                    "source": [
                        "st-mode-t",
                        1
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "st-on-p",
                        0
                    ],
                    "source": [
                        "st-on-c",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "out-state",
                        0
                    ],
                    "source": [
                        "st-on-p",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-core",
                        2
                    ],
                    "source": [
                        "st-on-t",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "st-on-c",
                        0
                    ],
                    "source": [
                        "st-on-t",
                        1
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "st-overlap-p",
                        0
                    ],
                    "source": [
                        "st-overlap-c",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "out-state",
                        0
                    ],
                    "source": [
                        "st-overlap-p",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-core",
                        9
                    ],
                    "source": [
                        "st-overlap-t",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "st-overlap-c",
                        0
                    ],
                    "source": [
                        "st-overlap-t",
                        1
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "st-ramp-p",
                        0
                    ],
                    "source": [
                        "st-ramp-c",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "out-state",
                        0
                    ],
                    "source": [
                        "st-ramp-p",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-core",
                        8
                    ],
                    "source": [
                        "st-ramp-t",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "st-ramp-c",
                        0
                    ],
                    "source": [
                        "st-ramp-t",
                        1
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "st-rate-p",
                        0
                    ],
                    "source": [
                        "st-rate-c",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "out-state",
                        0
                    ],
                    "source": [
                        "st-rate-p",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-core",
                        3
                    ],
                    "source": [
                        "st-rate-t",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "rate-set",
                        0
                    ],
                    "source": [
                        "st-rate-t",
                        2
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "st-rate-c",
                        0
                    ],
                    "source": [
                        "st-rate-t",
                        1
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "st-source-p",
                        0
                    ],
                    "source": [
                        "st-source-c",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "out-state",
                        0
                    ],
                    "source": [
                        "st-source-p",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-core",
                        5
                    ],
                    "source": [
                        "st-source-t",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "st-source-c",
                        0
                    ],
                    "source": [
                        "st-source-t",
                        1
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "st-delay-t",
                        0
                    ],
                    "source": [
                        "store-delay",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "st-drywet-t",
                        0
                    ],
                    "source": [
                        "store-drywet",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "st-feedback-t",
                        0
                    ],
                    "source": [
                        "store-feedback",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "st-lp-t",
                        0
                    ],
                    "source": [
                        "store-lp",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "st-mode-t",
                        0
                    ],
                    "source": [
                        "store-mode",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "st-on-t",
                        0
                    ],
                    "source": [
                        "store-on",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "st-overlap-t",
                        0
                    ],
                    "source": [
                        "store-overlap",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "st-ramp-t",
                        0
                    ],
                    "source": [
                        "store-ramp",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "st-rate-t",
                        0
                    ],
                    "source": [
                        "store-rate",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "st-source-t",
                        0
                    ],
                    "source": [
                        "store-source",
                        0
                    ]
                }
            }
        ]
    }
}