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
   40,
   60,
   1600,
   1000
  ],
  "openinpresentation": 0,
  "default_fontsize": 12.0,
  "autosave": 0,
  "boxes": [
   {
    "box": {
     "id": "obj-1",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      30,
      14,
      1000,
      20
     ],
     "text": "風雨殿 Temple of Wind and Rain · OMT Site 殿境 — R1 (Max 9). Wind, rain and sun play the building; this patch is its sound, by the page's own rules.",
     "fontsize": 14
    }
   },
   {
    "box": {
     "id": "obj-2",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      30,
      38,
      1200,
      20
     ],
     "text": "1  Turn audio on (the speaker).   2  Click Begin.   3  Choose a scene, or leave the season and hour to the calendar and the clock.   4  Day sweep plays 24 hours in 4 minutes.   5  Record a take: open, then toggle.",
     "fontsize": 11
    }
   },
   {
    "box": {
     "id": "obj-3",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 7,
     "patching_rect": [
      330,
      300,
      500,
      22
     ],
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "text": "v8 om.temple.planner.js"
    }
   },
   {
    "box": {
     "id": "obj-4",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      330,
      268,
      860,
      20
     ],
     "text": "om.temple.planner — the page's own rules: the weather arc (long swells; wind leads, rain follows), gusts by the 時辰, the voice model, gathered drops choosing their bars. [D] mappings of [M] clock and [T] seasons.",
     "fontsize": 10
    }
   },
   {
    "box": {
     "id": "obj-5",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      30,
      90,
      24,
      24
     ],
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "obj-6",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      58,
      92,
      60,
      20
     ],
     "text": "Begin",
     "fontsize": 12
    }
   },
   {
    "box": {
     "id": "obj-7",
     "maxclass": "newobj",
     "numinlets": 3,
     "numoutlets": 3,
     "patching_rect": [
      30,
      130,
      60,
      22
     ],
     "outlettype": [
      "bang",
      "bang",
      ""
     ],
     "text": "sel 1 0"
    }
   },
   {
    "box": {
     "id": "obj-8",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      30,
      162,
      51,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "start"
    }
   },
   {
    "box": {
     "id": "obj-9",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      90,
      162,
      44,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "stop"
    }
   },
   {
    "box": {
     "id": "obj-10",
     "maxclass": "ezdac~",
     "numinlets": 2,
     "numoutlets": 0,
     "patching_rect": [
      140,
      84,
      44,
      44
     ]
    }
   },
   {
    "box": {
     "id": "obj-11",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 4,
     "patching_rect": [
      200,
      92,
      80,
      22
     ],
     "outlettype": [
      "int",
      "float",
      "int",
      "int"
     ],
     "text": "dspstate~"
    }
   },
   {
    "box": {
     "id": "obj-12",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      200,
      62,
      60,
      22
     ],
     "outlettype": [
      "bang"
     ],
     "text": "loadbang"
    }
   },
   {
    "box": {
     "id": "obj-13",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      200,
      124,
      80,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend sr"
    }
   },
   {
    "box": {
     "id": "obj-14",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      330,
      84,
      260,
      18
     ],
     "text": "Scenes (season, hour, rain, sun)",
     "fontsize": 10
    }
   },
   {
    "box": {
     "id": "obj-15",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      330,
      104,
      250,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "season 0, hour 5.5, rainon 1, sunon 0"
    }
   },
   {
    "box": {
     "id": "obj-16",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      586,
      104,
      200,
      18
     ],
     "text": "spring dawn · 震 E",
     "fontsize": 10
    }
   },
   {
    "box": {
     "id": "obj-17",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      330,
      130,
      250,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "season 1, hour 12, rainon 1, sunon 1"
    }
   },
   {
    "box": {
     "id": "obj-18",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      586,
      130,
      200,
      18
     ],
     "text": "summer noon · 巽 SE",
     "fontsize": 10
    }
   },
   {
    "box": {
     "id": "obj-19",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      330,
      156,
      250,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "season 2, hour 18, rainon 1, sunon 1"
    }
   },
   {
    "box": {
     "id": "obj-20",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      586,
      156,
      200,
      18
     ],
     "text": "autumn dusk · 兌 W",
     "fontsize": 10
    }
   },
   {
    "box": {
     "id": "obj-21",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      330,
      182,
      250,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "season 3, hour 1, rainon 0, sunon 0"
    }
   },
   {
    "box": {
     "id": "obj-22",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      586,
      182,
      200,
      18
     ],
     "text": "winter night · 乾 NW",
     "fontsize": 10
    }
   },
   {
    "box": {
     "id": "obj-23",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      330,
      208,
      250,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "season -1, hour -1"
    }
   },
   {
    "box": {
     "id": "obj-24",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      586,
      208,
      200,
      18
     ],
     "text": "by the calendar and the clock",
     "fontsize": 10
    }
   },
   {
    "box": {
     "id": "obj-25",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      820,
      120,
      20,
      20
     ],
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "obj-26",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      844,
      120,
      160,
      18
     ],
     "text": "Rain",
     "fontsize": 10
    }
   },
   {
    "box": {
     "id": "obj-27",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      820,
      94,
      70,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "loadmess 1"
    }
   },
   {
    "box": {
     "id": "obj-28",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      820,
      146,
      110,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend rainon"
    }
   },
   {
    "box": {
     "id": "obj-29",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      940,
      120,
      20,
      20
     ],
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "obj-30",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      964,
      120,
      160,
      18
     ],
     "text": "Sun (the slow beat on 110)",
     "fontsize": 10
    }
   },
   {
    "box": {
     "id": "obj-31",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      940,
      94,
      70,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "loadmess 1"
    }
   },
   {
    "box": {
     "id": "obj-32",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      940,
      146,
      110,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend sunon"
    }
   },
   {
    "box": {
     "id": "obj-33",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      820,
      200,
      20,
      20
     ],
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "obj-34",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      844,
      200,
      160,
      18
     ],
     "text": "Day sweep (24 h in 4 min)",
     "fontsize": 10
    }
   },
   {
    "box": {
     "id": "obj-35",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      820,
      174,
      70,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "loadmess 0"
    }
   },
   {
    "box": {
     "id": "obj-36",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      820,
      226,
      110,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend sweep"
    }
   },
   {
    "box": {
     "id": "obj-37",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      1000,
      200,
      79,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "seed 4242"
    }
   },
   {
    "box": {
     "id": "obj-38",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1080,
      200,
      200,
      18
     ],
     "text": "a fixed seed repeats a performance",
     "fontsize": 10
    }
   },
   {
    "box": {
     "id": "obj-39",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1130,
      84,
      330,
      18
     ],
     "text": "The future site — real sensors. Nothing sends to these names yet.",
     "fontsize": 10
    }
   },
   {
    "box": {
     "id": "obj-40",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "patching_rect": [
      1130,
      108,
      120,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "r temple.wind.kmh"
    }
   },
   {
    "box": {
     "id": "obj-41",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      1260,
      108,
      120,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend wind_kmh"
    }
   },
   {
    "box": {
     "id": "obj-42",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1386,
      108,
      180,
      18
     ],
     "text": "wind at the wall, km/h",
     "fontsize": 10
    }
   },
   {
    "box": {
     "id": "obj-43",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "patching_rect": [
      1130,
      138,
      120,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "r temple.rain.mmh"
    }
   },
   {
    "box": {
     "id": "obj-44",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      1260,
      138,
      120,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend rain_mmh"
    }
   },
   {
    "box": {
     "id": "obj-45",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1386,
      138,
      180,
      18
     ],
     "text": "rainfall, mm/h",
     "fontsize": 10
    }
   },
   {
    "box": {
     "id": "obj-46",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "patching_rect": [
      1130,
      168,
      120,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "r temple.light"
    }
   },
   {
    "box": {
     "id": "obj-47",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      1260,
      168,
      120,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend light"
    }
   },
   {
    "box": {
     "id": "obj-48",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1386,
      168,
      180,
      18
     ],
     "text": "sun on the south face, 0–1",
     "fontsize": 10
    }
   },
   {
    "box": {
     "id": "obj-49",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      1130,
      200,
      79,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "sensors 0"
    }
   },
   {
    "box": {
     "id": "obj-50",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1206,
      200,
      200,
      18
     ],
     "text": "back to the page's own weather",
     "fontsize": 10
    }
   },
   {
    "box": {
     "id": "obj-51",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      330,
      340,
      620,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "status"
    }
   },
   {
    "box": {
     "id": "obj-52",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      960,
      340,
      80,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend set"
    }
   },
   {
    "box": {
     "id": "obj-53",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      30,
      420,
      220,
      22
     ],
     "outlettype": [
      "signal",
      "signal",
      "signal"
     ],
     "text": "gen~ @title temple.pedal",
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 1,
       "revision": 4,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "dsp.gen",
      "rect": [
       60,
       80,
       1000,
       760
      ],
      "boxes": [
       {
        "box": {
         "id": "obj-1",
         "maxclass": "codebox",
         "numinlets": 1,
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          ""
         ],
         "patching_rect": [
          40,
          80,
          900,
          560
         ],
         "code": "// temple.pedal.genexpr — the low A every wind face shares: 55 and 110 Hz, and the sun-warmed chamber a few cents above 110 (離, the slow beat)\n// Generated by tools/build_gen.py from the 風雨殿 page's signal graph (omt/ultra/). Edit the builder, not this file.\n// Params ending _t/_k are a target and its one-pole coefficient, sent by the planner (om.temple.planner.js).\n// in:  none\n// out: out1 pedalL, out2 pedalR, out3 pedalMono\n\nHistory rs1(1993);\nParam p0_L_t(0.0);\nParam p0_L_k(0);\nHistory h_p0_L(0.0);\nParam p0_B_t(0.0);\nParam p0_B_k(0);\nHistory h_p0_B(0.0);\nParam p0_E_t(0.0);\nParam p0_E_k(0);\nHistory h_p0_E(0.0);\nParam p0_d_t(0.0);\nParam p0_d_k(0);\nHistory h_p0_d(0.0);\nHistory p0ph(0);\nHistory p0ph2(0);\nHistory p0r(1);\nHistory p0r2(1);\nHistory bq2x1(0);\nHistory bq2x2(0);\nHistory bq2y1(0);\nHistory bq2y2(0);\nHistory bq2b0(0);\nHistory bq2b1(0);\nHistory bq2b2(0);\nHistory bq2a1(0);\nHistory bq2a2(0);\nHistory bq3x1(0);\nHistory bq3x2(0);\nHistory bq3y1(0);\nHistory bq3y2(0);\nHistory bq3b0(0);\nHistory bq3b1(0);\nHistory bq3b2(0);\nHistory bq3a1(0);\nHistory bq3a2(0);\nParam p1_L_t(0.0);\nParam p1_L_k(0);\nHistory h_p1_L(0.0);\nParam p1_B_t(0.0);\nParam p1_B_k(0);\nHistory h_p1_B(0.0);\nParam p1_E_t(0.0);\nParam p1_E_k(0);\nHistory h_p1_E(0.0);\nParam p1_d_t(0.0);\nParam p1_d_k(0);\nHistory h_p1_d(0.0);\nHistory p1ph(0);\nHistory p1ph2(0);\nHistory p1r(1);\nHistory p1r2(1);\nHistory bq4x1(0);\nHistory bq4x2(0);\nHistory bq4y1(0);\nHistory bq4y2(0);\nHistory bq4b0(0);\nHistory bq4b1(0);\nHistory bq4b2(0);\nHistory bq4a1(0);\nHistory bq4a2(0);\nHistory bq5x1(0);\nHistory bq5x2(0);\nHistory bq5y1(0);\nHistory bq5y2(0);\nHistory bq5b0(0);\nHistory bq5b1(0);\nHistory bq5b2(0);\nHistory bq5a1(0);\nHistory bq5a2(0);\nParam p2_L_t(0.0);\nParam p2_L_k(0);\nHistory h_p2_L(0.0);\nParam p2_B_t(0.0);\nParam p2_B_k(0);\nHistory h_p2_B(0.0);\nParam p2_E_t(0.0);\nParam p2_E_k(0);\nHistory h_p2_E(0.0);\nParam p2_d_t(0.0);\nParam p2_d_k(0);\nHistory h_p2_d(0.0);\nHistory p2ph(0);\nHistory p2ph2(0);\nHistory p2r(1);\nHistory p2r2(1);\nHistory bq6x1(0);\nHistory bq6x2(0);\nHistory bq6y1(0);\nHistory bq6y2(0);\nHistory bq6b0(0);\nHistory bq6b1(0);\nHistory bq6b2(0);\nHistory bq6a1(0);\nHistory bq6a2(0);\nHistory bq7x1(0);\nHistory bq7x2(0);\nHistory bq7y1(0);\nHistory bq7y2(0);\nHistory bq7b0(0);\nHistory bq7b1(0);\nHistory bq7b2(0);\nHistory bq7a1(0);\nHistory bq7a2(0);\nHistory inited(0);\nHistory ctr(0);\n\nif (inited == 0) {\n  w0 = twopi * clamp(55, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (20)); a0 = 1 + al; bq2b0 = al / a0; bq2b1 = 0; bq2b2 = (-al) / a0; bq2a1 = (-2 * cw) / a0; bq2a2 = (1 - al) / a0;\n  w0 = twopi * clamp(495, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (6)); a0 = 1 + al; bq3b0 = al / a0; bq3b1 = 0; bq3b2 = (-al) / a0; bq3a1 = (-2 * cw) / a0; bq3a2 = (1 - al) / a0;\n  w0 = twopi * clamp(110, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (20)); a0 = 1 + al; bq4b0 = al / a0; bq4b1 = 0; bq4b2 = (-al) / a0; bq4a1 = (-2 * cw) / a0; bq4a2 = (1 - al) / a0;\n  w0 = twopi * clamp(990, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (6)); a0 = 1 + al; bq5b0 = al / a0; bq5b1 = 0; bq5b2 = (-al) / a0; bq5a1 = (-2 * cw) / a0; bq5a2 = (1 - al) / a0;\n  w0 = twopi * clamp(111.8581, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (20)); a0 = 1 + al; bq6b0 = al / a0; bq6b1 = 0; bq6b2 = (-al) / a0; bq6a1 = (-2 * cw) / a0; bq6a2 = (1 - al) / a0;\n  w0 = twopi * clamp(559.2905, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (6)); a0 = 1 + al; bq7b0 = al / a0; bq7b1 = 0; bq7b2 = (-al) / a0; bq7a1 = (-2 * cw) / a0; bq7a2 = (1 - al) / a0;\n  inited = 1;\n}\ndynq = 0;\nif (ctr == 0) { dynq = 1; }\nctr = ctr + 1;\nif (ctr >= 64) { ctr = 0; }\nrs1n = (rs1 * 16807) % 2147483647; rs1 = rs1n; nz1 = rs1n / 1073741823.5 - 1;\np0_L = p0_L_t + (h_p0_L - p0_L_t) * p0_L_k; h_p0_L = p0_L;\np0_B = p0_B_t + (h_p0_B - p0_B_t) * p0_B_k; h_p0_B = p0_B;\np0_E = p0_E_t + (h_p0_E - p0_E_t) * p0_E_k; h_p0_E = p0_E;\np0_d = p0_d_t + (h_p0_d - p0_d_t) * p0_d_k; h_p0_d = p0_d;\np0ph = p0ph + 55 * p0r / samplerate; p0ph = p0ph - floor(p0ph); p0ph2 = p0ph2 + 55 * p0r2 / samplerate; p0ph2 = p0ph2 - floor(p0ph2);\nbq2i = nz1; bq2y = bq2b0 * bq2i + bq2b1 * bq2x1 + bq2b2 * bq2x2 - bq2a1 * bq2y1 - bq2a2 * bq2y2; bq2x2 = bq2x1; bq2x1 = bq2i; bq2y2 = bq2y1; bq2y1 = bq2y;\nbq3i = nz1; bq3y = bq3b0 * bq3i + bq3b1 * bq3x1 + bq3b2 * bq3x2 - bq3a1 * bq3y1 - bq3a2 * bq3y2; bq3x2 = bq3x1; bq3x1 = bq3i; bq3y2 = bq3y1; bq3y1 = bq3y;\np0s = p0_L * (sin(twopi * p0ph) + 0.16 * sin(twopi * 2 * p0ph) + 0.07 * sin(twopi * 3 * p0ph) + 0.035 * sin(twopi * 4 * p0ph) + 0.35 * sin(twopi * p0ph2) + bq2y * p0_B + bq3y * p0_E);\np1_L = p1_L_t + (h_p1_L - p1_L_t) * p1_L_k; h_p1_L = p1_L;\np1_B = p1_B_t + (h_p1_B - p1_B_t) * p1_B_k; h_p1_B = p1_B;\np1_E = p1_E_t + (h_p1_E - p1_E_t) * p1_E_k; h_p1_E = p1_E;\np1_d = p1_d_t + (h_p1_d - p1_d_t) * p1_d_k; h_p1_d = p1_d;\np1ph = p1ph + 110 * p1r / samplerate; p1ph = p1ph - floor(p1ph); p1ph2 = p1ph2 + 110 * p1r2 / samplerate; p1ph2 = p1ph2 - floor(p1ph2);\nbq4i = nz1; bq4y = bq4b0 * bq4i + bq4b1 * bq4x1 + bq4b2 * bq4x2 - bq4a1 * bq4y1 - bq4a2 * bq4y2; bq4x2 = bq4x1; bq4x1 = bq4i; bq4y2 = bq4y1; bq4y1 = bq4y;\nbq5i = nz1; bq5y = bq5b0 * bq5i + bq5b1 * bq5x1 + bq5b2 * bq5x2 - bq5a1 * bq5y1 - bq5a2 * bq5y2; bq5x2 = bq5x1; bq5x1 = bq5i; bq5y2 = bq5y1; bq5y1 = bq5y;\np1s = p1_L * (sin(twopi * p1ph) + 0.16 * sin(twopi * 2 * p1ph) + 0.07 * sin(twopi * 3 * p1ph) + 0.035 * sin(twopi * 4 * p1ph) + 0.35 * sin(twopi * p1ph2) + bq4y * p1_B + bq5y * p1_E);\np2_L = p2_L_t + (h_p2_L - p2_L_t) * p2_L_k; h_p2_L = p2_L;\np2_B = p2_B_t + (h_p2_B - p2_B_t) * p2_B_k; h_p2_B = p2_B;\np2_E = p2_E_t + (h_p2_E - p2_E_t) * p2_E_k; h_p2_E = p2_E;\np2_d = p2_d_t + (h_p2_d - p2_d_t) * p2_d_k; h_p2_d = p2_d;\nif (dynq == 1) {\n  p0r = pow(2, p0_d / 1200); p0r2 = pow(2, (p0_d + 1.6) / 1200);\n  p1r = pow(2, p1_d / 1200); p1r2 = pow(2, (p1_d + 1.6) / 1200);\n  p2r = pow(2, p2_d / 1200); p2r2 = pow(2, (p2_d + 3.5) / 1200);\n}\np2ph = p2ph + 111.8581 * p2r / samplerate; p2ph = p2ph - floor(p2ph); p2ph2 = p2ph2 + 111.8581 * p2r2 / samplerate; p2ph2 = p2ph2 - floor(p2ph2);\nbq6i = nz1; bq6y = bq6b0 * bq6i + bq6b1 * bq6x1 + bq6b2 * bq6x2 - bq6a1 * bq6y1 - bq6a2 * bq6y2; bq6x2 = bq6x1; bq6x1 = bq6i; bq6y2 = bq6y1; bq6y1 = bq6y;\nbq7i = nz1; bq7y = bq7b0 * bq7i + bq7b1 * bq7x1 + bq7b2 * bq7x2 - bq7a1 * bq7y1 - bq7a2 * bq7y2; bq7x2 = bq7x1; bq7x1 = bq7i; bq7y2 = bq7y1; bq7y1 = bq7y;\np2s = p2_L * (sin(twopi * p2ph) + 0.07 * sin(twopi * 2 * p2ph) + 0.09 * sin(twopi * 3 * p2ph) + 0.025 * sin(twopi * 5 * p2ph) + 0.5 * sin(twopi * p2ph2) + bq6y * p2_B + bq7y * p2_E);\nout1 = p0s * 0.70711 + p1s * 0.70711 + p2s * 0.64945;\nout2 = p0s * 0.70711 + p1s * 0.70711 + p2s * 0.76041;\nout3 = p0s + p1s + p2s;\n",
         "fontface": 0,
         "fontsize": 11
        }
       },
       {
        "box": {
         "id": "obj-out1",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          40,
          670,
          50,
          22
         ],
         "text": "out 1"
        }
       },
       {
        "box": {
         "id": "obj-out2",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          110,
          670,
          50,
          22
         ],
         "text": "out 2"
        }
       },
       {
        "box": {
         "id": "obj-out3",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          180,
          670,
          50,
          22
         ],
         "text": "out 3"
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
          "obj-out1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-1",
          1
         ],
         "destination": [
          "obj-out2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-1",
          2
         ],
         "destination": [
          "obj-out3",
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
     "id": "obj-54",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      30,
      446,
      280,
      46
     ],
     "text": "temple.pedal — the low A every wind face shares: 55 and 110 Hz, and the sun-warmed chamber beside 110 (離).",
     "fontsize": 9
    }
   },
   {
    "box": {
     "id": "obj-55",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      330,
      420,
      220,
      22
     ],
     "outlettype": [
      "signal",
      "signal",
      "signal"
     ],
     "text": "gen~ @title temple.faces",
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 1,
       "revision": 4,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "dsp.gen",
      "rect": [
       60,
       80,
       1000,
       760
      ],
      "boxes": [
       {
        "box": {
         "id": "obj-1",
         "maxclass": "codebox",
         "numinlets": 1,
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          ""
         ],
         "patching_rect": [
          40,
          80,
          900,
          560
         ],
         "code": "// temple.faces.genexpr — the eight 八卦 faces: four play their season's chord (震 E spring · 巽 SE summer · 兌 W autumn · 乾 NW winter); 離 坤 坎 艮 stay quiet\n// Generated by tools/build_gen.py from the 風雨殿 page's signal graph (omt/ultra/). Edit the builder, not this file.\n// Params ending _t/_k are a target and its one-pole coefficient, sent by the planner (om.temple.planner.js).\n// in:  none\n// out: out1 facesL, out2 facesR, out3 facesMono\n\nHistory rs1(1993);\nParam c00_L_t(0.0);\nParam c00_L_k(0);\nHistory h_c00_L(0.0);\nParam c00_B_t(0.0);\nParam c00_B_k(0);\nHistory h_c00_B(0.0);\nParam c00_E_t(0.0);\nParam c00_E_k(0);\nHistory h_c00_E(0.0);\nParam c00_d_t(0.0);\nParam c00_d_k(0);\nHistory h_c00_d(0.0);\nHistory c00ph(0);\nHistory c00ph2(0);\nHistory c00r(1);\nHistory c00r2(1);\nHistory bq2x1(0);\nHistory bq2x2(0);\nHistory bq2y1(0);\nHistory bq2y2(0);\nHistory bq2b0(0);\nHistory bq2b1(0);\nHistory bq2b2(0);\nHistory bq2a1(0);\nHistory bq2a2(0);\nHistory bq3x1(0);\nHistory bq3x2(0);\nHistory bq3y1(0);\nHistory bq3y2(0);\nHistory bq3b0(0);\nHistory bq3b1(0);\nHistory bq3b2(0);\nHistory bq3a1(0);\nHistory bq3a2(0);\nParam c01_L_t(0.0);\nParam c01_L_k(0);\nHistory h_c01_L(0.0);\nParam c01_B_t(0.0);\nParam c01_B_k(0);\nHistory h_c01_B(0.0);\nParam c01_E_t(0.0);\nParam c01_E_k(0);\nHistory h_c01_E(0.0);\nParam c01_d_t(0.0);\nParam c01_d_k(0);\nHistory h_c01_d(0.0);\nHistory c01ph(0);\nHistory c01ph2(0);\nHistory c01r(1);\nHistory c01r2(1);\nHistory bq4x1(0);\nHistory bq4x2(0);\nHistory bq4y1(0);\nHistory bq4y2(0);\nHistory bq4b0(0);\nHistory bq4b1(0);\nHistory bq4b2(0);\nHistory bq4a1(0);\nHistory bq4a2(0);\nHistory bq5x1(0);\nHistory bq5x2(0);\nHistory bq5y1(0);\nHistory bq5y2(0);\nHistory bq5b0(0);\nHistory bq5b1(0);\nHistory bq5b2(0);\nHistory bq5a1(0);\nHistory bq5a2(0);\nParam c02_L_t(0.0);\nParam c02_L_k(0);\nHistory h_c02_L(0.0);\nParam c02_B_t(0.0);\nParam c02_B_k(0);\nHistory h_c02_B(0.0);\nParam c02_E_t(0.0);\nParam c02_E_k(0);\nHistory h_c02_E(0.0);\nParam c02_d_t(0.0);\nParam c02_d_k(0);\nHistory h_c02_d(0.0);\nHistory c02ph(0);\nHistory c02ph2(0);\nHistory c02r(1);\nHistory c02r2(1);\nHistory bq6x1(0);\nHistory bq6x2(0);\nHistory bq6y1(0);\nHistory bq6y2(0);\nHistory bq6b0(0);\nHistory bq6b1(0);\nHistory bq6b2(0);\nHistory bq6a1(0);\nHistory bq6a2(0);\nHistory bq7x1(0);\nHistory bq7x2(0);\nHistory bq7y1(0);\nHistory bq7y2(0);\nHistory bq7b0(0);\nHistory bq7b1(0);\nHistory bq7b2(0);\nHistory bq7a1(0);\nHistory bq7a2(0);\nParam c10_L_t(0.0);\nParam c10_L_k(0);\nHistory h_c10_L(0.0);\nParam c10_B_t(0.0);\nParam c10_B_k(0);\nHistory h_c10_B(0.0);\nParam c10_E_t(0.0);\nParam c10_E_k(0);\nHistory h_c10_E(0.0);\nParam c10_d_t(0.0);\nParam c10_d_k(0);\nHistory h_c10_d(0.0);\nHistory c10ph(0);\nHistory c10ph2(0);\nHistory c10r(1);\nHistory c10r2(1);\nHistory bq8x1(0);\nHistory bq8x2(0);\nHistory bq8y1(0);\nHistory bq8y2(0);\nHistory bq8b0(0);\nHistory bq8b1(0);\nHistory bq8b2(0);\nHistory bq8a1(0);\nHistory bq8a2(0);\nHistory bq9x1(0);\nHistory bq9x2(0);\nHistory bq9y1(0);\nHistory bq9y2(0);\nHistory bq9b0(0);\nHistory bq9b1(0);\nHistory bq9b2(0);\nHistory bq9a1(0);\nHistory bq9a2(0);\nParam c11_L_t(0.0);\nParam c11_L_k(0);\nHistory h_c11_L(0.0);\nParam c11_B_t(0.0);\nParam c11_B_k(0);\nHistory h_c11_B(0.0);\nParam c11_E_t(0.0);\nParam c11_E_k(0);\nHistory h_c11_E(0.0);\nParam c11_d_t(0.0);\nParam c11_d_k(0);\nHistory h_c11_d(0.0);\nHistory c11ph(0);\nHistory c11ph2(0);\nHistory c11r(1);\nHistory c11r2(1);\nHistory bq10x1(0);\nHistory bq10x2(0);\nHistory bq10y1(0);\nHistory bq10y2(0);\nHistory bq10b0(0);\nHistory bq10b1(0);\nHistory bq10b2(0);\nHistory bq10a1(0);\nHistory bq10a2(0);\nHistory bq11x1(0);\nHistory bq11x2(0);\nHistory bq11y1(0);\nHistory bq11y2(0);\nHistory bq11b0(0);\nHistory bq11b1(0);\nHistory bq11b2(0);\nHistory bq11a1(0);\nHistory bq11a2(0);\nParam c12_L_t(0.0);\nParam c12_L_k(0);\nHistory h_c12_L(0.0);\nParam c12_B_t(0.0);\nParam c12_B_k(0);\nHistory h_c12_B(0.0);\nParam c12_E_t(0.0);\nParam c12_E_k(0);\nHistory h_c12_E(0.0);\nParam c12_d_t(0.0);\nParam c12_d_k(0);\nHistory h_c12_d(0.0);\nHistory c12ph(0);\nHistory c12ph2(0);\nHistory c12r(1);\nHistory c12r2(1);\nHistory bq12x1(0);\nHistory bq12x2(0);\nHistory bq12y1(0);\nHistory bq12y2(0);\nHistory bq12b0(0);\nHistory bq12b1(0);\nHistory bq12b2(0);\nHistory bq12a1(0);\nHistory bq12a2(0);\nHistory bq13x1(0);\nHistory bq13x2(0);\nHistory bq13y1(0);\nHistory bq13y2(0);\nHistory bq13b0(0);\nHistory bq13b1(0);\nHistory bq13b2(0);\nHistory bq13a1(0);\nHistory bq13a2(0);\nParam c20_L_t(0.0);\nParam c20_L_k(0);\nHistory h_c20_L(0.0);\nParam c20_B_t(0.0);\nParam c20_B_k(0);\nHistory h_c20_B(0.0);\nParam c20_E_t(0.0);\nParam c20_E_k(0);\nHistory h_c20_E(0.0);\nParam c20_d_t(0.0);\nParam c20_d_k(0);\nHistory h_c20_d(0.0);\nHistory c20ph(0);\nHistory c20ph2(0);\nHistory c20r(1);\nHistory c20r2(1);\nHistory bq14x1(0);\nHistory bq14x2(0);\nHistory bq14y1(0);\nHistory bq14y2(0);\nHistory bq14b0(0);\nHistory bq14b1(0);\nHistory bq14b2(0);\nHistory bq14a1(0);\nHistory bq14a2(0);\nHistory bq15x1(0);\nHistory bq15x2(0);\nHistory bq15y1(0);\nHistory bq15y2(0);\nHistory bq15b0(0);\nHistory bq15b1(0);\nHistory bq15b2(0);\nHistory bq15a1(0);\nHistory bq15a2(0);\nParam c21_L_t(0.0);\nParam c21_L_k(0);\nHistory h_c21_L(0.0);\nParam c21_B_t(0.0);\nParam c21_B_k(0);\nHistory h_c21_B(0.0);\nParam c21_E_t(0.0);\nParam c21_E_k(0);\nHistory h_c21_E(0.0);\nParam c21_d_t(0.0);\nParam c21_d_k(0);\nHistory h_c21_d(0.0);\nHistory c21ph(0);\nHistory c21ph2(0);\nHistory c21r(1);\nHistory c21r2(1);\nHistory bq16x1(0);\nHistory bq16x2(0);\nHistory bq16y1(0);\nHistory bq16y2(0);\nHistory bq16b0(0);\nHistory bq16b1(0);\nHistory bq16b2(0);\nHistory bq16a1(0);\nHistory bq16a2(0);\nHistory bq17x1(0);\nHistory bq17x2(0);\nHistory bq17y1(0);\nHistory bq17y2(0);\nHistory bq17b0(0);\nHistory bq17b1(0);\nHistory bq17b2(0);\nHistory bq17a1(0);\nHistory bq17a2(0);\nParam c22_L_t(0.0);\nParam c22_L_k(0);\nHistory h_c22_L(0.0);\nParam c22_B_t(0.0);\nParam c22_B_k(0);\nHistory h_c22_B(0.0);\nParam c22_E_t(0.0);\nParam c22_E_k(0);\nHistory h_c22_E(0.0);\nParam c22_d_t(0.0);\nParam c22_d_k(0);\nHistory h_c22_d(0.0);\nHistory c22ph(0);\nHistory c22ph2(0);\nHistory c22r(1);\nHistory c22r2(1);\nHistory bq18x1(0);\nHistory bq18x2(0);\nHistory bq18y1(0);\nHistory bq18y2(0);\nHistory bq18b0(0);\nHistory bq18b1(0);\nHistory bq18b2(0);\nHistory bq18a1(0);\nHistory bq18a2(0);\nHistory bq19x1(0);\nHistory bq19x2(0);\nHistory bq19y1(0);\nHistory bq19y2(0);\nHistory bq19b0(0);\nHistory bq19b1(0);\nHistory bq19b2(0);\nHistory bq19a1(0);\nHistory bq19a2(0);\nParam c30_L_t(0.0);\nParam c30_L_k(0);\nHistory h_c30_L(0.0);\nParam c30_B_t(0.0);\nParam c30_B_k(0);\nHistory h_c30_B(0.0);\nParam c30_E_t(0.0);\nParam c30_E_k(0);\nHistory h_c30_E(0.0);\nParam c30_d_t(0.0);\nParam c30_d_k(0);\nHistory h_c30_d(0.0);\nHistory c30ph(0);\nHistory c30ph2(0);\nHistory c30r(1);\nHistory c30r2(1);\nHistory bq20x1(0);\nHistory bq20x2(0);\nHistory bq20y1(0);\nHistory bq20y2(0);\nHistory bq20b0(0);\nHistory bq20b1(0);\nHistory bq20b2(0);\nHistory bq20a1(0);\nHistory bq20a2(0);\nHistory bq21x1(0);\nHistory bq21x2(0);\nHistory bq21y1(0);\nHistory bq21y2(0);\nHistory bq21b0(0);\nHistory bq21b1(0);\nHistory bq21b2(0);\nHistory bq21a1(0);\nHistory bq21a2(0);\nParam c31_L_t(0.0);\nParam c31_L_k(0);\nHistory h_c31_L(0.0);\nParam c31_B_t(0.0);\nParam c31_B_k(0);\nHistory h_c31_B(0.0);\nParam c31_E_t(0.0);\nParam c31_E_k(0);\nHistory h_c31_E(0.0);\nParam c31_d_t(0.0);\nParam c31_d_k(0);\nHistory h_c31_d(0.0);\nHistory c31ph(0);\nHistory c31ph2(0);\nHistory c31r(1);\nHistory c31r2(1);\nHistory bq22x1(0);\nHistory bq22x2(0);\nHistory bq22y1(0);\nHistory bq22y2(0);\nHistory bq22b0(0);\nHistory bq22b1(0);\nHistory bq22b2(0);\nHistory bq22a1(0);\nHistory bq22a2(0);\nHistory bq23x1(0);\nHistory bq23x2(0);\nHistory bq23y1(0);\nHistory bq23y2(0);\nHistory bq23b0(0);\nHistory bq23b1(0);\nHistory bq23b2(0);\nHistory bq23a1(0);\nHistory bq23a2(0);\nParam c32_L_t(0.0);\nParam c32_L_k(0);\nHistory h_c32_L(0.0);\nParam c32_B_t(0.0);\nParam c32_B_k(0);\nHistory h_c32_B(0.0);\nParam c32_E_t(0.0);\nParam c32_E_k(0);\nHistory h_c32_E(0.0);\nParam c32_d_t(0.0);\nParam c32_d_k(0);\nHistory h_c32_d(0.0);\nHistory c32ph(0);\nHistory c32ph2(0);\nHistory c32r(1);\nHistory c32r2(1);\nHistory bq24x1(0);\nHistory bq24x2(0);\nHistory bq24y1(0);\nHistory bq24y2(0);\nHistory bq24b0(0);\nHistory bq24b1(0);\nHistory bq24b2(0);\nHistory bq24a1(0);\nHistory bq24a2(0);\nHistory bq25x1(0);\nHistory bq25x2(0);\nHistory bq25y1(0);\nHistory bq25y2(0);\nHistory bq25b0(0);\nHistory bq25b1(0);\nHistory bq25b2(0);\nHistory bq25a1(0);\nHistory bq25a2(0);\nParam c33_L_t(0.0);\nParam c33_L_k(0);\nHistory h_c33_L(0.0);\nParam c33_B_t(0.0);\nParam c33_B_k(0);\nHistory h_c33_B(0.0);\nParam c33_E_t(0.0);\nParam c33_E_k(0);\nHistory h_c33_E(0.0);\nParam c33_d_t(0.0);\nParam c33_d_k(0);\nHistory h_c33_d(0.0);\nHistory c33ph(0);\nHistory c33ph2(0);\nHistory c33r(1);\nHistory c33r2(1);\nHistory bq26x1(0);\nHistory bq26x2(0);\nHistory bq26y1(0);\nHistory bq26y2(0);\nHistory bq26b0(0);\nHistory bq26b1(0);\nHistory bq26b2(0);\nHistory bq26a1(0);\nHistory bq26a2(0);\nHistory bq27x1(0);\nHistory bq27x2(0);\nHistory bq27y1(0);\nHistory bq27y2(0);\nHistory bq27b0(0);\nHistory bq27b1(0);\nHistory bq27b2(0);\nHistory bq27a1(0);\nHistory bq27a2(0);\nHistory inited(0);\nHistory ctr(0);\n\nif (inited == 0) {\n  w0 = twopi * clamp(329.63, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (20)); a0 = 1 + al; bq2b0 = al / a0; bq2b1 = 0; bq2b2 = (-al) / a0; bq2a1 = (-2 * cw) / a0; bq2a2 = (1 - al) / a0;\n  w0 = twopi * clamp(1648.15, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (6)); a0 = 1 + al; bq3b0 = al / a0; bq3b1 = 0; bq3b2 = (-al) / a0; bq3a1 = (-2 * cw) / a0; bq3a2 = (1 - al) / a0;\n  w0 = twopi * clamp(440, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (20)); a0 = 1 + al; bq4b0 = al / a0; bq4b1 = 0; bq4b2 = (-al) / a0; bq4a1 = (-2 * cw) / a0; bq4a2 = (1 - al) / a0;\n  w0 = twopi * clamp(2200, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (6)); a0 = 1 + al; bq5b0 = al / a0; bq5b1 = 0; bq5b2 = (-al) / a0; bq5a1 = (-2 * cw) / a0; bq5a2 = (1 - al) / a0;\n  w0 = twopi * clamp(587.33, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (20)); a0 = 1 + al; bq6b0 = al / a0; bq6b1 = 0; bq6b2 = (-al) / a0; bq6a1 = (-2 * cw) / a0; bq6a2 = (1 - al) / a0;\n  w0 = twopi * clamp(2936.65, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (6)); a0 = 1 + al; bq7b0 = al / a0; bq7b1 = 0; bq7b2 = (-al) / a0; bq7a1 = (-2 * cw) / a0; bq7a2 = (1 - al) / a0;\n  w0 = twopi * clamp(330, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (20)); a0 = 1 + al; bq8b0 = al / a0; bq8b1 = 0; bq8b2 = (-al) / a0; bq8a1 = (-2 * cw) / a0; bq8a2 = (1 - al) / a0;\n  w0 = twopi * clamp(1650, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (6)); a0 = 1 + al; bq9b0 = al / a0; bq9b1 = 0; bq9b2 = (-al) / a0; bq9a1 = (-2 * cw) / a0; bq9a2 = (1 - al) / a0;\n  w0 = twopi * clamp(495, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (20)); a0 = 1 + al; bq10b0 = al / a0; bq10b1 = 0; bq10b2 = (-al) / a0; bq10a1 = (-2 * cw) / a0; bq10a2 = (1 - al) / a0;\n  w0 = twopi * clamp(2475, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (6)); a0 = 1 + al; bq11b0 = al / a0; bq11b1 = 0; bq11b2 = (-al) / a0; bq11a1 = (-2 * cw) / a0; bq11a2 = (1 - al) / a0;\n  w0 = twopi * clamp(660, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (20)); a0 = 1 + al; bq12b0 = al / a0; bq12b1 = 0; bq12b2 = (-al) / a0; bq12a1 = (-2 * cw) / a0; bq12a2 = (1 - al) / a0;\n  w0 = twopi * clamp(3300, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (6)); a0 = 1 + al; bq13b0 = al / a0; bq13b1 = 0; bq13b2 = (-al) / a0; bq13a1 = (-2 * cw) / a0; bq13a2 = (1 - al) / a0;\n  w0 = twopi * clamp(349.23, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (20)); a0 = 1 + al; bq14b0 = al / a0; bq14b1 = 0; bq14b2 = (-al) / a0; bq14a1 = (-2 * cw) / a0; bq14a2 = (1 - al) / a0;\n  w0 = twopi * clamp(1746.15, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (6)); a0 = 1 + al; bq15b0 = al / a0; bq15b1 = 0; bq15b2 = (-al) / a0; bq15a1 = (-2 * cw) / a0; bq15a2 = (1 - al) / a0;\n  w0 = twopi * clamp(440, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (20)); a0 = 1 + al; bq16b0 = al / a0; bq16b1 = 0; bq16b2 = (-al) / a0; bq16a1 = (-2 * cw) / a0; bq16a2 = (1 - al) / a0;\n  w0 = twopi * clamp(2200, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (6)); a0 = 1 + al; bq17b0 = al / a0; bq17b1 = 0; bq17b2 = (-al) / a0; bq17a1 = (-2 * cw) / a0; bq17a2 = (1 - al) / a0;\n  w0 = twopi * clamp(523.25, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (20)); a0 = 1 + al; bq18b0 = al / a0; bq18b1 = 0; bq18b2 = (-al) / a0; bq18a1 = (-2 * cw) / a0; bq18a2 = (1 - al) / a0;\n  w0 = twopi * clamp(2616.25, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (6)); a0 = 1 + al; bq19b0 = al / a0; bq19b1 = 0; bq19b2 = (-al) / a0; bq19a1 = (-2 * cw) / a0; bq19a2 = (1 - al) / a0;\n  w0 = twopi * clamp(440, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (20)); a0 = 1 + al; bq20b0 = al / a0; bq20b1 = 0; bq20b2 = (-al) / a0; bq20a1 = (-2 * cw) / a0; bq20a2 = (1 - al) / a0;\n  w0 = twopi * clamp(2200, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (6)); a0 = 1 + al; bq21b0 = al / a0; bq21b1 = 0; bq21b2 = (-al) / a0; bq21a1 = (-2 * cw) / a0; bq21a2 = (1 - al) / a0;\n  w0 = twopi * clamp(550, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (20)); a0 = 1 + al; bq22b0 = al / a0; bq22b1 = 0; bq22b2 = (-al) / a0; bq22a1 = (-2 * cw) / a0; bq22a2 = (1 - al) / a0;\n  w0 = twopi * clamp(2750, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (6)); a0 = 1 + al; bq23b0 = al / a0; bq23b1 = 0; bq23b2 = (-al) / a0; bq23a1 = (-2 * cw) / a0; bq23a2 = (1 - al) / a0;\n  w0 = twopi * clamp(770, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (20)); a0 = 1 + al; bq24b0 = al / a0; bq24b1 = 0; bq24b2 = (-al) / a0; bq24a1 = (-2 * cw) / a0; bq24a2 = (1 - al) / a0;\n  w0 = twopi * clamp(3850, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (6)); a0 = 1 + al; bq25b0 = al / a0; bq25b1 = 0; bq25b2 = (-al) / a0; bq25a1 = (-2 * cw) / a0; bq25a2 = (1 - al) / a0;\n  w0 = twopi * clamp(771, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (20)); a0 = 1 + al; bq26b0 = al / a0; bq26b1 = 0; bq26b2 = (-al) / a0; bq26a1 = (-2 * cw) / a0; bq26a2 = (1 - al) / a0;\n  w0 = twopi * clamp(3855, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (6)); a0 = 1 + al; bq27b0 = al / a0; bq27b1 = 0; bq27b2 = (-al) / a0; bq27a1 = (-2 * cw) / a0; bq27a2 = (1 - al) / a0;\n  inited = 1;\n}\ndynq = 0;\nif (ctr == 0) { dynq = 1; }\nctr = ctr + 1;\nif (ctr >= 64) { ctr = 0; }\nrs1n = (rs1 * 16807) % 2147483647; rs1 = rs1n; nz1 = rs1n / 1073741823.5 - 1;\n// 震 E · spring\nc00_L = c00_L_t + (h_c00_L - c00_L_t) * c00_L_k; h_c00_L = c00_L;\nc00_B = c00_B_t + (h_c00_B - c00_B_t) * c00_B_k; h_c00_B = c00_B;\nc00_E = c00_E_t + (h_c00_E - c00_E_t) * c00_E_k; h_c00_E = c00_E;\nc00_d = c00_d_t + (h_c00_d - c00_d_t) * c00_d_k; h_c00_d = c00_d;\nc00ph = c00ph + 329.63 * c00r / samplerate; c00ph = c00ph - floor(c00ph); c00ph2 = c00ph2 + 329.63 * c00r2 / samplerate; c00ph2 = c00ph2 - floor(c00ph2);\nbq2i = nz1; bq2y = bq2b0 * bq2i + bq2b1 * bq2x1 + bq2b2 * bq2x2 - bq2a1 * bq2y1 - bq2a2 * bq2y2; bq2x2 = bq2x1; bq2x1 = bq2i; bq2y2 = bq2y1; bq2y1 = bq2y;\nbq3i = nz1; bq3y = bq3b0 * bq3i + bq3b1 * bq3x1 + bq3b2 * bq3x2 - bq3a1 * bq3y1 - bq3a2 * bq3y2; bq3x2 = bq3x1; bq3x1 = bq3i; bq3y2 = bq3y1; bq3y1 = bq3y;\nc00s = c00_L * (sin(twopi * c00ph) + 0.07 * sin(twopi * 2 * c00ph) + 0.09 * sin(twopi * 3 * c00ph) + 0.025 * sin(twopi * 5 * c00ph) + 0.5 * sin(twopi * c00ph2) + bq2y * c00_B + bq3y * c00_E);\nc01_L = c01_L_t + (h_c01_L - c01_L_t) * c01_L_k; h_c01_L = c01_L;\nc01_B = c01_B_t + (h_c01_B - c01_B_t) * c01_B_k; h_c01_B = c01_B;\nc01_E = c01_E_t + (h_c01_E - c01_E_t) * c01_E_k; h_c01_E = c01_E;\nc01_d = c01_d_t + (h_c01_d - c01_d_t) * c01_d_k; h_c01_d = c01_d;\nc01ph = c01ph + 440 * c01r / samplerate; c01ph = c01ph - floor(c01ph); c01ph2 = c01ph2 + 440 * c01r2 / samplerate; c01ph2 = c01ph2 - floor(c01ph2);\nbq4i = nz1; bq4y = bq4b0 * bq4i + bq4b1 * bq4x1 + bq4b2 * bq4x2 - bq4a1 * bq4y1 - bq4a2 * bq4y2; bq4x2 = bq4x1; bq4x1 = bq4i; bq4y2 = bq4y1; bq4y1 = bq4y;\nbq5i = nz1; bq5y = bq5b0 * bq5i + bq5b1 * bq5x1 + bq5b2 * bq5x2 - bq5a1 * bq5y1 - bq5a2 * bq5y2; bq5x2 = bq5x1; bq5x1 = bq5i; bq5y2 = bq5y1; bq5y1 = bq5y;\nc01s = c01_L * (sin(twopi * c01ph) + 0.07 * sin(twopi * 2 * c01ph) + 0.09 * sin(twopi * 3 * c01ph) + 0.025 * sin(twopi * 5 * c01ph) + 0.5 * sin(twopi * c01ph2) + bq4y * c01_B + bq5y * c01_E);\nc02_L = c02_L_t + (h_c02_L - c02_L_t) * c02_L_k; h_c02_L = c02_L;\nc02_B = c02_B_t + (h_c02_B - c02_B_t) * c02_B_k; h_c02_B = c02_B;\nc02_E = c02_E_t + (h_c02_E - c02_E_t) * c02_E_k; h_c02_E = c02_E;\nc02_d = c02_d_t + (h_c02_d - c02_d_t) * c02_d_k; h_c02_d = c02_d;\nc02ph = c02ph + 587.33 * c02r / samplerate; c02ph = c02ph - floor(c02ph); c02ph2 = c02ph2 + 587.33 * c02r2 / samplerate; c02ph2 = c02ph2 - floor(c02ph2);\nbq6i = nz1; bq6y = bq6b0 * bq6i + bq6b1 * bq6x1 + bq6b2 * bq6x2 - bq6a1 * bq6y1 - bq6a2 * bq6y2; bq6x2 = bq6x1; bq6x1 = bq6i; bq6y2 = bq6y1; bq6y1 = bq6y;\nbq7i = nz1; bq7y = bq7b0 * bq7i + bq7b1 * bq7x1 + bq7b2 * bq7x2 - bq7a1 * bq7y1 - bq7a2 * bq7y2; bq7x2 = bq7x1; bq7x1 = bq7i; bq7y2 = bq7y1; bq7y1 = bq7y;\nc02s = c02_L * (sin(twopi * c02ph) + 0.07 * sin(twopi * 2 * c02ph) + 0.09 * sin(twopi * 3 * c02ph) + 0.025 * sin(twopi * 5 * c02ph) + 0.5 * sin(twopi * c02ph2) + bq6y * c02_B + bq7y * c02_E);\n// 巽 SE · summer\nc10_L = c10_L_t + (h_c10_L - c10_L_t) * c10_L_k; h_c10_L = c10_L;\nc10_B = c10_B_t + (h_c10_B - c10_B_t) * c10_B_k; h_c10_B = c10_B;\nc10_E = c10_E_t + (h_c10_E - c10_E_t) * c10_E_k; h_c10_E = c10_E;\nc10_d = c10_d_t + (h_c10_d - c10_d_t) * c10_d_k; h_c10_d = c10_d;\nc10ph = c10ph + 330 * c10r / samplerate; c10ph = c10ph - floor(c10ph); c10ph2 = c10ph2 + 330 * c10r2 / samplerate; c10ph2 = c10ph2 - floor(c10ph2);\nbq8i = nz1; bq8y = bq8b0 * bq8i + bq8b1 * bq8x1 + bq8b2 * bq8x2 - bq8a1 * bq8y1 - bq8a2 * bq8y2; bq8x2 = bq8x1; bq8x1 = bq8i; bq8y2 = bq8y1; bq8y1 = bq8y;\nbq9i = nz1; bq9y = bq9b0 * bq9i + bq9b1 * bq9x1 + bq9b2 * bq9x2 - bq9a1 * bq9y1 - bq9a2 * bq9y2; bq9x2 = bq9x1; bq9x1 = bq9i; bq9y2 = bq9y1; bq9y1 = bq9y;\nc10s = c10_L * (sin(twopi * c10ph) + 0.07 * sin(twopi * 2 * c10ph) + 0.09 * sin(twopi * 3 * c10ph) + 0.025 * sin(twopi * 5 * c10ph) + 0.5 * sin(twopi * c10ph2) + bq8y * c10_B + bq9y * c10_E);\nc11_L = c11_L_t + (h_c11_L - c11_L_t) * c11_L_k; h_c11_L = c11_L;\nc11_B = c11_B_t + (h_c11_B - c11_B_t) * c11_B_k; h_c11_B = c11_B;\nc11_E = c11_E_t + (h_c11_E - c11_E_t) * c11_E_k; h_c11_E = c11_E;\nc11_d = c11_d_t + (h_c11_d - c11_d_t) * c11_d_k; h_c11_d = c11_d;\nc11ph = c11ph + 495 * c11r / samplerate; c11ph = c11ph - floor(c11ph); c11ph2 = c11ph2 + 495 * c11r2 / samplerate; c11ph2 = c11ph2 - floor(c11ph2);\nbq10i = nz1; bq10y = bq10b0 * bq10i + bq10b1 * bq10x1 + bq10b2 * bq10x2 - bq10a1 * bq10y1 - bq10a2 * bq10y2; bq10x2 = bq10x1; bq10x1 = bq10i; bq10y2 = bq10y1; bq10y1 = bq10y;\nbq11i = nz1; bq11y = bq11b0 * bq11i + bq11b1 * bq11x1 + bq11b2 * bq11x2 - bq11a1 * bq11y1 - bq11a2 * bq11y2; bq11x2 = bq11x1; bq11x1 = bq11i; bq11y2 = bq11y1; bq11y1 = bq11y;\nc11s = c11_L * (sin(twopi * c11ph) + 0.07 * sin(twopi * 2 * c11ph) + 0.09 * sin(twopi * 3 * c11ph) + 0.025 * sin(twopi * 5 * c11ph) + 0.5 * sin(twopi * c11ph2) + bq10y * c11_B + bq11y * c11_E);\nc12_L = c12_L_t + (h_c12_L - c12_L_t) * c12_L_k; h_c12_L = c12_L;\nc12_B = c12_B_t + (h_c12_B - c12_B_t) * c12_B_k; h_c12_B = c12_B;\nc12_E = c12_E_t + (h_c12_E - c12_E_t) * c12_E_k; h_c12_E = c12_E;\nc12_d = c12_d_t + (h_c12_d - c12_d_t) * c12_d_k; h_c12_d = c12_d;\nc12ph = c12ph + 660 * c12r / samplerate; c12ph = c12ph - floor(c12ph); c12ph2 = c12ph2 + 660 * c12r2 / samplerate; c12ph2 = c12ph2 - floor(c12ph2);\nbq12i = nz1; bq12y = bq12b0 * bq12i + bq12b1 * bq12x1 + bq12b2 * bq12x2 - bq12a1 * bq12y1 - bq12a2 * bq12y2; bq12x2 = bq12x1; bq12x1 = bq12i; bq12y2 = bq12y1; bq12y1 = bq12y;\nbq13i = nz1; bq13y = bq13b0 * bq13i + bq13b1 * bq13x1 + bq13b2 * bq13x2 - bq13a1 * bq13y1 - bq13a2 * bq13y2; bq13x2 = bq13x1; bq13x1 = bq13i; bq13y2 = bq13y1; bq13y1 = bq13y;\nc12s = c12_L * (sin(twopi * c12ph) + 0.07 * sin(twopi * 2 * c12ph) + 0.09 * sin(twopi * 3 * c12ph) + 0.025 * sin(twopi * 5 * c12ph) + 0.5 * sin(twopi * c12ph2) + bq12y * c12_B + bq13y * c12_E);\n// 兌 W · autumn\nc20_L = c20_L_t + (h_c20_L - c20_L_t) * c20_L_k; h_c20_L = c20_L;\nc20_B = c20_B_t + (h_c20_B - c20_B_t) * c20_B_k; h_c20_B = c20_B;\nc20_E = c20_E_t + (h_c20_E - c20_E_t) * c20_E_k; h_c20_E = c20_E;\nc20_d = c20_d_t + (h_c20_d - c20_d_t) * c20_d_k; h_c20_d = c20_d;\nc20ph = c20ph + 349.23 * c20r / samplerate; c20ph = c20ph - floor(c20ph); c20ph2 = c20ph2 + 349.23 * c20r2 / samplerate; c20ph2 = c20ph2 - floor(c20ph2);\nbq14i = nz1; bq14y = bq14b0 * bq14i + bq14b1 * bq14x1 + bq14b2 * bq14x2 - bq14a1 * bq14y1 - bq14a2 * bq14y2; bq14x2 = bq14x1; bq14x1 = bq14i; bq14y2 = bq14y1; bq14y1 = bq14y;\nbq15i = nz1; bq15y = bq15b0 * bq15i + bq15b1 * bq15x1 + bq15b2 * bq15x2 - bq15a1 * bq15y1 - bq15a2 * bq15y2; bq15x2 = bq15x1; bq15x1 = bq15i; bq15y2 = bq15y1; bq15y1 = bq15y;\nc20s = c20_L * (sin(twopi * c20ph) + 0.07 * sin(twopi * 2 * c20ph) + 0.09 * sin(twopi * 3 * c20ph) + 0.025 * sin(twopi * 5 * c20ph) + 0.5 * sin(twopi * c20ph2) + bq14y * c20_B + bq15y * c20_E);\nc21_L = c21_L_t + (h_c21_L - c21_L_t) * c21_L_k; h_c21_L = c21_L;\nc21_B = c21_B_t + (h_c21_B - c21_B_t) * c21_B_k; h_c21_B = c21_B;\nc21_E = c21_E_t + (h_c21_E - c21_E_t) * c21_E_k; h_c21_E = c21_E;\nc21_d = c21_d_t + (h_c21_d - c21_d_t) * c21_d_k; h_c21_d = c21_d;\nc21ph = c21ph + 440 * c21r / samplerate; c21ph = c21ph - floor(c21ph); c21ph2 = c21ph2 + 440 * c21r2 / samplerate; c21ph2 = c21ph2 - floor(c21ph2);\nbq16i = nz1; bq16y = bq16b0 * bq16i + bq16b1 * bq16x1 + bq16b2 * bq16x2 - bq16a1 * bq16y1 - bq16a2 * bq16y2; bq16x2 = bq16x1; bq16x1 = bq16i; bq16y2 = bq16y1; bq16y1 = bq16y;\nbq17i = nz1; bq17y = bq17b0 * bq17i + bq17b1 * bq17x1 + bq17b2 * bq17x2 - bq17a1 * bq17y1 - bq17a2 * bq17y2; bq17x2 = bq17x1; bq17x1 = bq17i; bq17y2 = bq17y1; bq17y1 = bq17y;\nc21s = c21_L * (sin(twopi * c21ph) + 0.07 * sin(twopi * 2 * c21ph) + 0.09 * sin(twopi * 3 * c21ph) + 0.025 * sin(twopi * 5 * c21ph) + 0.5 * sin(twopi * c21ph2) + bq16y * c21_B + bq17y * c21_E);\nc22_L = c22_L_t + (h_c22_L - c22_L_t) * c22_L_k; h_c22_L = c22_L;\nc22_B = c22_B_t + (h_c22_B - c22_B_t) * c22_B_k; h_c22_B = c22_B;\nc22_E = c22_E_t + (h_c22_E - c22_E_t) * c22_E_k; h_c22_E = c22_E;\nc22_d = c22_d_t + (h_c22_d - c22_d_t) * c22_d_k; h_c22_d = c22_d;\nc22ph = c22ph + 523.25 * c22r / samplerate; c22ph = c22ph - floor(c22ph); c22ph2 = c22ph2 + 523.25 * c22r2 / samplerate; c22ph2 = c22ph2 - floor(c22ph2);\nbq18i = nz1; bq18y = bq18b0 * bq18i + bq18b1 * bq18x1 + bq18b2 * bq18x2 - bq18a1 * bq18y1 - bq18a2 * bq18y2; bq18x2 = bq18x1; bq18x1 = bq18i; bq18y2 = bq18y1; bq18y1 = bq18y;\nbq19i = nz1; bq19y = bq19b0 * bq19i + bq19b1 * bq19x1 + bq19b2 * bq19x2 - bq19a1 * bq19y1 - bq19a2 * bq19y2; bq19x2 = bq19x1; bq19x1 = bq19i; bq19y2 = bq19y1; bq19y1 = bq19y;\nc22s = c22_L * (sin(twopi * c22ph) + 0.07 * sin(twopi * 2 * c22ph) + 0.09 * sin(twopi * 3 * c22ph) + 0.025 * sin(twopi * 5 * c22ph) + 0.5 * sin(twopi * c22ph2) + bq18y * c22_B + bq19y * c22_E);\n// 乾 NW · winter\nc30_L = c30_L_t + (h_c30_L - c30_L_t) * c30_L_k; h_c30_L = c30_L;\nc30_B = c30_B_t + (h_c30_B - c30_B_t) * c30_B_k; h_c30_B = c30_B;\nc30_E = c30_E_t + (h_c30_E - c30_E_t) * c30_E_k; h_c30_E = c30_E;\nc30_d = c30_d_t + (h_c30_d - c30_d_t) * c30_d_k; h_c30_d = c30_d;\nc30ph = c30ph + 440 * c30r / samplerate; c30ph = c30ph - floor(c30ph); c30ph2 = c30ph2 + 440 * c30r2 / samplerate; c30ph2 = c30ph2 - floor(c30ph2);\nbq20i = nz1; bq20y = bq20b0 * bq20i + bq20b1 * bq20x1 + bq20b2 * bq20x2 - bq20a1 * bq20y1 - bq20a2 * bq20y2; bq20x2 = bq20x1; bq20x1 = bq20i; bq20y2 = bq20y1; bq20y1 = bq20y;\nbq21i = nz1; bq21y = bq21b0 * bq21i + bq21b1 * bq21x1 + bq21b2 * bq21x2 - bq21a1 * bq21y1 - bq21a2 * bq21y2; bq21x2 = bq21x1; bq21x1 = bq21i; bq21y2 = bq21y1; bq21y1 = bq21y;\nc30s = c30_L * (sin(twopi * c30ph) + 0.07 * sin(twopi * 2 * c30ph) + 0.09 * sin(twopi * 3 * c30ph) + 0.025 * sin(twopi * 5 * c30ph) + 0.5 * sin(twopi * c30ph2) + bq20y * c30_B + bq21y * c30_E);\nc31_L = c31_L_t + (h_c31_L - c31_L_t) * c31_L_k; h_c31_L = c31_L;\nc31_B = c31_B_t + (h_c31_B - c31_B_t) * c31_B_k; h_c31_B = c31_B;\nc31_E = c31_E_t + (h_c31_E - c31_E_t) * c31_E_k; h_c31_E = c31_E;\nc31_d = c31_d_t + (h_c31_d - c31_d_t) * c31_d_k; h_c31_d = c31_d;\nc31ph = c31ph + 550 * c31r / samplerate; c31ph = c31ph - floor(c31ph); c31ph2 = c31ph2 + 550 * c31r2 / samplerate; c31ph2 = c31ph2 - floor(c31ph2);\nbq22i = nz1; bq22y = bq22b0 * bq22i + bq22b1 * bq22x1 + bq22b2 * bq22x2 - bq22a1 * bq22y1 - bq22a2 * bq22y2; bq22x2 = bq22x1; bq22x1 = bq22i; bq22y2 = bq22y1; bq22y1 = bq22y;\nbq23i = nz1; bq23y = bq23b0 * bq23i + bq23b1 * bq23x1 + bq23b2 * bq23x2 - bq23a1 * bq23y1 - bq23a2 * bq23y2; bq23x2 = bq23x1; bq23x1 = bq23i; bq23y2 = bq23y1; bq23y1 = bq23y;\nc31s = c31_L * (sin(twopi * c31ph) + 0.07 * sin(twopi * 2 * c31ph) + 0.09 * sin(twopi * 3 * c31ph) + 0.025 * sin(twopi * 5 * c31ph) + 0.5 * sin(twopi * c31ph2) + bq22y * c31_B + bq23y * c31_E);\nc32_L = c32_L_t + (h_c32_L - c32_L_t) * c32_L_k; h_c32_L = c32_L;\nc32_B = c32_B_t + (h_c32_B - c32_B_t) * c32_B_k; h_c32_B = c32_B;\nc32_E = c32_E_t + (h_c32_E - c32_E_t) * c32_E_k; h_c32_E = c32_E;\nc32_d = c32_d_t + (h_c32_d - c32_d_t) * c32_d_k; h_c32_d = c32_d;\nc32ph = c32ph + 770 * c32r / samplerate; c32ph = c32ph - floor(c32ph); c32ph2 = c32ph2 + 770 * c32r2 / samplerate; c32ph2 = c32ph2 - floor(c32ph2);\nbq24i = nz1; bq24y = bq24b0 * bq24i + bq24b1 * bq24x1 + bq24b2 * bq24x2 - bq24a1 * bq24y1 - bq24a2 * bq24y2; bq24x2 = bq24x1; bq24x1 = bq24i; bq24y2 = bq24y1; bq24y1 = bq24y;\nbq25i = nz1; bq25y = bq25b0 * bq25i + bq25b1 * bq25x1 + bq25b2 * bq25x2 - bq25a1 * bq25y1 - bq25a2 * bq25y2; bq25x2 = bq25x1; bq25x1 = bq25i; bq25y2 = bq25y1; bq25y1 = bq25y;\nc32s = c32_L * (sin(twopi * c32ph) + 0.07 * sin(twopi * 2 * c32ph) + 0.09 * sin(twopi * 3 * c32ph) + 0.025 * sin(twopi * 5 * c32ph) + 0.5 * sin(twopi * c32ph2) + bq24y * c32_B + bq25y * c32_E);\nc33_L = c33_L_t + (h_c33_L - c33_L_t) * c33_L_k; h_c33_L = c33_L;\nc33_B = c33_B_t + (h_c33_B - c33_B_t) * c33_B_k; h_c33_B = c33_B;\nc33_E = c33_E_t + (h_c33_E - c33_E_t) * c33_E_k; h_c33_E = c33_E;\nc33_d = c33_d_t + (h_c33_d - c33_d_t) * c33_d_k; h_c33_d = c33_d;\nif (dynq == 1) {\n  c00r = pow(2, c00_d / 1200); c00r2 = pow(2, (c00_d + 3.5) / 1200);\n  c01r = pow(2, c01_d / 1200); c01r2 = pow(2, (c01_d + 3.5) / 1200);\n  c02r = pow(2, c02_d / 1200); c02r2 = pow(2, (c02_d + 3.5) / 1200);\n  c10r = pow(2, c10_d / 1200); c10r2 = pow(2, (c10_d + 3.5) / 1200);\n  c11r = pow(2, c11_d / 1200); c11r2 = pow(2, (c11_d + 3.5) / 1200);\n  c12r = pow(2, c12_d / 1200); c12r2 = pow(2, (c12_d + 3.5) / 1200);\n  c20r = pow(2, c20_d / 1200); c20r2 = pow(2, (c20_d + 3.5) / 1200);\n  c21r = pow(2, c21_d / 1200); c21r2 = pow(2, (c21_d + 3.5) / 1200);\n  c22r = pow(2, c22_d / 1200); c22r2 = pow(2, (c22_d + 3.5) / 1200);\n  c30r = pow(2, c30_d / 1200); c30r2 = pow(2, (c30_d + 3.5) / 1200);\n  c31r = pow(2, c31_d / 1200); c31r2 = pow(2, (c31_d + 3.5) / 1200);\n  c32r = pow(2, c32_d / 1200); c32r2 = pow(2, (c32_d + 3.5) / 1200);\n  c33r = pow(2, c33_d / 1200); c33r2 = pow(2, (c33_d + 3.5) / 1200);\n}\nc33ph = c33ph + 771 * c33r / samplerate; c33ph = c33ph - floor(c33ph); c33ph2 = c33ph2 + 771 * c33r2 / samplerate; c33ph2 = c33ph2 - floor(c33ph2);\nbq26i = nz1; bq26y = bq26b0 * bq26i + bq26b1 * bq26x1 + bq26b2 * bq26x2 - bq26a1 * bq26y1 - bq26a2 * bq26y2; bq26x2 = bq26x1; bq26x1 = bq26i; bq26y2 = bq26y1; bq26y1 = bq26y;\nbq27i = nz1; bq27y = bq27b0 * bq27i + bq27b1 * bq27x1 + bq27b2 * bq27x2 - bq27a1 * bq27y1 - bq27a2 * bq27y2; bq27x2 = bq27x1; bq27x1 = bq27i; bq27y2 = bq27y1; bq27y1 = bq27y;\nc33s = c33_L * (sin(twopi * c33ph) + 0.07 * sin(twopi * 2 * c33ph) + 0.09 * sin(twopi * 3 * c33ph) + 0.025 * sin(twopi * 5 * c33ph) + 0.5 * sin(twopi * c33ph2) + bq26y * c33_B + bq27y * c33_E);\n// 離 S · light: the sun warms one pedal chamber (the slow beat)\n// 坤 SW · entrance: no voice\n// 坎 N · water out; the sympathetic strings (in temple.room)\n// 艮 NE · silence: no voice\nout1 = c00s * 0.99002 + c01s * 0.97237 + c02s * 0.94609 + c10s * 0.91461 + c11s * 0.87250 + c12s * 0.82264 + c20s * 0.32392 + c21s * 0.23345 + c22s * 0.14090 + c30s * 0.46793 + c31s * 0.38268 + c32s * 0.29404 + c33s * 0.29404;\nout2 = c00s * 0.14090 + c01s * 0.23345 + c02s * 0.32392 + c10s * 0.40434 + c11s * 0.48862 + c12s * 0.56856 + c20s * 0.94609 + c21s * 0.97237 + c22s * 0.99002 + c30s * 0.88377 + c31s * 0.92388 + c32s * 0.95579 + c33s * 0.95579;\nout3 = c00s + c01s + c02s + c10s + c11s + c12s + c20s + c21s + c22s + c30s + c31s + c32s + c33s;\n",
         "fontface": 0,
         "fontsize": 11
        }
       },
       {
        "box": {
         "id": "obj-out1",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          40,
          670,
          50,
          22
         ],
         "text": "out 1"
        }
       },
       {
        "box": {
         "id": "obj-out2",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          110,
          670,
          50,
          22
         ],
         "text": "out 2"
        }
       },
       {
        "box": {
         "id": "obj-out3",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          180,
          670,
          50,
          22
         ],
         "text": "out 3"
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
          "obj-out1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-1",
          1
         ],
         "destination": [
          "obj-out2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-1",
          2
         ],
         "destination": [
          "obj-out3",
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
     "id": "obj-56",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      330,
      446,
      280,
      46
     ],
     "text": "temple.faces — the eight 八卦 faces: 震 E spring · 巽 SE summer · 兌 W autumn · 乾 NW winter play; 離 坤 坎 艮 stay quiet.",
     "fontsize": 9
    }
   },
   {
    "box": {
     "id": "obj-57",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      630,
      420,
      220,
      22
     ],
     "outlettype": [
      "signal",
      "signal",
      "signal"
     ],
     "text": "gen~ @title temple.glass",
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 1,
       "revision": 4,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "dsp.gen",
      "rect": [
       60,
       80,
       1000,
       760
      ],
      "boxes": [
       {
        "box": {
         "id": "obj-1",
         "maxclass": "codebox",
         "numinlets": 1,
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          ""
         ],
         "patching_rect": [
          40,
          80,
          900,
          560
         ],
         "code": "// temple.glass.genexpr — the skywell's nine tuned glass bars, woken by gathered drops (many small swells, never a cymbal), and the rain's soft bed\n// Generated by tools/build_gen.py from the 風雨殿 page's signal graph (omt/ultra/). Edit the builder, not this file.\n// Params ending _t/_k are a target and its one-pole coefficient, sent by the planner (om.temple.planner.js).\n// in:  none\n// out: out1 glassL, out2 glassR, out3 bed\n\nParam bed_t(0.0);\nParam bed_k(0);\nHistory h_bed(0.0);\nHistory ka(0);\nHistory kr1(0);\nHistory kr1l(0);\nHistory kr2(0);\nHistory kr3(0);\nParam g0_n(0);\nParam g0_a(0);\nParam g0_p(0);\nParam g0_l(0);\nHistory g0hn(0);\nHistory g0sl(0);\nHistory g00tm(0);\nHistory g00A(0);\nHistory g00gl(0);\nHistory g00gr(0);\nHistory g00lg(0);\nHistory g00e1(0);\nHistory g00e2(0);\nHistory g00e3(0);\nHistory g00ph(0);\nHistory g01tm(0);\nHistory g01A(0);\nHistory g01gl(0);\nHistory g01gr(0);\nHistory g01lg(0);\nHistory g01e1(0);\nHistory g01e2(0);\nHistory g01e3(0);\nHistory g01ph(0);\nParam g1_n(0);\nParam g1_a(0);\nParam g1_p(0);\nParam g1_l(0);\nHistory g1hn(0);\nHistory g1sl(0);\nHistory g10tm(0);\nHistory g10A(0);\nHistory g10gl(0);\nHistory g10gr(0);\nHistory g10lg(0);\nHistory g10e1(0);\nHistory g10e2(0);\nHistory g10e3(0);\nHistory g10ph(0);\nHistory g11tm(0);\nHistory g11A(0);\nHistory g11gl(0);\nHistory g11gr(0);\nHistory g11lg(0);\nHistory g11e1(0);\nHistory g11e2(0);\nHistory g11e3(0);\nHistory g11ph(0);\nParam g2_n(0);\nParam g2_a(0);\nParam g2_p(0);\nParam g2_l(0);\nHistory g2hn(0);\nHistory g2sl(0);\nHistory g20tm(0);\nHistory g20A(0);\nHistory g20gl(0);\nHistory g20gr(0);\nHistory g20lg(0);\nHistory g20e1(0);\nHistory g20e2(0);\nHistory g20e3(0);\nHistory g20ph(0);\nHistory g21tm(0);\nHistory g21A(0);\nHistory g21gl(0);\nHistory g21gr(0);\nHistory g21lg(0);\nHistory g21e1(0);\nHistory g21e2(0);\nHistory g21e3(0);\nHistory g21ph(0);\nParam g3_n(0);\nParam g3_a(0);\nParam g3_p(0);\nParam g3_l(0);\nHistory g3hn(0);\nHistory g3sl(0);\nHistory g30tm(0);\nHistory g30A(0);\nHistory g30gl(0);\nHistory g30gr(0);\nHistory g30lg(0);\nHistory g30e1(0);\nHistory g30e2(0);\nHistory g30e3(0);\nHistory g30ph(0);\nHistory g31tm(0);\nHistory g31A(0);\nHistory g31gl(0);\nHistory g31gr(0);\nHistory g31lg(0);\nHistory g31e1(0);\nHistory g31e2(0);\nHistory g31e3(0);\nHistory g31ph(0);\nParam g4_n(0);\nParam g4_a(0);\nParam g4_p(0);\nParam g4_l(0);\nHistory g4hn(0);\nHistory g4sl(0);\nHistory g40tm(0);\nHistory g40A(0);\nHistory g40gl(0);\nHistory g40gr(0);\nHistory g40lg(0);\nHistory g40e1(0);\nHistory g40e2(0);\nHistory g40e3(0);\nHistory g40ph(0);\nHistory g41tm(0);\nHistory g41A(0);\nHistory g41gl(0);\nHistory g41gr(0);\nHistory g41lg(0);\nHistory g41e1(0);\nHistory g41e2(0);\nHistory g41e3(0);\nHistory g41ph(0);\nParam g5_n(0);\nParam g5_a(0);\nParam g5_p(0);\nParam g5_l(0);\nHistory g5hn(0);\nHistory g5sl(0);\nHistory g50tm(0);\nHistory g50A(0);\nHistory g50gl(0);\nHistory g50gr(0);\nHistory g50lg(0);\nHistory g50e1(0);\nHistory g50e2(0);\nHistory g50e3(0);\nHistory g50ph(0);\nHistory g51tm(0);\nHistory g51A(0);\nHistory g51gl(0);\nHistory g51gr(0);\nHistory g51lg(0);\nHistory g51e1(0);\nHistory g51e2(0);\nHistory g51e3(0);\nHistory g51ph(0);\nParam g6_n(0);\nParam g6_a(0);\nParam g6_p(0);\nParam g6_l(0);\nHistory g6hn(0);\nHistory g6sl(0);\nHistory g60tm(0);\nHistory g60A(0);\nHistory g60gl(0);\nHistory g60gr(0);\nHistory g60lg(0);\nHistory g60e1(0);\nHistory g60e2(0);\nHistory g60e3(0);\nHistory g60ph(0);\nHistory g61tm(0);\nHistory g61A(0);\nHistory g61gl(0);\nHistory g61gr(0);\nHistory g61lg(0);\nHistory g61e1(0);\nHistory g61e2(0);\nHistory g61e3(0);\nHistory g61ph(0);\nParam g7_n(0);\nParam g7_a(0);\nParam g7_p(0);\nParam g7_l(0);\nHistory g7hn(0);\nHistory g7sl(0);\nHistory g70tm(0);\nHistory g70A(0);\nHistory g70gl(0);\nHistory g70gr(0);\nHistory g70lg(0);\nHistory g70e1(0);\nHistory g70e2(0);\nHistory g70e3(0);\nHistory g70ph(0);\nHistory g71tm(0);\nHistory g71A(0);\nHistory g71gl(0);\nHistory g71gr(0);\nHistory g71lg(0);\nHistory g71e1(0);\nHistory g71e2(0);\nHistory g71e3(0);\nHistory g71ph(0);\nParam g8_n(0);\nParam g8_a(0);\nParam g8_p(0);\nParam g8_l(0);\nHistory g8hn(0);\nHistory g8sl(0);\nHistory g80tm(0);\nHistory g80A(0);\nHistory g80gl(0);\nHistory g80gr(0);\nHistory g80lg(0);\nHistory g80e1(0);\nHistory g80e2(0);\nHistory g80e3(0);\nHistory g80ph(0);\nHistory g81tm(0);\nHistory g81A(0);\nHistory g81gl(0);\nHistory g81gr(0);\nHistory g81lg(0);\nHistory g81e1(0);\nHistory g81e2(0);\nHistory g81e3(0);\nHistory g81ph(0);\nHistory bq1x1(0);\nHistory bq1x2(0);\nHistory bq1y1(0);\nHistory bq1y2(0);\nHistory bq1b0(0);\nHistory bq1b1(0);\nHistory bq1b2(0);\nHistory bq1a1(0);\nHistory bq1a2(0);\nHistory bq2x1(0);\nHistory bq2x2(0);\nHistory bq2y1(0);\nHistory bq2y2(0);\nHistory bq2b0(0);\nHistory bq2b1(0);\nHistory bq2b2(0);\nHistory bq2a1(0);\nHistory bq2a2(0);\nHistory rs3(3997);\nHistory bq4x1(0);\nHistory bq4x2(0);\nHistory bq4y1(0);\nHistory bq4y2(0);\nHistory bq4b0(0);\nHistory bq4b1(0);\nHistory bq4b2(0);\nHistory bq4a1(0);\nHistory bq4a2(0);\nHistory bq5x1(0);\nHistory bq5x2(0);\nHistory bq5y1(0);\nHistory bq5y2(0);\nHistory bq5b0(0);\nHistory bq5b1(0);\nHistory bq5b2(0);\nHistory bq5a1(0);\nHistory bq5a2(0);\nHistory inited(0);\nHistory ctr(0);\n\nif (inited == 0) {\n  ka = 1 - exp(-1 / (0.1 * samplerate)); kr1 = 1 - exp(-1 / (1.2 * samplerate)); kr1l = 1 - exp(-1 / (1.8 * samplerate)); kr2 = 1 - exp(-1 / (0.4 * samplerate)); kr3 = 1 - exp(-1 / (0.2 * samplerate));\n  w0 = twopi * clamp(1800, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.5) / 20)); a0 = 1 + al; bq1b0 = ((1 - cw) / 2) / a0; bq1b1 = (1 - cw) / a0; bq1b2 = ((1 - cw) / 2) / a0; bq1a1 = (-2 * cw) / a0; bq1a2 = (1 - al) / a0;\n  w0 = twopi * clamp(1800, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.5) / 20)); a0 = 1 + al; bq2b0 = ((1 - cw) / 2) / a0; bq2b1 = (1 - cw) / a0; bq2b2 = ((1 - cw) / 2) / a0; bq2a1 = (-2 * cw) / a0; bq2a2 = (1 - al) / a0;\n  w0 = twopi * clamp(260, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (1) / 20)); a0 = 1 + al; bq4b0 = ((1 + cw) / 2) / a0; bq4b1 = (-(1 + cw)) / a0; bq4b2 = ((1 + cw) / 2) / a0; bq4a1 = (-2 * cw) / a0; bq4a2 = (1 - al) / a0;\n  w0 = twopi * clamp(1100, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (1) / 20)); a0 = 1 + al; bq5b0 = ((1 - cw) / 2) / a0; bq5b1 = (1 - cw) / a0; bq5b2 = ((1 - cw) / 2) / a0; bq5a1 = (-2 * cw) / a0; bq5a2 = (1 - al) / a0;\n  inited = 1;\n}\ndynq = 0;\nif (ctr == 0) { dynq = 1; }\nctr = ctr + 1;\nif (ctr >= 64) { ctr = 0; }\nbed = bed_t + (h_bed - bed_t) * bed_k; h_bed = bed;\ngsl = 0; gsr = 0;\n// bar 0: 330 Hz, partial 6 of A 55\nif (g0_n != g0hn) { g0hn = g0_n; g0pp = clamp(g0_p, -1, 1); if (g0sl == 0) { g0sl = 1; g00tm = floor(0.3 * samplerate); g00A = g0_a; g00lg = g0_l; g00gl = cos((g0pp + 1) * 0.78539816); g00gr = sin((g0pp + 1) * 0.78539816); } else { g0sl = 0; g01tm = floor(0.3 * samplerate); g01A = g0_a; g01lg = g0_l; g01gl = cos((g0pp + 1) * 0.78539816); g01gr = sin((g0pp + 1) * 0.78539816); } }\nif (g00tm > 0) { g00tm = g00tm - 1; g00e1 = g00e1 + (0.15 - g00e1) * ka; g00e2 = g00e2 + (0.014 - g00e2) * ka; g00e3 = g00e3 + (0.004 - g00e3) * ka; } else { g00e1 = g00e1 - g00e1 * (g00lg > 0.5 ? kr1l : kr1); g00e2 = g00e2 - g00e2 * kr2; g00e3 = g00e3 - g00e3 * kr3; }\nif (g00e1 > 0.0000005) { g00ph = g00ph + 330 / samplerate; g00ph = g00ph - floor(g00ph); g00s = g00A * (g00e1 * sin(twopi * g00ph) + g00e2 * sin(twopi * 2 * g00ph) + g00e3 * sin(twopi * 3 * g00ph)); gsl = gsl + g00s * g00gl; gsr = gsr + g00s * g00gr; } else { g00ph = 0; }\nif (g01tm > 0) { g01tm = g01tm - 1; g01e1 = g01e1 + (0.15 - g01e1) * ka; g01e2 = g01e2 + (0.014 - g01e2) * ka; g01e3 = g01e3 + (0.004 - g01e3) * ka; } else { g01e1 = g01e1 - g01e1 * (g01lg > 0.5 ? kr1l : kr1); g01e2 = g01e2 - g01e2 * kr2; g01e3 = g01e3 - g01e3 * kr3; }\nif (g01e1 > 0.0000005) { g01ph = g01ph + 330 / samplerate; g01ph = g01ph - floor(g01ph); g01s = g01A * (g01e1 * sin(twopi * g01ph) + g01e2 * sin(twopi * 2 * g01ph) + g01e3 * sin(twopi * 3 * g01ph)); gsl = gsl + g01s * g01gl; gsr = gsr + g01s * g01gr; } else { g01ph = 0; }\n// bar 1: 440 Hz, partial 8 of A 55\nif (g1_n != g1hn) { g1hn = g1_n; g1pp = clamp(g1_p, -1, 1); if (g1sl == 0) { g1sl = 1; g10tm = floor(0.3 * samplerate); g10A = g1_a; g10lg = g1_l; g10gl = cos((g1pp + 1) * 0.78539816); g10gr = sin((g1pp + 1) * 0.78539816); } else { g1sl = 0; g11tm = floor(0.3 * samplerate); g11A = g1_a; g11lg = g1_l; g11gl = cos((g1pp + 1) * 0.78539816); g11gr = sin((g1pp + 1) * 0.78539816); } }\nif (g10tm > 0) { g10tm = g10tm - 1; g10e1 = g10e1 + (0.15 - g10e1) * ka; g10e2 = g10e2 + (0.014 - g10e2) * ka; g10e3 = g10e3 + (0.004 - g10e3) * ka; } else { g10e1 = g10e1 - g10e1 * (g10lg > 0.5 ? kr1l : kr1); g10e2 = g10e2 - g10e2 * kr2; g10e3 = g10e3 - g10e3 * kr3; }\nif (g10e1 > 0.0000005) { g10ph = g10ph + 440 / samplerate; g10ph = g10ph - floor(g10ph); g10s = g10A * (g10e1 * sin(twopi * g10ph) + g10e2 * sin(twopi * 2 * g10ph) + g10e3 * sin(twopi * 3 * g10ph)); gsl = gsl + g10s * g10gl; gsr = gsr + g10s * g10gr; } else { g10ph = 0; }\nif (g11tm > 0) { g11tm = g11tm - 1; g11e1 = g11e1 + (0.15 - g11e1) * ka; g11e2 = g11e2 + (0.014 - g11e2) * ka; g11e3 = g11e3 + (0.004 - g11e3) * ka; } else { g11e1 = g11e1 - g11e1 * (g11lg > 0.5 ? kr1l : kr1); g11e2 = g11e2 - g11e2 * kr2; g11e3 = g11e3 - g11e3 * kr3; }\nif (g11e1 > 0.0000005) { g11ph = g11ph + 440 / samplerate; g11ph = g11ph - floor(g11ph); g11s = g11A * (g11e1 * sin(twopi * g11ph) + g11e2 * sin(twopi * 2 * g11ph) + g11e3 * sin(twopi * 3 * g11ph)); gsl = gsl + g11s * g11gl; gsr = gsr + g11s * g11gr; } else { g11ph = 0; }\n// bar 2: 495 Hz, partial 9 of A 55\nif (g2_n != g2hn) { g2hn = g2_n; g2pp = clamp(g2_p, -1, 1); if (g2sl == 0) { g2sl = 1; g20tm = floor(0.3 * samplerate); g20A = g2_a; g20lg = g2_l; g20gl = cos((g2pp + 1) * 0.78539816); g20gr = sin((g2pp + 1) * 0.78539816); } else { g2sl = 0; g21tm = floor(0.3 * samplerate); g21A = g2_a; g21lg = g2_l; g21gl = cos((g2pp + 1) * 0.78539816); g21gr = sin((g2pp + 1) * 0.78539816); } }\nif (g20tm > 0) { g20tm = g20tm - 1; g20e1 = g20e1 + (0.15 - g20e1) * ka; g20e2 = g20e2 + (0.014 - g20e2) * ka; g20e3 = g20e3 + (0.004 - g20e3) * ka; } else { g20e1 = g20e1 - g20e1 * (g20lg > 0.5 ? kr1l : kr1); g20e2 = g20e2 - g20e2 * kr2; g20e3 = g20e3 - g20e3 * kr3; }\nif (g20e1 > 0.0000005) { g20ph = g20ph + 495 / samplerate; g20ph = g20ph - floor(g20ph); g20s = g20A * (g20e1 * sin(twopi * g20ph) + g20e2 * sin(twopi * 2 * g20ph) + g20e3 * sin(twopi * 3 * g20ph)); gsl = gsl + g20s * g20gl; gsr = gsr + g20s * g20gr; } else { g20ph = 0; }\nif (g21tm > 0) { g21tm = g21tm - 1; g21e1 = g21e1 + (0.15 - g21e1) * ka; g21e2 = g21e2 + (0.014 - g21e2) * ka; g21e3 = g21e3 + (0.004 - g21e3) * ka; } else { g21e1 = g21e1 - g21e1 * (g21lg > 0.5 ? kr1l : kr1); g21e2 = g21e2 - g21e2 * kr2; g21e3 = g21e3 - g21e3 * kr3; }\nif (g21e1 > 0.0000005) { g21ph = g21ph + 495 / samplerate; g21ph = g21ph - floor(g21ph); g21s = g21A * (g21e1 * sin(twopi * g21ph) + g21e2 * sin(twopi * 2 * g21ph) + g21e3 * sin(twopi * 3 * g21ph)); gsl = gsl + g21s * g21gl; gsr = gsr + g21s * g21gr; } else { g21ph = 0; }\n// bar 3: 550 Hz, partial 10 of A 55\nif (g3_n != g3hn) { g3hn = g3_n; g3pp = clamp(g3_p, -1, 1); if (g3sl == 0) { g3sl = 1; g30tm = floor(0.3 * samplerate); g30A = g3_a; g30lg = g3_l; g30gl = cos((g3pp + 1) * 0.78539816); g30gr = sin((g3pp + 1) * 0.78539816); } else { g3sl = 0; g31tm = floor(0.3 * samplerate); g31A = g3_a; g31lg = g3_l; g31gl = cos((g3pp + 1) * 0.78539816); g31gr = sin((g3pp + 1) * 0.78539816); } }\nif (g30tm > 0) { g30tm = g30tm - 1; g30e1 = g30e1 + (0.15 - g30e1) * ka; g30e2 = g30e2 + (0.014 - g30e2) * ka; g30e3 = g30e3 + (0.004 - g30e3) * ka; } else { g30e1 = g30e1 - g30e1 * (g30lg > 0.5 ? kr1l : kr1); g30e2 = g30e2 - g30e2 * kr2; g30e3 = g30e3 - g30e3 * kr3; }\nif (g30e1 > 0.0000005) { g30ph = g30ph + 550 / samplerate; g30ph = g30ph - floor(g30ph); g30s = g30A * (g30e1 * sin(twopi * g30ph) + g30e2 * sin(twopi * 2 * g30ph) + g30e3 * sin(twopi * 3 * g30ph)); gsl = gsl + g30s * g30gl; gsr = gsr + g30s * g30gr; } else { g30ph = 0; }\nif (g31tm > 0) { g31tm = g31tm - 1; g31e1 = g31e1 + (0.15 - g31e1) * ka; g31e2 = g31e2 + (0.014 - g31e2) * ka; g31e3 = g31e3 + (0.004 - g31e3) * ka; } else { g31e1 = g31e1 - g31e1 * (g31lg > 0.5 ? kr1l : kr1); g31e2 = g31e2 - g31e2 * kr2; g31e3 = g31e3 - g31e3 * kr3; }\nif (g31e1 > 0.0000005) { g31ph = g31ph + 550 / samplerate; g31ph = g31ph - floor(g31ph); g31s = g31A * (g31e1 * sin(twopi * g31ph) + g31e2 * sin(twopi * 2 * g31ph) + g31e3 * sin(twopi * 3 * g31ph)); gsl = gsl + g31s * g31gl; gsr = gsr + g31s * g31gr; } else { g31ph = 0; }\n// bar 4: 605 Hz, partial 11 of A 55\nif (g4_n != g4hn) { g4hn = g4_n; g4pp = clamp(g4_p, -1, 1); if (g4sl == 0) { g4sl = 1; g40tm = floor(0.3 * samplerate); g40A = g4_a; g40lg = g4_l; g40gl = cos((g4pp + 1) * 0.78539816); g40gr = sin((g4pp + 1) * 0.78539816); } else { g4sl = 0; g41tm = floor(0.3 * samplerate); g41A = g4_a; g41lg = g4_l; g41gl = cos((g4pp + 1) * 0.78539816); g41gr = sin((g4pp + 1) * 0.78539816); } }\nif (g40tm > 0) { g40tm = g40tm - 1; g40e1 = g40e1 + (0.15 - g40e1) * ka; g40e2 = g40e2 + (0.014 - g40e2) * ka; g40e3 = g40e3 + (0.004 - g40e3) * ka; } else { g40e1 = g40e1 - g40e1 * (g40lg > 0.5 ? kr1l : kr1); g40e2 = g40e2 - g40e2 * kr2; g40e3 = g40e3 - g40e3 * kr3; }\nif (g40e1 > 0.0000005) { g40ph = g40ph + 605 / samplerate; g40ph = g40ph - floor(g40ph); g40s = g40A * (g40e1 * sin(twopi * g40ph) + g40e2 * sin(twopi * 2 * g40ph) + g40e3 * sin(twopi * 3 * g40ph)); gsl = gsl + g40s * g40gl; gsr = gsr + g40s * g40gr; } else { g40ph = 0; }\nif (g41tm > 0) { g41tm = g41tm - 1; g41e1 = g41e1 + (0.15 - g41e1) * ka; g41e2 = g41e2 + (0.014 - g41e2) * ka; g41e3 = g41e3 + (0.004 - g41e3) * ka; } else { g41e1 = g41e1 - g41e1 * (g41lg > 0.5 ? kr1l : kr1); g41e2 = g41e2 - g41e2 * kr2; g41e3 = g41e3 - g41e3 * kr3; }\nif (g41e1 > 0.0000005) { g41ph = g41ph + 605 / samplerate; g41ph = g41ph - floor(g41ph); g41s = g41A * (g41e1 * sin(twopi * g41ph) + g41e2 * sin(twopi * 2 * g41ph) + g41e3 * sin(twopi * 3 * g41ph)); gsl = gsl + g41s * g41gl; gsr = gsr + g41s * g41gr; } else { g41ph = 0; }\n// bar 5: 660 Hz, partial 12 of A 55\nif (g5_n != g5hn) { g5hn = g5_n; g5pp = clamp(g5_p, -1, 1); if (g5sl == 0) { g5sl = 1; g50tm = floor(0.3 * samplerate); g50A = g5_a; g50lg = g5_l; g50gl = cos((g5pp + 1) * 0.78539816); g50gr = sin((g5pp + 1) * 0.78539816); } else { g5sl = 0; g51tm = floor(0.3 * samplerate); g51A = g5_a; g51lg = g5_l; g51gl = cos((g5pp + 1) * 0.78539816); g51gr = sin((g5pp + 1) * 0.78539816); } }\nif (g50tm > 0) { g50tm = g50tm - 1; g50e1 = g50e1 + (0.15 - g50e1) * ka; g50e2 = g50e2 + (0.014 - g50e2) * ka; g50e3 = g50e3 + (0.004 - g50e3) * ka; } else { g50e1 = g50e1 - g50e1 * (g50lg > 0.5 ? kr1l : kr1); g50e2 = g50e2 - g50e2 * kr2; g50e3 = g50e3 - g50e3 * kr3; }\nif (g50e1 > 0.0000005) { g50ph = g50ph + 660 / samplerate; g50ph = g50ph - floor(g50ph); g50s = g50A * (g50e1 * sin(twopi * g50ph) + g50e2 * sin(twopi * 2 * g50ph) + g50e3 * sin(twopi * 3 * g50ph)); gsl = gsl + g50s * g50gl; gsr = gsr + g50s * g50gr; } else { g50ph = 0; }\nif (g51tm > 0) { g51tm = g51tm - 1; g51e1 = g51e1 + (0.15 - g51e1) * ka; g51e2 = g51e2 + (0.014 - g51e2) * ka; g51e3 = g51e3 + (0.004 - g51e3) * ka; } else { g51e1 = g51e1 - g51e1 * (g51lg > 0.5 ? kr1l : kr1); g51e2 = g51e2 - g51e2 * kr2; g51e3 = g51e3 - g51e3 * kr3; }\nif (g51e1 > 0.0000005) { g51ph = g51ph + 660 / samplerate; g51ph = g51ph - floor(g51ph); g51s = g51A * (g51e1 * sin(twopi * g51ph) + g51e2 * sin(twopi * 2 * g51ph) + g51e3 * sin(twopi * 3 * g51ph)); gsl = gsl + g51s * g51gl; gsr = gsr + g51s * g51gr; } else { g51ph = 0; }\n// bar 6: 715 Hz, partial 13 of A 55\nif (g6_n != g6hn) { g6hn = g6_n; g6pp = clamp(g6_p, -1, 1); if (g6sl == 0) { g6sl = 1; g60tm = floor(0.3 * samplerate); g60A = g6_a; g60lg = g6_l; g60gl = cos((g6pp + 1) * 0.78539816); g60gr = sin((g6pp + 1) * 0.78539816); } else { g6sl = 0; g61tm = floor(0.3 * samplerate); g61A = g6_a; g61lg = g6_l; g61gl = cos((g6pp + 1) * 0.78539816); g61gr = sin((g6pp + 1) * 0.78539816); } }\nif (g60tm > 0) { g60tm = g60tm - 1; g60e1 = g60e1 + (0.15 - g60e1) * ka; g60e2 = g60e2 + (0.014 - g60e2) * ka; g60e3 = g60e3 + (0.004 - g60e3) * ka; } else { g60e1 = g60e1 - g60e1 * (g60lg > 0.5 ? kr1l : kr1); g60e2 = g60e2 - g60e2 * kr2; g60e3 = g60e3 - g60e3 * kr3; }\nif (g60e1 > 0.0000005) { g60ph = g60ph + 715 / samplerate; g60ph = g60ph - floor(g60ph); g60s = g60A * (g60e1 * sin(twopi * g60ph) + g60e2 * sin(twopi * 2 * g60ph) + g60e3 * sin(twopi * 3 * g60ph)); gsl = gsl + g60s * g60gl; gsr = gsr + g60s * g60gr; } else { g60ph = 0; }\nif (g61tm > 0) { g61tm = g61tm - 1; g61e1 = g61e1 + (0.15 - g61e1) * ka; g61e2 = g61e2 + (0.014 - g61e2) * ka; g61e3 = g61e3 + (0.004 - g61e3) * ka; } else { g61e1 = g61e1 - g61e1 * (g61lg > 0.5 ? kr1l : kr1); g61e2 = g61e2 - g61e2 * kr2; g61e3 = g61e3 - g61e3 * kr3; }\nif (g61e1 > 0.0000005) { g61ph = g61ph + 715 / samplerate; g61ph = g61ph - floor(g61ph); g61s = g61A * (g61e1 * sin(twopi * g61ph) + g61e2 * sin(twopi * 2 * g61ph) + g61e3 * sin(twopi * 3 * g61ph)); gsl = gsl + g61s * g61gl; gsr = gsr + g61s * g61gr; } else { g61ph = 0; }\n// bar 7: 770 Hz, partial 14 of A 55\nif (g7_n != g7hn) { g7hn = g7_n; g7pp = clamp(g7_p, -1, 1); if (g7sl == 0) { g7sl = 1; g70tm = floor(0.3 * samplerate); g70A = g7_a; g70lg = g7_l; g70gl = cos((g7pp + 1) * 0.78539816); g70gr = sin((g7pp + 1) * 0.78539816); } else { g7sl = 0; g71tm = floor(0.3 * samplerate); g71A = g7_a; g71lg = g7_l; g71gl = cos((g7pp + 1) * 0.78539816); g71gr = sin((g7pp + 1) * 0.78539816); } }\nif (g70tm > 0) { g70tm = g70tm - 1; g70e1 = g70e1 + (0.15 - g70e1) * ka; g70e2 = g70e2 + (0.014 - g70e2) * ka; g70e3 = g70e3 + (0.004 - g70e3) * ka; } else { g70e1 = g70e1 - g70e1 * (g70lg > 0.5 ? kr1l : kr1); g70e2 = g70e2 - g70e2 * kr2; g70e3 = g70e3 - g70e3 * kr3; }\nif (g70e1 > 0.0000005) { g70ph = g70ph + 770 / samplerate; g70ph = g70ph - floor(g70ph); g70s = g70A * (g70e1 * sin(twopi * g70ph) + g70e2 * sin(twopi * 2 * g70ph) + g70e3 * sin(twopi * 3 * g70ph)); gsl = gsl + g70s * g70gl; gsr = gsr + g70s * g70gr; } else { g70ph = 0; }\nif (g71tm > 0) { g71tm = g71tm - 1; g71e1 = g71e1 + (0.15 - g71e1) * ka; g71e2 = g71e2 + (0.014 - g71e2) * ka; g71e3 = g71e3 + (0.004 - g71e3) * ka; } else { g71e1 = g71e1 - g71e1 * (g71lg > 0.5 ? kr1l : kr1); g71e2 = g71e2 - g71e2 * kr2; g71e3 = g71e3 - g71e3 * kr3; }\nif (g71e1 > 0.0000005) { g71ph = g71ph + 770 / samplerate; g71ph = g71ph - floor(g71ph); g71s = g71A * (g71e1 * sin(twopi * g71ph) + g71e2 * sin(twopi * 2 * g71ph) + g71e3 * sin(twopi * 3 * g71ph)); gsl = gsl + g71s * g71gl; gsr = gsr + g71s * g71gr; } else { g71ph = 0; }\n// bar 8: 880 Hz, partial 16 of A 55\nif (g8_n != g8hn) { g8hn = g8_n; g8pp = clamp(g8_p, -1, 1); if (g8sl == 0) { g8sl = 1; g80tm = floor(0.3 * samplerate); g80A = g8_a; g80lg = g8_l; g80gl = cos((g8pp + 1) * 0.78539816); g80gr = sin((g8pp + 1) * 0.78539816); } else { g8sl = 0; g81tm = floor(0.3 * samplerate); g81A = g8_a; g81lg = g8_l; g81gl = cos((g8pp + 1) * 0.78539816); g81gr = sin((g8pp + 1) * 0.78539816); } }\nif (g80tm > 0) { g80tm = g80tm - 1; g80e1 = g80e1 + (0.15 - g80e1) * ka; g80e2 = g80e2 + (0.014 - g80e2) * ka; g80e3 = g80e3 + (0.004 - g80e3) * ka; } else { g80e1 = g80e1 - g80e1 * (g80lg > 0.5 ? kr1l : kr1); g80e2 = g80e2 - g80e2 * kr2; g80e3 = g80e3 - g80e3 * kr3; }\nif (g80e1 > 0.0000005) { g80ph = g80ph + 880 / samplerate; g80ph = g80ph - floor(g80ph); g80s = g80A * (g80e1 * sin(twopi * g80ph) + g80e2 * sin(twopi * 2 * g80ph) + g80e3 * sin(twopi * 3 * g80ph)); gsl = gsl + g80s * g80gl; gsr = gsr + g80s * g80gr; } else { g80ph = 0; }\nif (g81tm > 0) { g81tm = g81tm - 1; g81e1 = g81e1 + (0.15 - g81e1) * ka; g81e2 = g81e2 + (0.014 - g81e2) * ka; g81e3 = g81e3 + (0.004 - g81e3) * ka; } else { g81e1 = g81e1 - g81e1 * (g81lg > 0.5 ? kr1l : kr1); g81e2 = g81e2 - g81e2 * kr2; g81e3 = g81e3 - g81e3 * kr3; }\nif (g81e1 > 0.0000005) { g81ph = g81ph + 880 / samplerate; g81ph = g81ph - floor(g81ph); g81s = g81A * (g81e1 * sin(twopi * g81ph) + g81e2 * sin(twopi * 2 * g81ph) + g81e3 * sin(twopi * 3 * g81ph)); gsl = gsl + g81s * g81gl; gsr = gsr + g81s * g81gr; } else { g81ph = 0; }\nbq1i = gsl; bq1y = bq1b0 * bq1i + bq1b1 * bq1x1 + bq1b2 * bq1x2 - bq1a1 * bq1y1 - bq1a2 * bq1y2; bq1x2 = bq1x1; bq1x1 = bq1i; bq1y2 = bq1y1; bq1y1 = bq1y;\nbq2i = gsr; bq2y = bq2b0 * bq2i + bq2b1 * bq2x1 + bq2b2 * bq2x2 - bq2a1 * bq2y1 - bq2a2 * bq2y2; bq2x2 = bq2x1; bq2x1 = bq2i; bq2y2 = bq2y1; bq2y1 = bq2y;\nrs3n = (rs3 * 16807) % 2147483647; rs3 = rs3n; nz3 = rs3n / 1073741823.5 - 1;\nbq4i = nz3; bq4y = bq4b0 * bq4i + bq4b1 * bq4x1 + bq4b2 * bq4x2 - bq4a1 * bq4y1 - bq4a2 * bq4y2; bq4x2 = bq4x1; bq4x1 = bq4i; bq4y2 = bq4y1; bq4y1 = bq4y;\nbq5i = bq4y; bq5y = bq5b0 * bq5i + bq5b1 * bq5x1 + bq5b2 * bq5x2 - bq5a1 * bq5y1 - bq5a2 * bq5y2; bq5x2 = bq5x1; bq5x1 = bq5i; bq5y2 = bq5y1; bq5y1 = bq5y;\nout1 = bq1y; out2 = bq2y; out3 = bq5y * bed;\n",
         "fontface": 0,
         "fontsize": 11
        }
       },
       {
        "box": {
         "id": "obj-out1",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          40,
          670,
          50,
          22
         ],
         "text": "out 1"
        }
       },
       {
        "box": {
         "id": "obj-out2",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          110,
          670,
          50,
          22
         ],
         "text": "out 2"
        }
       },
       {
        "box": {
         "id": "obj-out3",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          180,
          670,
          50,
          22
         ],
         "text": "out 3"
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
          "obj-out1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-1",
          1
         ],
         "destination": [
          "obj-out2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-1",
          2
         ],
         "destination": [
          "obj-out3",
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
     "id": "obj-58",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      630,
      446,
      280,
      46
     ],
     "text": "temple.glass — the skywell's nine tuned bars: each gathered drop wakes a bar like a muted harp string. Many small swells, never a cymbal.",
     "fontsize": 9
    }
   },
   {
    "box": {
     "id": "obj-59",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      930,
      420,
      220,
      22
     ],
     "outlettype": [
      "signal",
      "signal"
     ],
     "text": "gen~ @title temple.air",
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 1,
       "revision": 4,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "dsp.gen",
      "rect": [
       60,
       80,
       1000,
       760
      ],
      "boxes": [
       {
        "box": {
         "id": "obj-1",
         "maxclass": "codebox",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          40,
          80,
          900,
          560
         ],
         "code": "// temple.air.genexpr — wind parting around the building: a windward stream and a darker lee stream, brighter as it gusts\n// Generated by tools/build_gen.py from the 風雨殿 page's signal graph (omt/ultra/). Edit the builder, not this file.\n// Params ending _t/_k are a target and its one-pole coefficient, sent by the planner (om.temple.planner.js).\n// in:  none\n// out: out1 airL, out2 airR\n\nParam air_t(0.0);\nParam air_k(0);\nHistory h_air(0.0);\nParam airf_t(380.0);\nParam airf_k(0);\nHistory h_airf(380.0);\nParam airpan_t(0.0);\nParam airpan_k(0);\nHistory h_airpan(0.0);\nHistory rs1(1993);\nHistory bq2x1(0);\nHistory bq2x2(0);\nHistory bq2y1(0);\nHistory bq2y2(0);\nHistory bq2b0(0);\nHistory bq2b1(0);\nHistory bq2b2(0);\nHistory bq2a1(0);\nHistory bq2a2(0);\nHistory bq3x1(0);\nHistory bq3x2(0);\nHistory bq3y1(0);\nHistory bq3y2(0);\nHistory bq3b0(0);\nHistory bq3b1(0);\nHistory bq3b2(0);\nHistory bq3a1(0);\nHistory bq3a2(0);\nHistory rs4(4999);\nHistory bq5x1(0);\nHistory bq5x2(0);\nHistory bq5y1(0);\nHistory bq5y2(0);\nHistory bq5b0(0);\nHistory bq5b1(0);\nHistory bq5b2(0);\nHistory bq5a1(0);\nHistory bq5a2(0);\nHistory bq6x1(0);\nHistory bq6x2(0);\nHistory bq6y1(0);\nHistory bq6y2(0);\nHistory bq6b0(0);\nHistory bq6b1(0);\nHistory bq6b2(0);\nHistory bq6a1(0);\nHistory bq6a2(0);\nHistory inited(0);\nHistory ctr(0);\n\nif (inited == 0) {\n  w0 = twopi * clamp(1800, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (1) / 20)); a0 = 1 + al; bq3b0 = ((1 - cw) / 2) / a0; bq3b1 = (1 - cw) / a0; bq3b2 = ((1 - cw) / 2) / a0; bq3a1 = (-2 * cw) / a0; bq3a2 = (1 - al) / a0;\n  w0 = twopi * clamp(900, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (1) / 20)); a0 = 1 + al; bq6b0 = ((1 - cw) / 2) / a0; bq6b1 = (1 - cw) / a0; bq6b2 = ((1 - cw) / 2) / a0; bq6a1 = (-2 * cw) / a0; bq6a2 = (1 - al) / a0;\n  inited = 1;\n}\ndynq = 0;\nif (ctr == 0) { dynq = 1; }\nctr = ctr + 1;\nif (ctr >= 64) { ctr = 0; }\nair = air_t + (h_air - air_t) * air_k; h_air = air;\nairf = airf_t + (h_airf - airf_t) * airf_k; h_airf = airf;\nairpan = airpan_t + (h_airpan - airpan_t) * airpan_k; h_airpan = airpan;\nif (dynq == 1) {\n  w0 = twopi * clamp(airf, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (0.8)); a0 = 1 + al; bq2b0 = al / a0; bq2b1 = 0; bq2b2 = (-al) / a0; bq2a1 = (-2 * cw) / a0; bq2a2 = (1 - al) / a0;\n  w0 = twopi * clamp(airf * 0.62, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (0.8)); a0 = 1 + al; bq5b0 = al / a0; bq5b1 = 0; bq5b2 = (-al) / a0; bq5a1 = (-2 * cw) / a0; bq5a2 = (1 - al) / a0;\n}\nrs1n = (rs1 * 16807) % 2147483647; rs1 = rs1n; nz1 = rs1n / 1073741823.5 - 1;\nbq2i = nz1; bq2y = bq2b0 * bq2i + bq2b1 * bq2x1 + bq2b2 * bq2x2 - bq2a1 * bq2y1 - bq2a2 * bq2y2; bq2x2 = bq2x1; bq2x1 = bq2i; bq2y2 = bq2y1; bq2y1 = bq2y;\nbq3i = bq2y; bq3y = bq3b0 * bq3i + bq3b1 * bq3x1 + bq3b2 * bq3x2 - bq3a1 * bq3y1 - bq3a2 * bq3y2; bq3x2 = bq3x1; bq3x1 = bq3i; bq3y2 = bq3y1; bq3y1 = bq3y;\nrs4n = (rs4 * 16807) % 2147483647; rs4 = rs4n; nz4 = rs4n / 1073741823.5 - 1;\nbq5i = nz4; bq5y = bq5b0 * bq5i + bq5b1 * bq5x1 + bq5b2 * bq5x2 - bq5a1 * bq5y1 - bq5a2 * bq5y2; bq5x2 = bq5x1; bq5x1 = bq5i; bq5y2 = bq5y1; bq5y1 = bq5y;\nbq6i = bq5y; bq6y = bq6b0 * bq6i + bq6b1 * bq6x1 + bq6b2 * bq6x2 - bq6a1 * bq6y1 - bq6a2 * bq6y2; bq6x2 = bq6x1; bq6x1 = bq6i; bq6y2 = bq6y1; bq6y1 = bq6y;\nagl = cos((airpan + 1) * 0.78539816); agr = sin((airpan + 1) * 0.78539816);\nout1 = air * (bq3y * agl + 0.35 * bq6y * agr); out2 = air * (bq3y * agr + 0.35 * bq6y * agl);\n",
         "fontface": 0,
         "fontsize": 11
        }
       },
       {
        "box": {
         "id": "obj-out1",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          40,
          670,
          50,
          22
         ],
         "text": "out 1"
        }
       },
       {
        "box": {
         "id": "obj-out2",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          110,
          670,
          50,
          22
         ],
         "text": "out 2"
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
          "obj-out1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-1",
          1
         ],
         "destination": [
          "obj-out2",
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
     "id": "obj-60",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      930,
      446,
      280,
      46
     ],
     "text": "temple.air — the wind itself, parting around the building: a windward stream and a darker lee.",
     "fontsize": 9
    }
   },
   {
    "box": {
     "id": "obj-61",
     "maxclass": "newobj",
     "numinlets": 11,
     "numoutlets": 2,
     "patching_rect": [
      330,
      530,
      560,
      22
     ],
     "outlettype": [
      "signal",
      "signal"
     ],
     "text": "gen~ @title temple.room",
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 1,
       "revision": 4,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "dsp.gen",
      "rect": [
       60,
       80,
       1000,
       760
      ],
      "boxes": [
       {
        "box": {
         "id": "obj-1",
         "maxclass": "codebox",
         "numinlets": 11,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          40,
          80,
          900,
          560
         ],
         "code": "// temple.room.genexpr — the room this building makes: sympathetic strings, the skywell shaft, the four faces' first reflections, and a tail the weather changes\n// Generated by tools/build_gen.py from the 風雨殿 page's signal graph (omt/ultra/). Edit the builder, not this file.\n// Params ending _t/_k are a target and its one-pole coefficient, sent by the planner (om.temple.planner.js).\n// in:  in1 pedalL, in2 pedalR, in3 pedalMono, in4 facesL, in5 facesR, in6 facesMono, in7 glassL, in8 glassR, in9 bed, in10 airL, in11 airR\n// out: out1 roomL, out2 roomR\n\nParam seal_t(0.0);\nParam seal_k(0);\nHistory h_seal(0.0);\nParam roomlp_t(5200.0);\nParam roomlp_k(0);\nHistory h_roomlp(5200.0);\nParam roomsh_t(0.0);\nParam roomsh_k(0);\nHistory h_roomsh(0.0);\nParam verbg_t(0.32);\nParam verbg_k(0);\nHistory h_verbg(0.32);\nParam shaftlp_t(1100.0);\nParam shaftlp_k(0);\nHistory h_shaftlp(1100.0);\nParam face0_t(0.0);\nParam face0_k(0);\nHistory h_face0(0.0);\nParam face1_t(0.0);\nParam face1_k(0);\nHistory h_face1(0.0);\nParam face2_t(0.0);\nParam face2_k(0);\nHistory h_face2(0.0);\nParam face3_t(0.0);\nParam face3_k(0);\nHistory h_face3(0.0);\nHistory bq1x1(0);\nHistory bq1x2(0);\nHistory bq1y1(0);\nHistory bq1y2(0);\nHistory bq1b0(0);\nHistory bq1b1(0);\nHistory bq1b2(0);\nHistory bq1a1(0);\nHistory bq1a2(0);\nHistory bq2x1(0);\nHistory bq2x2(0);\nHistory bq2y1(0);\nHistory bq2y2(0);\nHistory bq2b0(0);\nHistory bq2b1(0);\nHistory bq2b2(0);\nHistory bq2a1(0);\nHistory bq2a2(0);\nHistory bq3x1(0);\nHistory bq3x2(0);\nHistory bq3y1(0);\nHistory bq3y2(0);\nHistory bq3b0(0);\nHistory bq3b1(0);\nHistory bq3b2(0);\nHistory bq3a1(0);\nHistory bq3a2(0);\nHistory bq4x1(0);\nHistory bq4x2(0);\nHistory bq4y1(0);\nHistory bq4y2(0);\nHistory bq4b0(0);\nHistory bq4b1(0);\nHistory bq4b2(0);\nHistory bq4a1(0);\nHistory bq4a2(0);\nHistory bq5x1(0);\nHistory bq5x2(0);\nHistory bq5y1(0);\nHistory bq5y2(0);\nHistory bq5b0(0);\nHistory bq5b1(0);\nHistory bq5b2(0);\nHistory bq5a1(0);\nHistory bq5a2(0);\nHistory bq6x1(0);\nHistory bq6x2(0);\nHistory bq6y1(0);\nHistory bq6y2(0);\nHistory bq6b0(0);\nHistory bq6b1(0);\nHistory bq6b2(0);\nHistory bq6a1(0);\nHistory bq6a2(0);\nHistory bq7x1(0);\nHistory bq7x2(0);\nHistory bq7y1(0);\nHistory bq7y2(0);\nHistory bq7b0(0);\nHistory bq7b1(0);\nHistory bq7b2(0);\nHistory bq7a1(0);\nHistory bq7a2(0);\nHistory bq8x1(0);\nHistory bq8x2(0);\nHistory bq8y1(0);\nHistory bq8y2(0);\nHistory bq8b0(0);\nHistory bq8b1(0);\nHistory bq8b2(0);\nHistory bq8a1(0);\nHistory bq8a2(0);\nHistory bq9x1(0);\nHistory bq9x2(0);\nHistory bq9y1(0);\nHistory bq9y2(0);\nHistory bq9b0(0);\nHistory bq9b1(0);\nHistory bq9b2(0);\nHistory bq9a1(0);\nHistory bq9a2(0);\nHistory bq10x1(0);\nHistory bq10x2(0);\nHistory bq10y1(0);\nHistory bq10y2(0);\nHistory bq10b0(0);\nHistory bq10b1(0);\nHistory bq10b2(0);\nHistory bq10a1(0);\nHistory bq10a2(0);\nHistory bq11x1(0);\nHistory bq11x2(0);\nHistory bq11y1(0);\nHistory bq11y2(0);\nHistory bq11b0(0);\nHistory bq11b1(0);\nHistory bq11b2(0);\nHistory bq11a1(0);\nHistory bq11a2(0);\nHistory bq12x1(0);\nHistory bq12x2(0);\nHistory bq12y1(0);\nHistory bq12y2(0);\nHistory bq12b0(0);\nHistory bq12b1(0);\nHistory bq12b2(0);\nHistory bq12a1(0);\nHistory bq12a2(0);\nHistory bq13x1(0);\nHistory bq13x2(0);\nHistory bq13y1(0);\nHistory bq13y2(0);\nHistory bq13b0(0);\nHistory bq13b1(0);\nHistory bq13b2(0);\nHistory bq13a1(0);\nHistory bq13a2(0);\nHistory bq14x1(0);\nHistory bq14x2(0);\nHistory bq14y1(0);\nHistory bq14y2(0);\nHistory bq14b0(0);\nHistory bq14b1(0);\nHistory bq14b2(0);\nHistory bq14a1(0);\nHistory bq14a2(0);\nHistory bq15x1(0);\nHistory bq15x2(0);\nHistory bq15y1(0);\nHistory bq15y2(0);\nHistory bq15b0(0);\nHistory bq15b1(0);\nHistory bq15b2(0);\nHistory bq15a1(0);\nHistory bq15a2(0);\nHistory bq16x1(0);\nHistory bq16x2(0);\nHistory bq16y1(0);\nHistory bq16y2(0);\nHistory bq16b0(0);\nHistory bq16b1(0);\nHistory bq16b2(0);\nHistory bq16a1(0);\nHistory bq16a2(0);\nHistory bq17x1(0);\nHistory bq17x2(0);\nHistory bq17y1(0);\nHistory bq17y2(0);\nHistory bq17b0(0);\nHistory bq17b1(0);\nHistory bq17b2(0);\nHistory bq17a1(0);\nHistory bq17a2(0);\nHistory bq18x1(0);\nHistory bq18x2(0);\nHistory bq18y1(0);\nHistory bq18y2(0);\nHistory bq18b0(0);\nHistory bq18b1(0);\nHistory bq18b2(0);\nHistory bq18a1(0);\nHistory bq18a2(0);\nHistory bq19x1(0);\nHistory bq19x2(0);\nHistory bq19y1(0);\nHistory bq19y2(0);\nHistory bq19b0(0);\nHistory bq19b1(0);\nHistory bq19b2(0);\nHistory bq19a1(0);\nHistory bq19a2(0);\nHistory bq20x1(0);\nHistory bq20x2(0);\nHistory bq20y1(0);\nHistory bq20y2(0);\nHistory bq20b0(0);\nHistory bq20b1(0);\nHistory bq20b2(0);\nHistory bq20a1(0);\nHistory bq20a2(0);\nHistory bq21x1(0);\nHistory bq21x2(0);\nHistory bq21y1(0);\nHistory bq21y2(0);\nHistory bq21b0(0);\nHistory bq21b1(0);\nHistory bq21b2(0);\nHistory bq21a1(0);\nHistory bq21a2(0);\nHistory bq22x1(0);\nHistory bq22x2(0);\nHistory bq22y1(0);\nHistory bq22y2(0);\nHistory bq22b0(0);\nHistory bq22b1(0);\nHistory bq22b2(0);\nHistory bq22a1(0);\nHistory bq22a2(0);\nHistory bq23x1(0);\nHistory bq23x2(0);\nHistory bq23y1(0);\nHistory bq23y2(0);\nHistory bq23b0(0);\nHistory bq23b1(0);\nHistory bq23b2(0);\nHistory bq23a1(0);\nHistory bq23a2(0);\nHistory bq24x1(0);\nHistory bq24x2(0);\nHistory bq24y1(0);\nHistory bq24y2(0);\nHistory bq24b0(0);\nHistory bq24b1(0);\nHistory bq24b2(0);\nHistory bq24a1(0);\nHistory bq24a2(0);\nHistory bq25x1(0);\nHistory bq25x2(0);\nHistory bq25y1(0);\nHistory bq25y2(0);\nHistory bq25b0(0);\nHistory bq25b1(0);\nHistory bq25b2(0);\nHistory bq25a1(0);\nHistory bq25a2(0);\nHistory bq26x1(0);\nHistory bq26x2(0);\nHistory bq26y1(0);\nHistory bq26y2(0);\nHistory bq26b0(0);\nHistory bq26b1(0);\nHistory bq26b2(0);\nHistory bq26a1(0);\nHistory bq26a2(0);\nHistory bq27x1(0);\nHistory bq27x2(0);\nHistory bq27y1(0);\nHistory bq27y2(0);\nHistory bq27b0(0);\nHistory bq27b1(0);\nHistory bq27b2(0);\nHistory bq27a1(0);\nHistory bq27a2(0);\nHistory bq28x1(0);\nHistory bq28x2(0);\nHistory bq28y1(0);\nHistory bq28y2(0);\nHistory bq28b0(0);\nHistory bq28b1(0);\nHistory bq28b2(0);\nHistory bq28a1(0);\nHistory bq28a2(0);\nHistory bq29x1(0);\nHistory bq29x2(0);\nHistory bq29y1(0);\nHistory bq29y2(0);\nHistory bq29b0(0);\nHistory bq29b1(0);\nHistory bq29b2(0);\nHistory bq29a1(0);\nHistory bq29a2(0);\nHistory bq30x1(0);\nHistory bq30x2(0);\nHistory bq30y1(0);\nHistory bq30y2(0);\nHistory bq30b0(0);\nHistory bq30b1(0);\nHistory bq30b2(0);\nHistory bq30a1(0);\nHistory bq30a2(0);\nDelay shdL(20000);\nDelay shdR(20000);\nHistory shfL(0);\nHistory shfR(0);\nHistory bq31x1(0);\nHistory bq31x2(0);\nHistory bq31y1(0);\nHistory bq31y2(0);\nHistory bq31b0(0);\nHistory bq31b1(0);\nHistory bq31b2(0);\nHistory bq31a1(0);\nHistory bq31a2(0);\nHistory bq32x1(0);\nHistory bq32x2(0);\nHistory bq32y1(0);\nHistory bq32y2(0);\nHistory bq32b0(0);\nHistory bq32b1(0);\nHistory bq32b2(0);\nHistory bq32a1(0);\nHistory bq32a2(0);\nHistory bq33x1(0);\nHistory bq33x2(0);\nHistory bq33y1(0);\nHistory bq33y2(0);\nHistory bq33b0(0);\nHistory bq33b1(0);\nHistory bq33b2(0);\nHistory bq33a1(0);\nHistory bq33a2(0);\nHistory bq34x1(0);\nHistory bq34x2(0);\nHistory bq34y1(0);\nHistory bq34y2(0);\nHistory bq34b0(0);\nHistory bq34b1(0);\nHistory bq34b2(0);\nHistory bq34a1(0);\nHistory bq34a2(0);\nDelay fcd(20000);\nHistory bq35x1(0);\nHistory bq35x2(0);\nHistory bq35y1(0);\nHistory bq35y2(0);\nHistory bq35b0(0);\nHistory bq35b1(0);\nHistory bq35b2(0);\nHistory bq35a1(0);\nHistory bq35a2(0);\nHistory bq36x1(0);\nHistory bq36x2(0);\nHistory bq36y1(0);\nHistory bq36y2(0);\nHistory bq36b0(0);\nHistory bq36b1(0);\nHistory bq36b2(0);\nHistory bq36a1(0);\nHistory bq36a2(0);\nHistory bq37x1(0);\nHistory bq37x2(0);\nHistory bq37y1(0);\nHistory bq37y2(0);\nHistory bq37b0(0);\nHistory bq37b1(0);\nHistory bq37b2(0);\nHistory bq37a1(0);\nHistory bq37a2(0);\nHistory bq38x1(0);\nHistory bq38x2(0);\nHistory bq38y1(0);\nHistory bq38y2(0);\nHistory bq38b0(0);\nHistory bq38b1(0);\nHistory bq38b2(0);\nHistory bq38a1(0);\nHistory bq38a2(0);\nDelay prL(8000);\nDelay prR(8000);\nDelay fd0(12000);\nDelay fd1(12000);\nDelay fd2(12000);\nDelay fd3(12000);\nDelay fd4(12000);\nDelay fd5(12000);\nHistory fg0(0);\nHistory fh0(0);\nHistory fl0(0);\nHistory fn0(0);\nHistory fg1(0);\nHistory fh1(0);\nHistory fl1(0);\nHistory fn1(0);\nHistory fg2(0);\nHistory fh2(0);\nHistory fl2(0);\nHistory fn2(0);\nHistory fg3(0);\nHistory fh3(0);\nHistory fl3(0);\nHistory fn3(0);\nHistory fg4(0);\nHistory fh4(0);\nHistory fl4(0);\nHistory fn4(0);\nHistory fg5(0);\nHistory fh5(0);\nHistory fl5(0);\nHistory fn5(0);\nHistory kd(0);\nHistory hfo(0);\nHistory ol1(0);\nHistory ol2(0);\nHistory md1(0);\nHistory md2(0);\nHistory bq39x1(0);\nHistory bq39x2(0);\nHistory bq39y1(0);\nHistory bq39y2(0);\nHistory bq39b0(0);\nHistory bq39b1(0);\nHistory bq39b2(0);\nHistory bq39a1(0);\nHistory bq39a2(0);\nHistory bq40x1(0);\nHistory bq40x2(0);\nHistory bq40y1(0);\nHistory bq40y2(0);\nHistory bq40b0(0);\nHistory bq40b1(0);\nHistory bq40b2(0);\nHistory bq40a1(0);\nHistory bq40a2(0);\nHistory bq41x1(0);\nHistory bq41x2(0);\nHistory bq41y1(0);\nHistory bq41y2(0);\nHistory bq41b0(0);\nHistory bq41b1(0);\nHistory bq41b2(0);\nHistory bq41a1(0);\nHistory bq41a2(0);\nHistory bq42x1(0);\nHistory bq42x2(0);\nHistory bq42y1(0);\nHistory bq42y2(0);\nHistory bq42b0(0);\nHistory bq42b1(0);\nHistory bq42b2(0);\nHistory bq42a1(0);\nHistory bq42a2(0);\nHistory bq43x1(0);\nHistory bq43x2(0);\nHistory bq43y1(0);\nHistory bq43y2(0);\nHistory bq43b0(0);\nHistory bq43b1(0);\nHistory bq43b2(0);\nHistory bq43a1(0);\nHistory bq43a2(0);\nHistory bq44x1(0);\nHistory bq44x2(0);\nHistory bq44y1(0);\nHistory bq44y2(0);\nHistory bq44b0(0);\nHistory bq44b1(0);\nHistory bq44b2(0);\nHistory bq44a1(0);\nHistory bq44a2(0);\nHistory inited(0);\nHistory ctr(0);\n\nif (inited == 0) {\n  w0 = twopi * clamp(110, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (300.065)); a0 = 1 + al; bq1b0 = al / a0; bq1b1 = 0; bq1b2 = (-al) / a0; bq1a1 = (-2 * cw) / a0; bq1a2 = (1 - al) / a0;\n  w0 = twopi * clamp(110, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (300.065)); a0 = 1 + al; bq2b0 = al / a0; bq2b1 = 0; bq2b2 = (-al) / a0; bq2a1 = (-2 * cw) / a0; bq2a2 = (1 - al) / a0;\n  w0 = twopi * clamp(165, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (390.085)); a0 = 1 + al; bq3b0 = al / a0; bq3b1 = 0; bq3b2 = (-al) / a0; bq3a1 = (-2 * cw) / a0; bq3a2 = (1 - al) / a0;\n  w0 = twopi * clamp(165, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (390.085)); a0 = 1 + al; bq4b0 = al / a0; bq4b1 = 0; bq4b2 = (-al) / a0; bq4a1 = (-2 * cw) / a0; bq4a2 = (1 - al) / a0;\n  w0 = twopi * clamp(220, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (480.104)); a0 = 1 + al; bq5b0 = al / a0; bq5b1 = 0; bq5b2 = (-al) / a0; bq5a1 = (-2 * cw) / a0; bq5a2 = (1 - al) / a0;\n  w0 = twopi * clamp(220, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (480.104)); a0 = 1 + al; bq6b0 = al / a0; bq6b1 = 0; bq6b2 = (-al) / a0; bq6a1 = (-2 * cw) / a0; bq6a2 = (1 - al) / a0;\n  w0 = twopi * clamp(275, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (550.12)); a0 = 1 + al; bq7b0 = al / a0; bq7b1 = 0; bq7b2 = (-al) / a0; bq7a1 = (-2 * cw) / a0; bq7a2 = (1 - al) / a0;\n  w0 = twopi * clamp(275, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (550.12)); a0 = 1 + al; bq8b0 = al / a0; bq8b1 = 0; bq8b2 = (-al) / a0; bq8a1 = (-2 * cw) / a0; bq8a2 = (1 - al) / a0;\n  w0 = twopi * clamp(330, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (810.176)); a0 = 1 + al; bq9b0 = al / a0; bq9b1 = 0; bq9b2 = (-al) / a0; bq9a1 = (-2 * cw) / a0; bq9a2 = (1 - al) / a0;\n  w0 = twopi * clamp(330, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (810.176)); a0 = 1 + al; bq10b0 = al / a0; bq10b1 = 0; bq10b2 = (-al) / a0; bq10a1 = (-2 * cw) / a0; bq10a2 = (1 - al) / a0;\n  w0 = twopi * clamp(440, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (1000.218)); a0 = 1 + al; bq11b0 = al / a0; bq11b1 = 0; bq11b2 = (-al) / a0; bq11a1 = (-2 * cw) / a0; bq11a2 = (1 - al) / a0;\n  w0 = twopi * clamp(440, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (1000.218)); a0 = 1 + al; bq12b0 = al / a0; bq12b1 = 0; bq12b2 = (-al) / a0; bq12a1 = (-2 * cw) / a0; bq12a2 = (1 - al) / a0;\n  w0 = twopi * clamp(495, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (1035.225)); a0 = 1 + al; bq13b0 = al / a0; bq13b1 = 0; bq13b2 = (-al) / a0; bq13a1 = (-2 * cw) / a0; bq13a2 = (1 - al) / a0;\n  w0 = twopi * clamp(495, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (1035.225)); a0 = 1 + al; bq14b0 = al / a0; bq14b1 = 0; bq14b2 = (-al) / a0; bq14a1 = (-2 * cw) / a0; bq14a2 = (1 - al) / a0;\n  w0 = twopi * clamp(550, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (1150.25)); a0 = 1 + al; bq15b0 = al / a0; bq15b1 = 0; bq15b2 = (-al) / a0; bq15a1 = (-2 * cw) / a0; bq15a2 = (1 - al) / a0;\n  w0 = twopi * clamp(550, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (1150.25)); a0 = 1 + al; bq16b0 = al / a0; bq16b1 = 0; bq16b2 = (-al) / a0; bq16a1 = (-2 * cw) / a0; bq16a2 = (1 - al) / a0;\n  w0 = twopi * clamp(660, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (1260.274)); a0 = 1 + al; bq17b0 = al / a0; bq17b1 = 0; bq17b2 = (-al) / a0; bq17a1 = (-2 * cw) / a0; bq17a2 = (1 - al) / a0;\n  w0 = twopi * clamp(660, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (1260.274)); a0 = 1 + al; bq18b0 = al / a0; bq18b1 = 0; bq18b2 = (-al) / a0; bq18a1 = (-2 * cw) / a0; bq18a2 = (1 - al) / a0;\n  w0 = twopi * clamp(770, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (1365.297)); a0 = 1 + al; bq19b0 = al / a0; bq19b1 = 0; bq19b2 = (-al) / a0; bq19a1 = (-2 * cw) / a0; bq19a2 = (1 - al) / a0;\n  w0 = twopi * clamp(770, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (1365.297)); a0 = 1 + al; bq20b0 = al / a0; bq20b1 = 0; bq20b2 = (-al) / a0; bq20a1 = (-2 * cw) / a0; bq20a2 = (1 - al) / a0;\n  w0 = twopi * clamp(880, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (1440.313)); a0 = 1 + al; bq21b0 = al / a0; bq21b1 = 0; bq21b2 = (-al) / a0; bq21a1 = (-2 * cw) / a0; bq21a2 = (1 - al) / a0;\n  w0 = twopi * clamp(880, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (1440.313)); a0 = 1 + al; bq22b0 = al / a0; bq22b1 = 0; bq22b2 = (-al) / a0; bq22a1 = (-2 * cw) / a0; bq22a2 = (1 - al) / a0;\n  w0 = twopi * clamp(587.33, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (1174.916)); a0 = 1 + al; bq23b0 = al / a0; bq23b1 = 0; bq23b2 = (-al) / a0; bq23a1 = (-2 * cw) / a0; bq23a2 = (1 - al) / a0;\n  w0 = twopi * clamp(587.33, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (1174.916)); a0 = 1 + al; bq24b0 = al / a0; bq24b1 = 0; bq24b2 = (-al) / a0; bq24a1 = (-2 * cw) / a0; bq24a2 = (1 - al) / a0;\n  w0 = twopi * clamp(349.23, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (793.877)); a0 = 1 + al; bq25b0 = al / a0; bq25b1 = 0; bq25b2 = (-al) / a0; bq25a1 = (-2 * cw) / a0; bq25a2 = (1 - al) / a0;\n  w0 = twopi * clamp(349.23, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (793.877)); a0 = 1 + al; bq26b0 = al / a0; bq26b1 = 0; bq26b2 = (-al) / a0; bq26a1 = (-2 * cw) / a0; bq26a2 = (1 - al) / a0;\n  w0 = twopi * clamp(523.25, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (1094.306)); a0 = 1 + al; bq27b0 = al / a0; bq27b1 = 0; bq27b2 = (-al) / a0; bq27a1 = (-2 * cw) / a0; bq27a2 = (1 - al) / a0;\n  w0 = twopi * clamp(523.25, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (1094.306)); a0 = 1 + al; bq28b0 = al / a0; bq28b1 = 0; bq28b2 = (-al) / a0; bq28a1 = (-2 * cw) / a0; bq28a2 = (1 - al) / a0;\n  w0 = twopi * clamp(2400, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (1) / 20)); a0 = 1 + al; bq29b0 = ((1 - cw) / 2) / a0; bq29b1 = (1 - cw) / a0; bq29b2 = ((1 - cw) / 2) / a0; bq29a1 = (-2 * cw) / a0; bq29a2 = (1 - al) / a0;\n  w0 = twopi * clamp(2400, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (1) / 20)); a0 = 1 + al; bq30b0 = ((1 - cw) / 2) / a0; bq30b1 = (1 - cw) / a0; bq30b2 = ((1 - cw) / 2) / a0; bq30a1 = (-2 * cw) / a0; bq30a2 = (1 - al) / a0;\n  w0 = twopi * clamp(150, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (1) / 20)); a0 = 1 + al; bq32b0 = ((1 + cw) / 2) / a0; bq32b1 = (-(1 + cw)) / a0; bq32b2 = ((1 + cw) / 2) / a0; bq32a1 = (-2 * cw) / a0; bq32a2 = (1 - al) / a0;\n  w0 = twopi * clamp(150, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (1) / 20)); a0 = 1 + al; bq34b0 = ((1 + cw) / 2) / a0; bq34b1 = (-(1 + cw)) / a0; bq34b2 = ((1 + cw) / 2) / a0; bq34a1 = (-2 * cw) / a0; bq34a2 = (1 - al) / a0;\n  w0 = twopi * clamp(3200, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (1) / 20)); a0 = 1 + al; bq35b0 = ((1 - cw) / 2) / a0; bq35b1 = (1 - cw) / a0; bq35b2 = ((1 - cw) / 2) / a0; bq35a1 = (-2 * cw) / a0; bq35a2 = (1 - al) / a0;\n  w0 = twopi * clamp(3200, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (1) / 20)); a0 = 1 + al; bq36b0 = ((1 - cw) / 2) / a0; bq36b1 = (1 - cw) / a0; bq36b2 = ((1 - cw) / 2) / a0; bq36a1 = (-2 * cw) / a0; bq36a2 = (1 - al) / a0;\n  w0 = twopi * clamp(3200, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (1) / 20)); a0 = 1 + al; bq37b0 = ((1 - cw) / 2) / a0; bq37b1 = (1 - cw) / a0; bq37b2 = ((1 - cw) / 2) / a0; bq37a1 = (-2 * cw) / a0; bq37a2 = (1 - al) / a0;\n  w0 = twopi * clamp(3200, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (1) / 20)); a0 = 1 + al; bq38b0 = ((1 - cw) / 2) / a0; bq38b1 = (1 - cw) / a0; bq38b2 = ((1 - cw) / 2) / a0; bq38a1 = (-2 * cw) / a0; bq38a2 = (1 - al) / a0;\n  fn0 = floor(0.0297 * samplerate);\n  fn1 = floor(0.0371 * samplerate);\n  fn2 = floor(0.0411 * samplerate);\n  fn3 = floor(0.0437 * samplerate);\n  fn4 = floor(0.0533 * samplerate);\n  fn5 = floor(0.0599 * samplerate);\n  kd = 1 - exp(-twopi * 2200 / samplerate);\n  w0 = twopi * clamp(57.2, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (46.81)); a0 = 1 + al; bq39b0 = al / a0; bq39b1 = 0; bq39b2 = (-al) / a0; bq39a1 = (-2 * cw) / a0; bq39a2 = (1 - al) / a0;\n  w0 = twopi * clamp(114.3, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (93.539)); a0 = 1 + al; bq40b0 = al / a0; bq40b1 = 0; bq40b2 = (-al) / a0; bq40a1 = (-2 * cw) / a0; bq40a2 = (1 - al) / a0;\n  inited = 1;\n}\ndynq = 0;\nif (ctr == 0) { dynq = 1; }\nctr = ctr + 1;\nif (ctr >= 64) { ctr = 0; }\nseal = seal_t + (h_seal - seal_t) * seal_k; h_seal = seal;\nroomlp = roomlp_t + (h_roomlp - roomlp_t) * roomlp_k; h_roomlp = roomlp;\nroomsh = roomsh_t + (h_roomsh - roomsh_t) * roomsh_k; h_roomsh = roomsh;\nverbg = verbg_t + (h_verbg - verbg_t) * verbg_k; h_verbg = verbg;\nshaftlp = shaftlp_t + (h_shaftlp - shaftlp_t) * shaftlp_k; h_shaftlp = shaftlp;\nface0 = face0_t + (h_face0 - face0_t) * face0_k; h_face0 = face0;\nface1 = face1_t + (h_face1 - face1_t) * face1_k; h_face1 = face1;\nface2 = face2_t + (h_face2 - face2_t) * face2_k; h_face2 = face2;\nface3 = face3_t + (h_face3 - face3_t) * face3_k; h_face3 = face3;\nif (dynq == 1) {\n  tmid = 1.8 - 0.1 * seal; thi = 1.3 - 0.5 * seal; hfo = 0.33 + (0.2 - 0.33) * seal;\n  w0 = twopi * clamp(shaftlp, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (1) / 20)); a0 = 1 + al; bq31b0 = ((1 - cw) / 2) / a0; bq31b1 = (1 - cw) / a0; bq31b2 = ((1 - cw) / 2) / a0; bq31a1 = (-2 * cw) / a0; bq31a2 = (1 - al) / a0;\n  w0 = twopi * clamp(shaftlp, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (1) / 20)); a0 = 1 + al; bq33b0 = ((1 - cw) / 2) / a0; bq33b1 = (1 - cw) / a0; bq33b2 = ((1 - cw) / 2) / a0; bq33a1 = (-2 * cw) / a0; bq33a2 = (1 - al) / a0;\n  fg0 = pow(10, -3 * 0.0297 / tmid); fh0 = pow(10, -3 * 0.0297 * (1 / thi - 1 / tmid));\n  fg1 = pow(10, -3 * 0.0371 / tmid); fh1 = pow(10, -3 * 0.0371 * (1 / thi - 1 / tmid));\n  fg2 = pow(10, -3 * 0.0411 / tmid); fh2 = pow(10, -3 * 0.0411 * (1 / thi - 1 / tmid));\n  fg3 = pow(10, -3 * 0.0437 / tmid); fh3 = pow(10, -3 * 0.0437 * (1 / thi - 1 / tmid));\n  fg4 = pow(10, -3 * 0.0533 / tmid); fh4 = pow(10, -3 * 0.0533 * (1 / thi - 1 / tmid));\n  fg5 = pow(10, -3 * 0.0599 / tmid); fh5 = pow(10, -3 * 0.0599 * (1 / thi - 1 / tmid));\n  w0 = twopi * clamp(220, 1, samplerate * 0.499) / samplerate; cw = cos(w0); sa = pow(10, (roomsh + 4.4 * seal) / 40); al = sin(w0) * 0.70710678; sq = 2 * sqrt(sa) * al; a0 = (sa + 1) + (sa - 1) * cw + sq; bq41b0 = sa * ((sa + 1) - (sa - 1) * cw + sq) / a0; bq41b1 = 2 * sa * ((sa - 1) - (sa + 1) * cw) / a0; bq41b2 = sa * ((sa + 1) - (sa - 1) * cw - sq) / a0; bq41a1 = (-2 * ((sa - 1) + (sa + 1) * cw)) / a0; bq41a2 = ((sa + 1) + (sa - 1) * cw - sq) / a0;\n  w0 = twopi * clamp(roomlp, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.5) / 20)); a0 = 1 + al; bq42b0 = ((1 - cw) / 2) / a0; bq42b1 = (1 - cw) / a0; bq42b2 = ((1 - cw) / 2) / a0; bq42a1 = (-2 * cw) / a0; bq42a2 = (1 - al) / a0;\n  w0 = twopi * clamp(220, 1, samplerate * 0.499) / samplerate; cw = cos(w0); sa = pow(10, (roomsh + 4.4 * seal) / 40); al = sin(w0) * 0.70710678; sq = 2 * sqrt(sa) * al; a0 = (sa + 1) + (sa - 1) * cw + sq; bq43b0 = sa * ((sa + 1) - (sa - 1) * cw + sq) / a0; bq43b1 = 2 * sa * ((sa - 1) - (sa + 1) * cw) / a0; bq43b2 = sa * ((sa + 1) - (sa - 1) * cw - sq) / a0; bq43a1 = (-2 * ((sa - 1) + (sa + 1) * cw)) / a0; bq43a2 = ((sa + 1) + (sa - 1) * cw - sq) / a0;\n  w0 = twopi * clamp(roomlp, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.5) / 20)); a0 = 1 + al; bq44b0 = ((1 - cw) / 2) / a0; bq44b1 = (1 - cw) / a0; bq44b2 = ((1 - cw) / 2) / a0; bq44a1 = (-2 * cw) / a0; bq44a2 = (1 - al) / a0;\n}\nvm = in3 + in6;\nbiL = vm + 4 * in7; biR = vm + 4 * in8; stL = 0; stR = 0;\nbq1i = biL; bq1y = bq1b0 * bq1i + bq1b1 * bq1x1 + bq1b2 * bq1x2 - bq1a1 * bq1y1 - bq1a2 * bq1y2; bq1x2 = bq1x1; bq1x1 = bq1i; bq1y2 = bq1y1; bq1y1 = bq1y;\nbq2i = biR; bq2y = bq2b0 * bq2i + bq2b1 * bq2x1 + bq2b2 * bq2x2 - bq2a1 * bq2y1 - bq2a2 * bq2y2; bq2x2 = bq2x1; bq2x1 = bq2i; bq2y2 = bq2y1; bq2y1 = bq2y;\nstL = stL + bq1y * 1.00000; stR = stR + bq2y * 1.00000;\nbq3i = biL; bq3y = bq3b0 * bq3i + bq3b1 * bq3x1 + bq3b2 * bq3x2 - bq3a1 * bq3y1 - bq3a2 * bq3y2; bq3x2 = bq3x1; bq3x1 = bq3i; bq3y2 = bq3y1; bq3y1 = bq3y;\nbq4i = biR; bq4y = bq4b0 * bq4i + bq4b1 * bq4x1 + bq4b2 * bq4x2 - bq4a1 * bq4y1 - bq4a2 * bq4y2; bq4x2 = bq4x1; bq4x1 = bq4i; bq4y2 = bq4y1; bq4y1 = bq4y;\nstL = stL + bq3y * 0.85028; stR = stR + bq4y * 0.85028;\nbq5i = biL; bq5y = bq5b0 * bq5i + bq5b1 * bq5x1 + bq5b2 * bq5x2 - bq5a1 * bq5y1 - bq5a2 * bq5y2; bq5x2 = bq5x1; bq5x1 = bq5i; bq5y2 = bq5y1; bq5y1 = bq5y;\nbq6i = biR; bq6y = bq6b0 * bq6i + bq6b1 * bq6x1 + bq6b2 * bq6x2 - bq6a1 * bq6y1 - bq6a2 * bq6y2; bq6x2 = bq6x1; bq6x1 = bq6i; bq6y2 = bq6y1; bq6y1 = bq6y;\nstL = stL + bq5y * 0.75786; stR = stR + bq6y * 0.75786;\nbq7i = biL; bq7y = bq7b0 * bq7i + bq7b1 * bq7x1 + bq7b2 * bq7x2 - bq7a1 * bq7y1 - bq7a2 * bq7y2; bq7x2 = bq7x1; bq7x1 = bq7i; bq7y2 = bq7y1; bq7y1 = bq7y;\nbq8i = biR; bq8y = bq8b0 * bq8i + bq8b1 * bq8x1 + bq8b2 * bq8x2 - bq8a1 * bq8y1 - bq8a2 * bq8y2; bq8x2 = bq8x1; bq8x1 = bq8i; bq8y2 = bq8y1; bq8y1 = bq8y;\nstL = stL + bq7y * 0.69314; stR = stR + bq8y * 0.69314;\nbq9i = biL; bq9y = bq9b0 * bq9i + bq9b1 * bq9x1 + bq9b2 * bq9x2 - bq9a1 * bq9y1 - bq9a2 * bq9y2; bq9x2 = bq9x1; bq9x1 = bq9i; bq9y2 = bq9y1; bq9y1 = bq9y;\nbq10i = biR; bq10y = bq10b0 * bq10i + bq10b1 * bq10x1 + bq10b2 * bq10x2 - bq10a1 * bq10y1 - bq10a2 * bq10y2; bq10x2 = bq10x1; bq10x1 = bq10i; bq10y2 = bq10y1; bq10y1 = bq10y;\nstL = stL + bq9y * 0.64439; stR = stR + bq10y * 0.64439;\nbq11i = biL; bq11y = bq11b0 * bq11i + bq11b1 * bq11x1 + bq11b2 * bq11x2 - bq11a1 * bq11y1 - bq11a2 * bq11y2; bq11x2 = bq11x1; bq11x1 = bq11i; bq11y2 = bq11y1; bq11y1 = bq11y;\nbq12i = biR; bq12y = bq12b0 * bq12i + bq12b1 * bq12x1 + bq12b2 * bq12x2 - bq12a1 * bq12y1 - bq12a2 * bq12y2; bq12x2 = bq12x1; bq12x1 = bq12i; bq12y2 = bq12y1; bq12y1 = bq12y;\nstL = stL + bq11y * 0.57435; stR = stR + bq12y * 0.57435;\nbq13i = biL; bq13y = bq13b0 * bq13i + bq13b1 * bq13x1 + bq13b2 * bq13x2 - bq13a1 * bq13y1 - bq13a2 * bq13y2; bq13x2 = bq13x1; bq13x1 = bq13i; bq13y2 = bq13y1; bq13y1 = bq13y;\nbq14i = biR; bq14y = bq14b0 * bq14i + bq14b1 * bq14x1 + bq14b2 * bq14x2 - bq14a1 * bq14y1 - bq14a2 * bq14y2; bq14x2 = bq14x1; bq14x1 = bq14i; bq14y2 = bq14y1; bq14y1 = bq14y;\nstL = stL + bq13y * 0.54792; stR = stR + bq14y * 0.54792;\nbq15i = biL; bq15y = bq15b0 * bq15i + bq15b1 * bq15x1 + bq15b2 * bq15x2 - bq15a1 * bq15y1 - bq15a2 * bq15y2; bq15x2 = bq15x1; bq15x1 = bq15i; bq15y2 = bq15y1; bq15y1 = bq15y;\nbq16i = biR; bq16y = bq16b0 * bq16i + bq16b1 * bq16x1 + bq16b2 * bq16x2 - bq16a1 * bq16y1 - bq16a2 * bq16y2; bq16x2 = bq16x1; bq16x1 = bq16i; bq16y2 = bq16y1; bq16y1 = bq16y;\nstL = stL + bq15y * 0.52531; stR = stR + bq16y * 0.52531;\nbq17i = biL; bq17y = bq17b0 * bq17i + bq17b1 * bq17x1 + bq17b2 * bq17x2 - bq17a1 * bq17y1 - bq17a2 * bq17y2; bq17x2 = bq17x1; bq17x1 = bq17i; bq17y2 = bq17y1; bq17y1 = bq17y;\nbq18i = biR; bq18y = bq18b0 * bq18i + bq18b1 * bq18x1 + bq18b2 * bq18x2 - bq18a1 * bq18y1 - bq18a2 * bq18y2; bq18x2 = bq18x1; bq18x1 = bq18i; bq18y2 = bq18y1; bq18y1 = bq18y;\nstL = stL + bq17y * 0.48836; stR = stR + bq18y * 0.48836;\nbq19i = biL; bq19y = bq19b0 * bq19i + bq19b1 * bq19x1 + bq19b2 * bq19x2 - bq19a1 * bq19y1 - bq19a2 * bq19y2; bq19x2 = bq19x1; bq19x1 = bq19i; bq19y2 = bq19y1; bq19y1 = bq19y;\nbq20i = biR; bq20y = bq20b0 * bq20i + bq20b1 * bq20x1 + bq20b2 * bq20x2 - bq20a1 * bq20y1 - bq20a2 * bq20y2; bq20x2 = bq20x1; bq20x1 = bq20i; bq20y2 = bq20y1; bq20y1 = bq20y;\nstL = stL + bq19y * 0.45916; stR = stR + bq20y * 0.45916;\nbq21i = biL; bq21y = bq21b0 * bq21i + bq21b1 * bq21x1 + bq21b2 * bq21x2 - bq21a1 * bq21y1 - bq21a2 * bq21y2; bq21x2 = bq21x1; bq21x1 = bq21i; bq21y2 = bq21y1; bq21y1 = bq21y;\nbq22i = biR; bq22y = bq22b0 * bq22i + bq22b1 * bq22x1 + bq22b2 * bq22x2 - bq22a1 * bq22y1 - bq22a2 * bq22y2; bq22x2 = bq22x1; bq22x1 = bq22i; bq22y2 = bq22y1; bq22y1 = bq22y;\nstL = stL + bq21y * 0.43528; stR = stR + bq22y * 0.43528;\nbq23i = biL; bq23y = bq23b0 * bq23i + bq23b1 * bq23x1 + bq23b2 * bq23x2 - bq23a1 * bq23y1 - bq23a2 * bq23y2; bq23x2 = bq23x1; bq23x1 = bq23i; bq23y2 = bq23y1; bq23y1 = bq23y;\nbq24i = biR; bq24y = bq24b0 * bq24i + bq24b1 * bq24x1 + bq24b2 * bq24x2 - bq24a1 * bq24y1 - bq24a2 * bq24y2; bq24x2 = bq24x1; bq24x1 = bq24i; bq24y2 = bq24y1; bq24y1 = bq24y;\nstL = stL + bq23y * 0.30701; stR = stR + bq24y * 0.30701;\nbq25i = biL; bq25y = bq25b0 * bq25i + bq25b1 * bq25x1 + bq25b2 * bq25x2 - bq25a1 * bq25y1 - bq25a2 * bq25y2; bq25x2 = bq25x1; bq25x1 = bq25i; bq25y2 = bq25y1; bq25y1 = bq25y;\nbq26i = biR; bq26y = bq26b0 * bq26i + bq26b1 * bq26x1 + bq26b2 * bq26x2 - bq26a1 * bq26y1 - bq26a2 * bq26y2; bq26x2 = bq26x1; bq26x1 = bq26i; bq26y2 = bq26y1; bq26y1 = bq26y;\nstL = stL + bq25y * 0.37798; stR = stR + bq26y * 0.37798;\nbq27i = biL; bq27y = bq27b0 * bq27i + bq27b1 * bq27x1 + bq27b2 * bq27x2 - bq27a1 * bq27y1 - bq27a2 * bq27y2; bq27x2 = bq27x1; bq27x1 = bq27i; bq27y2 = bq27y1; bq27y1 = bq27y;\nbq28i = biR; bq28y = bq28b0 * bq28i + bq28b1 * bq28x1 + bq28b2 * bq28x2 - bq28a1 * bq28y1 - bq28a2 * bq28y2; bq28x2 = bq28x1; bq28x1 = bq28i; bq28y2 = bq28y1; bq28y1 = bq28y;\nstL = stL + bq27y * 0.32153; stR = stR + bq28y * 0.32153;\nbq29i = stL * 0.55; bq29y = bq29b0 * bq29i + bq29b1 * bq29x1 + bq29b2 * bq29x2 - bq29a1 * bq29y1 - bq29a2 * bq29y2; bq29x2 = bq29x1; bq29x1 = bq29i; bq29y2 = bq29y1; bq29y1 = bq29y;\nbq30i = stR * 0.55; bq30y = bq30b0 * bq30i + bq30b1 * bq30x1 + bq30b2 * bq30x2 - bq30a1 * bq30y1 - bq30a2 * bq30y2; bq30x2 = bq30x1; bq30x1 = bq30i; bq30y2 = bq30y1; bq30y1 = bq30y;\nshn = 14 / 343 * samplerate; shdL.write(in7 + shfL); shdR.write(in8 + shfR); shrL = shdL.read(shn); shrR = shdR.read(shn);\nbq31i = shrL; bq31y = bq31b0 * bq31i + bq31b1 * bq31x1 + bq31b2 * bq31x2 - bq31a1 * bq31y1 - bq31a2 * bq31y2; bq31x2 = bq31x1; bq31x1 = bq31i; bq31y2 = bq31y1; bq31y1 = bq31y;\nbq32i = bq31y; bq32y = bq32b0 * bq32i + bq32b1 * bq32x1 + bq32b2 * bq32x2 - bq32a1 * bq32y1 - bq32a2 * bq32y2; bq32x2 = bq32x1; bq32x1 = bq32i; bq32y2 = bq32y1; bq32y1 = bq32y;\nbq33i = shrR; bq33y = bq33b0 * bq33i + bq33b1 * bq33x1 + bq33b2 * bq33x2 - bq33a1 * bq33y1 - bq33a2 * bq33y2; bq33x2 = bq33x1; bq33x1 = bq33i; bq33y2 = bq33y1; bq33y1 = bq33y;\nbq34i = bq33y; bq34y = bq34b0 * bq34i + bq34b1 * bq34x1 + bq34b2 * bq34x2 - bq34a1 * bq34y1 - bq34a2 * bq34y2; bq34x2 = bq34x1; bq34x1 = bq34i; bq34y2 = bq34y1; bq34y1 = bq34y;\nshfL = bq32y * 0.5; shfR = bq34y * 0.5;\nmL = in1 + in4 + in7 + in9 + in10 + bq29y + bq32y * 0.5; mR = in2 + in5 + in8 + in9 + in11 + bq30y + bq34y * 0.5;\nfcd.write((mL + mR) * 0.5); frL = 0; frR = 0;\nbq35i = fcd.read(0.029738 * samplerate); bq35y = bq35b0 * bq35i + bq35b1 * bq35x1 + bq35b2 * bq35x2 - bq35a1 * bq35y1 - bq35a2 * bq35y2; bq35x2 = bq35x1; bq35x1 = bq35i; bq35y2 = bq35y1; bq35y1 = bq35y;\nfrL = frL + bq35y * face0 * 0.97237; frR = frR + bq35y * face0 * 0.23345;\nbq36i = fcd.read(0.034898 * samplerate); bq36y = bq36b0 * bq36i + bq36b1 * bq36x1 + bq36b2 * bq36x2 - bq36a1 * bq36y1 - bq36a2 * bq36y2; bq36x2 = bq36x1; bq36x1 = bq36i; bq36y2 = bq36y1; bq36y1 = bq36y;\nfrL = frL + bq36y * face1 * 0.87250; frR = frR + bq36y * face1 * 0.48862;\nbq37i = fcd.read(0.022741 * samplerate); bq37y = bq37b0 * bq37i + bq37b1 * bq37x1 + bq37b2 * bq37x2 - bq37a1 * bq37y1 - bq37a2 * bq37y2; bq37x2 = bq37x1; bq37x1 = bq37i; bq37y2 = bq37y1; bq37y1 = bq37y;\nfrL = frL + bq37y * face2 * 0.23345; frR = frR + bq37y * face2 * 0.97237;\nbq38i = fcd.read(0.017581 * samplerate); bq38y = bq38b0 * bq38i + bq38b1 * bq38x1 + bq38b2 * bq38x2 - bq38a1 * bq38y1 - bq38a2 * bq38y2; bq38x2 = bq38x1; bq38x1 = bq38i; bq38y2 = bq38y1; bq38y1 = bq38y;\nfrL = frL + bq38y * face3 * 0.38268; frR = frR + bq38y * face3 * 0.92388;\nprL.write(mL); prR.write(mR); pin = 0.021 * samplerate; xL = prL.read(pin); xR = prR.read(pin);\nfr0 = fd0.read(fn0); fl0 = fl0 + (fr0 - fl0) * kd; fq0 = (fl0 + fh0 * (fr0 - fl0)) * fg0; fr1 = fd1.read(fn1); fl1 = fl1 + (fr1 - fl1) * kd; fq1 = (fl1 + fh1 * (fr1 - fl1)) * fg1; fr2 = fd2.read(fn2); fl2 = fl2 + (fr2 - fl2) * kd; fq2 = (fl2 + fh2 * (fr2 - fl2)) * fg2; fr3 = fd3.read(fn3); fl3 = fl3 + (fr3 - fl3) * kd; fq3 = (fl3 + fh3 * (fr3 - fl3)) * fg3; fr4 = fd4.read(fn4); fl4 = fl4 + (fr4 - fl4) * kd; fq4 = (fl4 + fh4 * (fr4 - fl4)) * fg4; fr5 = fd5.read(fn5); fl5 = fl5 + (fr5 - fl5) * kd; fq5 = (fl5 + fh5 * (fr5 - fl5)) * fg5;\nfsum = (fq0 + fq1 + fq2 + fq3 + fq4 + fq5) * 0.33333333;\nfd0.write(xL + fq0 - fsum); fd1.write(xR + fq1 - fsum); fd2.write(xL + fq2 - fsum); fd3.write(xR + fq3 - fsum); fd4.write(xL + fq4 - fsum); fd5.write(xR + fq5 - fsum);\nlt1 = fq0 - fq2 + fq4; lt2 = fq1 - fq3 + fq5;\nol1 = ol1 + (lt1 - ol1) * kd; ol2 = ol2 + (lt2 - ol2) * kd; lt1 = ol1 + hfo * (lt1 - ol1); lt2 = ol2 + hfo * (lt2 - ol2);\nbq39i = (xL + xR) * 0.5; bq39y = bq39b0 * bq39i + bq39b1 * bq39x1 + bq39b2 * bq39x2 - bq39a1 * bq39y1 - bq39a2 * bq39y2; bq39x2 = bq39x1; bq39x1 = bq39i; bq39y2 = bq39y1; bq39y1 = bq39y;\nbq40i = (xL + xR) * 0.5; bq40y = bq40b0 * bq40i + bq40b1 * bq40x1 + bq40b2 * bq40x2 - bq40a1 * bq40y1 - bq40a2 * bq40y2; bq40x2 = bq40x1; bq40x1 = bq40i; bq40y2 = bq40y1; bq40y1 = bq40y;\nmd = (bq39y + 0.7 * bq40y) * 0.05 * (0.7 + 0.45 * seal);\nbq41i = (lt1 + md) * 0.44; bq41y = bq41b0 * bq41i + bq41b1 * bq41x1 + bq41b2 * bq41x2 - bq41a1 * bq41y1 - bq41a2 * bq41y2; bq41x2 = bq41x1; bq41x1 = bq41i; bq41y2 = bq41y1; bq41y1 = bq41y;\nbq42i = bq41y; bq42y = bq42b0 * bq42i + bq42b1 * bq42x1 + bq42b2 * bq42x2 - bq42a1 * bq42y1 - bq42a2 * bq42y2; bq42x2 = bq42x1; bq42x1 = bq42i; bq42y2 = bq42y1; bq42y1 = bq42y;\nbq43i = (lt2 + md) * 0.44; bq43y = bq43b0 * bq43i + bq43b1 * bq43x1 + bq43b2 * bq43x2 - bq43a1 * bq43y1 - bq43a2 * bq43y2; bq43x2 = bq43x1; bq43x1 = bq43i; bq43y2 = bq43y1; bq43y1 = bq43y;\nbq44i = bq43y; bq44y = bq44b0 * bq44i + bq44b1 * bq44x1 + bq44b2 * bq44x2 - bq44a1 * bq44y1 - bq44a2 * bq44y2; bq44x2 = bq44x1; bq44x1 = bq44i; bq44y2 = bq44y1; bq44y1 = bq44y;\nout1 = mL + frL + bq42y * verbg; out2 = mR + frR + bq44y * verbg;\n",
         "fontface": 0,
         "fontsize": 11
        }
       },
       {
        "box": {
         "id": "obj-in1",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          40,
          30,
          50,
          22
         ],
         "text": "in 1"
        }
       },
       {
        "box": {
         "id": "obj-in2",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          110,
          30,
          50,
          22
         ],
         "text": "in 2"
        }
       },
       {
        "box": {
         "id": "obj-in3",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          180,
          30,
          50,
          22
         ],
         "text": "in 3"
        }
       },
       {
        "box": {
         "id": "obj-in4",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          250,
          30,
          50,
          22
         ],
         "text": "in 4"
        }
       },
       {
        "box": {
         "id": "obj-in5",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          320,
          30,
          50,
          22
         ],
         "text": "in 5"
        }
       },
       {
        "box": {
         "id": "obj-in6",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          390,
          30,
          50,
          22
         ],
         "text": "in 6"
        }
       },
       {
        "box": {
         "id": "obj-in7",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          460,
          30,
          50,
          22
         ],
         "text": "in 7"
        }
       },
       {
        "box": {
         "id": "obj-in8",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          530,
          30,
          50,
          22
         ],
         "text": "in 8"
        }
       },
       {
        "box": {
         "id": "obj-in9",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          600,
          30,
          50,
          22
         ],
         "text": "in 9"
        }
       },
       {
        "box": {
         "id": "obj-in10",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          670,
          30,
          50,
          22
         ],
         "text": "in 10"
        }
       },
       {
        "box": {
         "id": "obj-in11",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          740,
          30,
          50,
          22
         ],
         "text": "in 11"
        }
       },
       {
        "box": {
         "id": "obj-out1",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          40,
          670,
          50,
          22
         ],
         "text": "out 1"
        }
       },
       {
        "box": {
         "id": "obj-out2",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          110,
          670,
          50,
          22
         ],
         "text": "out 2"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "obj-in1",
          0
         ],
         "destination": [
          "obj-1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-in2",
          0
         ],
         "destination": [
          "obj-1",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-in3",
          0
         ],
         "destination": [
          "obj-1",
          2
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-in4",
          0
         ],
         "destination": [
          "obj-1",
          3
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-in5",
          0
         ],
         "destination": [
          "obj-1",
          4
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-in6",
          0
         ],
         "destination": [
          "obj-1",
          5
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-in7",
          0
         ],
         "destination": [
          "obj-1",
          6
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-in8",
          0
         ],
         "destination": [
          "obj-1",
          7
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-in9",
          0
         ],
         "destination": [
          "obj-1",
          8
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-in10",
          0
         ],
         "destination": [
          "obj-1",
          9
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-in11",
          0
         ],
         "destination": [
          "obj-1",
          10
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-1",
          0
         ],
         "destination": [
          "obj-out1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-1",
          1
         ],
         "destination": [
          "obj-out2",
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
     "id": "obj-62",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      330,
      556,
      560,
      46
     ],
     "text": "temple.room — this building's room: sympathetic strings (坎 N), the skywell shaft, the faces' first reflections, a tail the weather seals or opens.",
     "fontsize": 9
    }
   },
   {
    "box": {
     "id": "obj-63",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "patching_rect": [
      330,
      630,
      560,
      22
     ],
     "outlettype": [
      "signal",
      "signal"
     ],
     "text": "gen~ @title temple.master",
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 1,
       "revision": 4,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "dsp.gen",
      "rect": [
       60,
       80,
       1000,
       760
      ],
      "boxes": [
       {
        "box": {
         "id": "obj-1",
         "maxclass": "codebox",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          40,
          80,
          900,
          560
         ],
         "code": "// temple.master.genexpr — the end of the chain: level, a 9 kHz ceiling, the page's compressor, a guard\n// Generated by tools/build_gen.py from the 風雨殿 page's signal graph (omt/ultra/). Edit the builder, not this file.\n// Params ending _t/_k are a target and its one-pole coefficient, sent by the planner (om.temple.planner.js).\n// in:  in1 roomL, in2 roomR\n// out: out1 outL, out2 outR\n\nParam gain_t(0.0);\nParam gain_k(0);\nHistory h_gain(0.0);\nHistory bq1x1(0);\nHistory bq1x2(0);\nHistory bq1y1(0);\nHistory bq1y2(0);\nHistory bq1b0(0);\nHistory bq1b1(0);\nHistory bq1b2(0);\nHistory bq1a1(0);\nHistory bq1a2(0);\nHistory bq2x1(0);\nHistory bq2x2(0);\nHistory bq2y1(0);\nHistory bq2y2(0);\nHistory bq2b0(0);\nHistory bq2b1(0);\nHistory bq2b2(0);\nHistory bq2a1(0);\nHistory bq2a2(0);\nHistory env(0);\nHistory cka(0);\nHistory ckr(0);\nHistory inited(0);\nHistory ctr(0);\n\nif (inited == 0) {\n  w0 = twopi * clamp(9000, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (1) / 20)); a0 = 1 + al; bq1b0 = ((1 - cw) / 2) / a0; bq1b1 = (1 - cw) / a0; bq1b2 = ((1 - cw) / 2) / a0; bq1a1 = (-2 * cw) / a0; bq1a2 = (1 - al) / a0;\n  w0 = twopi * clamp(9000, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (1) / 20)); a0 = 1 + al; bq2b0 = ((1 - cw) / 2) / a0; bq2b1 = (1 - cw) / a0; bq2b2 = ((1 - cw) / 2) / a0; bq2a1 = (-2 * cw) / a0; bq2a2 = (1 - al) / a0;\n  cka = 1 - exp(-1 / (0.005 * samplerate)); ckr = 1 - exp(-1 / (0.25 * samplerate));\n  inited = 1;\n}\ndynq = 0;\nif (ctr == 0) { dynq = 1; }\nctr = ctr + 1;\nif (ctr >= 64) { ctr = 0; }\ngain = gain_t + (h_gain - gain_t) * gain_k; h_gain = gain;\nbq1i = in1 * gain; bq1y = bq1b0 * bq1i + bq1b1 * bq1x1 + bq1b2 * bq1x2 - bq1a1 * bq1y1 - bq1a2 * bq1y2; bq1x2 = bq1x1; bq1x1 = bq1i; bq1y2 = bq1y1; bq1y1 = bq1y;\nbq2i = in2 * gain; bq2y = bq2b0 * bq2i + bq2b1 * bq2x1 + bq2b2 * bq2x2 - bq2a1 * bq2y1 - bq2a2 * bq2y2; bq2x2 = bq2x1; bq2x1 = bq2i; bq2y2 = bq2y1; bq2y1 = bq2y;\ncx = max(abs(bq1y), abs(bq2y)); env = env + (cx - env) * (cx > env ? cka : ckr); ce = max(env, 0.000001);\ncy = ce; if (ce >= 6.309573) { cy = pow(10, (5.07615 + 0.083333 * (20 * log10(ce) - 16)) / 20); } else { if (ce > 0.199526) { cy = 0.199526 + (1 - exp(-0.61231 * (ce - 0.199526))) / 0.61231; } }\ncg = cy / ce * 1.11643;\nout1 = clamp(bq1y * cg, -1, 1); out2 = clamp(bq2y * cg, -1, 1);\n",
         "fontface": 0,
         "fontsize": 11
        }
       },
       {
        "box": {
         "id": "obj-in1",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          40,
          30,
          50,
          22
         ],
         "text": "in 1"
        }
       },
       {
        "box": {
         "id": "obj-in2",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          110,
          30,
          50,
          22
         ],
         "text": "in 2"
        }
       },
       {
        "box": {
         "id": "obj-out1",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          40,
          670,
          50,
          22
         ],
         "text": "out 1"
        }
       },
       {
        "box": {
         "id": "obj-out2",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          110,
          670,
          50,
          22
         ],
         "text": "out 2"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "obj-in1",
          0
         ],
         "destination": [
          "obj-1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-in2",
          0
         ],
         "destination": [
          "obj-1",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-1",
          0
         ],
         "destination": [
          "obj-out1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-1",
          1
         ],
         "destination": [
          "obj-out2",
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
     "id": "obj-64",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      330,
      656,
      560,
      46
     ],
     "text": "temple.master — level, a 9 kHz ceiling, the page's compressor, a guard.",
     "fontsize": 9
    }
   },
   {
    "box": {
     "id": "obj-65",
     "maxclass": "dial",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      960,
      620,
      40,
      40
     ],
     "outlettype": [
      "float"
     ],
     "size": 60.0,
     "min": -60.0,
     "floatoutput": 1,
     "mult": 1.0,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "obj-66",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1006,
      630,
      80,
      18
     ],
     "text": "Volume dB",
     "fontsize": 10
    }
   },
   {
    "box": {
     "id": "obj-67",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      960,
      594,
      80,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "loadmess -6"
    }
   },
   {
    "box": {
     "id": "obj-68",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      960,
      666,
      50,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "dbtoa"
    }
   },
   {
    "box": {
     "id": "obj-69",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      960,
      692,
      70,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "pack f 40"
    }
   },
   {
    "box": {
     "id": "obj-70",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "patching_rect": [
      960,
      718,
      50,
      22
     ],
     "outlettype": [
      "signal",
      "bang"
     ],
     "text": "line~"
    }
   },
   {
    "box": {
     "id": "obj-71",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      330,
      710,
      40,
      22
     ],
     "outlettype": [
      "signal"
     ],
     "text": "*~"
    }
   },
   {
    "box": {
     "id": "obj-72",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      420,
      710,
      40,
      22
     ],
     "outlettype": [
      "signal"
     ],
     "text": "*~"
    }
   },
   {
    "box": {
     "id": "obj-73",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 0,
     "patching_rect": [
      330,
      770,
      140,
      22
     ],
     "text": "dac~ 1 2"
    }
   },
   {
    "box": {
     "id": "obj-74",
     "maxclass": "meter~",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      500,
      750,
      80,
      13
     ],
     "outlettype": [
      "float"
     ]
    }
   },
   {
    "box": {
     "id": "obj-75",
     "maxclass": "meter~",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      500,
      766,
      80,
      13
     ],
     "outlettype": [
      "float"
     ]
    }
   },
   {
    "box": {
     "id": "obj-76",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 3,
     "patching_rect": [
      600,
      710,
      160,
      22
     ],
     "outlettype": [
      "signal",
      "signal",
      "signal"
     ],
     "text": "gen~ @title temple.meter",
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 1,
       "revision": 4,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "dsp.gen",
      "rect": [
       60,
       80,
       1000,
       760
      ],
      "boxes": [
       {
        "box": {
         "id": "obj-1",
         "maxclass": "codebox",
         "numinlets": 2,
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          ""
         ],
         "patching_rect": [
          40,
          80,
          900,
          560
         ],
         "code": "// om.meter.genexpr — a level meter: K-weighted loudness (ITU BS.1770, momentary 400 ms and ungated since start) and peak\n// Generated by tools/build_gen.py from the web engine's signal graph. Edit the builder, not this file.\n// Inputs and outputs are listed below. Params ending _t/_k are a target and its one-pole coefficient, sent by the planner.\n// in:  in1 outL, in2 outR\n// out: out1 lufsMomentary, out2 lufsSinceStart, out3 peakDb\n\nParam reset(0);\nHistory mlast(0);\nHistory macc(0);\nHistory mint(0);\nHistory mcount(0);\nHistory mpk(0);\nDelay mdq(40000);\nHistory klhx1(0);\nHistory klhx2(0);\nHistory klhy1(0);\nHistory klhy2(0);\nHistory klpx1(0);\nHistory klpx2(0);\nHistory klpy1(0);\nHistory klpy2(0);\nHistory krhx1(0);\nHistory krhx2(0);\nHistory krhy1(0);\nHistory krhy2(0);\nHistory krpx1(0);\nHistory krpx2(0);\nHistory krpy1(0);\nHistory krpy2(0);\nHistory kb0(0);\nHistory kb1(0);\nHistory kb2(0);\nHistory ka1(0);\nHistory ka2(0);\nHistory ja1(0);\nHistory ja2(0);\nHistory inited(0);\n\nif (inited == 0) {\n  kK = tan(pi * 1681.974450955533 / samplerate); kVh = pow(10, 3.999843853973347 / 20); kVb = pow(kVh, 0.4996667741545416); kQ = 0.7071752369554196; ka0 = 1 + kK / kQ + kK * kK;\n  kb0 = (kVh + kVb * kK / kQ + kK * kK) / ka0; kb1 = 2 * (kK * kK - kVh) / ka0; kb2 = (kVh - kVb * kK / kQ + kK * kK) / ka0; ka1 = 2 * (kK * kK - 1) / ka0; ka2 = (1 - kK / kQ + kK * kK) / ka0;\n  jK = tan(pi * 38.13547087602444 / samplerate); jQ = 0.5003270373238773; ja0 = 1 + jK / jQ + jK * jK; ja1 = 2 * (jK * jK - 1) / ja0; ja2 = (1 - jK / jQ + jK * jK) / ja0;\n  inited = 1;\n}\n\nklh = kb0 * in1 + kb1 * klhx1 + kb2 * klhx2 - ka1 * klhy1 - ka2 * klhy2; klhx2 = klhx1; klhx1 = in1; klhy2 = klhy1; klhy1 = klh;\nklp = klh - 2 * klpx1 + klpx2 - ja1 * klpy1 - ja2 * klpy2; klpx2 = klpx1; klpx1 = klh; klpy2 = klpy1; klpy1 = klp;\nkrh = kb0 * in2 + kb1 * krhx1 + kb2 * krhx2 - ka1 * krhy1 - ka2 * krhy2; krhx2 = krhx1; krhx1 = in2; krhy2 = krhy1; krhy1 = krh;\nkrp = krh - 2 * krpx1 + krpx2 - ja1 * krpy1 - ja2 * krpy2; krpx2 = krpx1; krpx1 = krh; krpy2 = krpy1; krpy1 = krp;\nmsq = klp * klp + krp * krp; mdq.write(msq); mold = mdq.read(floor(0.4 * samplerate)); maccv = max(0, macc + msq - mold); macc = maccv;\nrs = (reset != mlast); mlast = reset; mintv = rs ? 0 : mint + msq; mcv = rs ? 0 : mcount + 1; mint = mintv; mcount = mcv;\nmpkv = rs ? 0 : max(mpk * 0.99999, max(abs(in1), abs(in2))); mpk = mpkv;\nout1 = -0.691 + 10 * log10(max(maccv / max(1, floor(0.4 * samplerate)), 0.0000000001)); out2 = -0.691 + 10 * log10(max(mintv / max(1, mcv), 0.0000000001)); out3 = 20 * log10(max(mpkv, 0.00001));\n",
         "fontface": 0,
         "fontsize": 11
        }
       },
       {
        "box": {
         "id": "obj-in1",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          40,
          30,
          50,
          22
         ],
         "text": "in 1"
        }
       },
       {
        "box": {
         "id": "obj-in2",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          110,
          30,
          50,
          22
         ],
         "text": "in 2"
        }
       },
       {
        "box": {
         "id": "obj-out1",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          40,
          670,
          50,
          22
         ],
         "text": "out 1"
        }
       },
       {
        "box": {
         "id": "obj-out2",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          110,
          670,
          50,
          22
         ],
         "text": "out 2"
        }
       },
       {
        "box": {
         "id": "obj-out3",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          180,
          670,
          50,
          22
         ],
         "text": "out 3"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "obj-in1",
          0
         ],
         "destination": [
          "obj-1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-in2",
          0
         ],
         "destination": [
          "obj-1",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-1",
          0
         ],
         "destination": [
          "obj-out1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-1",
          1
         ],
         "destination": [
          "obj-out2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-1",
          2
         ],
         "destination": [
          "obj-out3",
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
     "id": "obj-77",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      600,
      742,
      90,
      22
     ],
     "outlettype": [
      "float"
     ],
     "text": "snapshot~ 250"
    }
   },
   {
    "box": {
     "id": "obj-78",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      600,
      770,
      70,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "format": 6
    }
   },
   {
    "box": {
     "id": "obj-79",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      600,
      796,
      110,
      18
     ],
     "text": "LUFS momentary",
     "fontsize": 9
    }
   },
   {
    "box": {
     "id": "obj-80",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      720,
      742,
      90,
      22
     ],
     "outlettype": [
      "float"
     ],
     "text": "snapshot~ 250"
    }
   },
   {
    "box": {
     "id": "obj-81",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      720,
      770,
      70,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "format": 6
    }
   },
   {
    "box": {
     "id": "obj-82",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      720,
      796,
      110,
      18
     ],
     "text": "LUFS since start",
     "fontsize": 9
    }
   },
   {
    "box": {
     "id": "obj-83",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      840,
      742,
      90,
      22
     ],
     "outlettype": [
      "float"
     ],
     "text": "snapshot~ 250"
    }
   },
   {
    "box": {
     "id": "obj-84",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      840,
      770,
      70,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "format": 6
    }
   },
   {
    "box": {
     "id": "obj-85",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      840,
      796,
      110,
      18
     ],
     "text": "peak dBFS",
     "fontsize": 9
    }
   },
   {
    "box": {
     "id": "obj-86",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      600,
      822,
      72,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "reset $1"
    }
   },
   {
    "box": {
     "id": "obj-87",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      600,
      850,
      100,
      22
     ],
     "outlettype": [
      "int"
     ],
     "text": "random 1000000"
    }
   },
   {
    "box": {
     "id": "obj-88",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      710,
      850,
      20,
      20
     ],
     "outlettype": [
      "bang"
     ]
    }
   },
   {
    "box": {
     "id": "obj-89",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      734,
      850,
      100,
      18
     ],
     "text": "reset the meter",
     "fontsize": 9
    }
   },
   {
    "box": {
     "id": "obj-90",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      30,
      750,
      156,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "open temple_take.wav"
    }
   },
   {
    "box": {
     "id": "obj-91",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      30,
      780,
      20,
      20
     ],
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "obj-92",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      56,
      780,
      250,
      34
     ],
     "text": "Record a take (before the volume): open, then toggle on; off to finish.",
     "fontsize": 10
    }
   },
   {
    "box": {
     "id": "obj-93",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      30,
      820,
      90,
      22
     ],
     "outlettype": [
      "signal"
     ],
     "text": "sfrecord~ 2"
    }
   },
   {
    "box": {
     "id": "obj-94",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      30,
      890,
      1200,
      34
     ],
     "text": "Tier 3: the building is acoustic by default; this patch is its study and its voice where there is no building yet. Registers: [M] measured (clock) · [T] tradition (八卦 bearings, seasons, 時辰) · [D] design (every mapping to sound) · [H] hypothesis (sensor scaling). No health claims: a way of listening.",
     "fontsize": 10
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "source": [
      "obj-5",
      0
     ],
     "destination": [
      "obj-7",
      0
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
      "obj-8",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-7",
      1
     ],
     "destination": [
      "obj-9",
      0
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
      "obj-3",
      0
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
      "obj-3",
      0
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
      "obj-11",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-11",
      1
     ],
     "destination": [
      "obj-13",
      0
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
      "obj-3",
      0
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
      "obj-3",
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
      "obj-3",
      0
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
      "obj-3",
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
      "obj-3",
      0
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
      "obj-3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-27",
      0
     ],
     "destination": [
      "obj-25",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-25",
      0
     ],
     "destination": [
      "obj-28",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-28",
      0
     ],
     "destination": [
      "obj-3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-31",
      0
     ],
     "destination": [
      "obj-29",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-29",
      0
     ],
     "destination": [
      "obj-32",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-32",
      0
     ],
     "destination": [
      "obj-3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-35",
      0
     ],
     "destination": [
      "obj-33",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-33",
      0
     ],
     "destination": [
      "obj-36",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-36",
      0
     ],
     "destination": [
      "obj-3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-37",
      0
     ],
     "destination": [
      "obj-3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-40",
      0
     ],
     "destination": [
      "obj-41",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-41",
      0
     ],
     "destination": [
      "obj-3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-43",
      0
     ],
     "destination": [
      "obj-44",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-44",
      0
     ],
     "destination": [
      "obj-3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-46",
      0
     ],
     "destination": [
      "obj-47",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-47",
      0
     ],
     "destination": [
      "obj-3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-49",
      0
     ],
     "destination": [
      "obj-3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-3",
      6
     ],
     "destination": [
      "obj-52",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-52",
      0
     ],
     "destination": [
      "obj-51",
      0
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
      "obj-53",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-3",
      1
     ],
     "destination": [
      "obj-55",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-3",
      2
     ],
     "destination": [
      "obj-57",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-3",
      3
     ],
     "destination": [
      "obj-59",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-3",
      4
     ],
     "destination": [
      "obj-61",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-3",
      5
     ],
     "destination": [
      "obj-63",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-53",
      0
     ],
     "destination": [
      "obj-61",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-53",
      1
     ],
     "destination": [
      "obj-61",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-53",
      2
     ],
     "destination": [
      "obj-61",
      2
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-55",
      0
     ],
     "destination": [
      "obj-61",
      3
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-55",
      1
     ],
     "destination": [
      "obj-61",
      4
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-55",
      2
     ],
     "destination": [
      "obj-61",
      5
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-57",
      0
     ],
     "destination": [
      "obj-61",
      6
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-57",
      1
     ],
     "destination": [
      "obj-61",
      7
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-57",
      2
     ],
     "destination": [
      "obj-61",
      8
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-59",
      0
     ],
     "destination": [
      "obj-61",
      9
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-59",
      1
     ],
     "destination": [
      "obj-61",
      10
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-61",
      0
     ],
     "destination": [
      "obj-63",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-61",
      1
     ],
     "destination": [
      "obj-63",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-67",
      0
     ],
     "destination": [
      "obj-65",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-65",
      0
     ],
     "destination": [
      "obj-68",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-68",
      0
     ],
     "destination": [
      "obj-69",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-69",
      0
     ],
     "destination": [
      "obj-70",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-63",
      0
     ],
     "destination": [
      "obj-71",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-63",
      1
     ],
     "destination": [
      "obj-72",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-70",
      0
     ],
     "destination": [
      "obj-71",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-70",
      0
     ],
     "destination": [
      "obj-72",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-71",
      0
     ],
     "destination": [
      "obj-73",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-72",
      0
     ],
     "destination": [
      "obj-73",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-71",
      0
     ],
     "destination": [
      "obj-74",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-72",
      0
     ],
     "destination": [
      "obj-75",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-63",
      0
     ],
     "destination": [
      "obj-76",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-63",
      1
     ],
     "destination": [
      "obj-76",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-76",
      0
     ],
     "destination": [
      "obj-77",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-77",
      0
     ],
     "destination": [
      "obj-78",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-76",
      1
     ],
     "destination": [
      "obj-80",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-80",
      0
     ],
     "destination": [
      "obj-81",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-76",
      2
     ],
     "destination": [
      "obj-83",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-83",
      0
     ],
     "destination": [
      "obj-84",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-88",
      0
     ],
     "destination": [
      "obj-87",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-87",
      0
     ],
     "destination": [
      "obj-86",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-86",
      0
     ],
     "destination": [
      "obj-76",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-90",
      0
     ],
     "destination": [
      "obj-93",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-91",
      0
     ],
     "destination": [
      "obj-93",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-63",
      0
     ],
     "destination": [
      "obj-93",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-63",
      1
     ],
     "destination": [
      "obj-93",
      1
     ]
    }
   }
  ]
 }
}