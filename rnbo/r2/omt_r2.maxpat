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
   1360,
   1060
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
      900,
      20
     ],
     "text": "山海 OceanMountain · OMT Engine 聲境 — R2 (Max 9). The hour sets the breath; the breath fills the room; the room is the sound you hear.",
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
      1100,
      20
     ],
     "text": "1  Turn audio on (the speaker).   2  Click Begin.   3  Turn the knobs; they are the web page's Breath, Light and Room.   4  Day sweep plays 24 hours in 4 minutes.   5  Record a take: open, then toggle.",
     "fontsize": 11
    }
   },
   {
    "box": {
     "id": "obj-3",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 8,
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
      "",
      ""
     ],
     "text": "v8 om.planner.js"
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
      760,
      20
     ],
     "text": "om.planner — the web engine's own rules: breath, conductor (each 時辰 a section: home · journey · return), answers, place. Sends each change to its module at its time.  R3 mappings of R1 inputs (sun, clock, 節氣).",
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
     "maxclass": "dial",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      330,
      200,
      40,
      40
     ],
     "outlettype": [
      "float"
     ],
     "size": 16.0,
     "min": 4.0,
     "floatoutput": 1,
     "mult": 1.0,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "obj-15",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      326,
      242,
      70,
      18
     ],
     "text": "Breath 4–20 s",
     "fontsize": 10
    }
   },
   {
    "box": {
     "id": "obj-16",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      330,
      176,
      70,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "loadmess 10"
    }
   },
   {
    "box": {
     "id": "obj-17",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      374,
      210,
      50,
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
     "id": "obj-18",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      330,
      262,
      90,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend breath"
    }
   },
   {
    "box": {
     "id": "obj-19",
     "maxclass": "dial",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      450,
      200,
      40,
      40
     ],
     "outlettype": [
      "float"
     ],
     "size": 100.0,
     "min": 0.0,
     "floatoutput": 1,
     "mult": 1.0,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "obj-20",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      446,
      242,
      70,
      18
     ],
     "text": "Light",
     "fontsize": 10
    }
   },
   {
    "box": {
     "id": "obj-21",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      450,
      176,
      70,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "loadmess 50"
    }
   },
   {
    "box": {
     "id": "obj-22",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      494,
      210,
      50,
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
     "id": "obj-23",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      450,
      262,
      90,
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
     "id": "obj-24",
     "maxclass": "dial",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      570,
      200,
      40,
      40
     ],
     "outlettype": [
      "float"
     ],
     "size": 100.0,
     "min": 0.0,
     "floatoutput": 1,
     "mult": 1.0,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "obj-25",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      566,
      242,
      70,
      18
     ],
     "text": "Room",
     "fontsize": 10
    }
   },
   {
    "box": {
     "id": "obj-26",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      570,
      176,
      70,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "loadmess 40"
    }
   },
   {
    "box": {
     "id": "obj-27",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      614,
      210,
      50,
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
     "id": "obj-28",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      570,
      262,
      90,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend room"
    }
   },
   {
    "box": {
     "id": "obj-29",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      700,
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
      724,
      120,
      120,
      18
     ],
     "text": "Speakers (off = headphones)",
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
      700,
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
      700,
      146,
      110,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend speakers"
    }
   },
   {
    "box": {
     "id": "obj-33",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      700,
      190,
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
      724,
      190,
      120,
      18
     ],
     "text": "Room voice",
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
      700,
      164,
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
     "id": "obj-36",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      700,
      216,
      110,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend roomvoice"
    }
   },
   {
    "box": {
     "id": "obj-37",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      860,
      190,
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
     "id": "obj-38",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      884,
      190,
      120,
      18
     ],
     "text": "Place",
     "fontsize": 10
    }
   },
   {
    "box": {
     "id": "obj-39",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      860,
      164,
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
     "id": "obj-40",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      860,
      216,
      110,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend environment"
    }
   },
   {
    "box": {
     "id": "obj-41",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      860,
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
     "id": "obj-42",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      884,
      120,
      120,
      18
     ],
     "text": "Day sweep (24 h in 4 min)",
     "fontsize": 10
    }
   },
   {
    "box": {
     "id": "obj-43",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      860,
      94,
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
     "id": "obj-44",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      860,
      146,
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
     "id": "obj-45",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      1040,
      90,
      40,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "now"
    }
   },
   {
    "box": {
     "id": "obj-46",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      1040,
      120,
      268,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "travel 2027-03-20T06:00 19.43 -99.13"
    }
   },
   {
    "box": {
     "id": "obj-47",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      1040,
      150,
      142,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "place 19.43 -99.13"
    }
   },
   {
    "box": {
     "id": "obj-48",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      1040,
      180,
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
     "id": "obj-49",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1040,
      210,
      300,
      46
     ],
     "text": "Time travel is an alternative entry, never the main one: a date, time and place; the same link as the web plays the same moment.",
     "fontsize": 10
    }
   },
   {
    "box": {
     "id": "obj-50",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      330,
      340,
      520,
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
     "id": "obj-51",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      860,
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
     "id": "obj-52",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      30,
      420,
      220,
      22
     ],
     "outlettype": [
      "signal",
      "signal"
     ],
     "text": "gen~ @title om.core",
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
         "numinlets": 0,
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
         "code": "// om.core.genexpr — the FM voices and drone of engine_core.js: the hour table, the season octave, the day chords\n// Generated by tools/build_gen.py from the web engine's signal graph. Edit the builder, not this file.\n// Inputs and outputs are listed below. Params ending _t/_k are a target and its one-pole coefficient, sent by the planner.\n// in:  none\n// out: out1 coreL, out2 coreR\n\nParam v0_fl_t(0);\nParam v0_fl_k(0);\nHistory h_v0_fl(0);\nParam v0_fr_t(0);\nParam v0_fr_k(0);\nHistory h_v0_fr(0);\nParam v0_fm_t(0);\nParam v0_fm_k(0);\nHistory h_v0_fm(0);\nParam v0_dev_t(0);\nParam v0_dev_k(0);\nHistory h_v0_dev(0);\nParam v0_fs_t(0);\nParam v0_fs_k(0);\nHistory h_v0_fs(0);\nParam v0_env_t(0);\nParam v0_env_k(0);\nHistory h_v0_env(0);\nParam v0_en_t(0);\nParam v0_en_k(0);\nHistory h_v0_en(0);\nParam v0_br_t(0.9);\nParam v0_br_k(0);\nHistory h_v0_br(0.9);\nHistory ph1(0);\nHistory ph2(0);\nHistory ph3(0);\nHistory ph4(0);\nParam v1_fl_t(0);\nParam v1_fl_k(0);\nHistory h_v1_fl(0);\nParam v1_fr_t(0);\nParam v1_fr_k(0);\nHistory h_v1_fr(0);\nParam v1_fm_t(0);\nParam v1_fm_k(0);\nHistory h_v1_fm(0);\nParam v1_dev_t(0);\nParam v1_dev_k(0);\nHistory h_v1_dev(0);\nParam v1_fs_t(0);\nParam v1_fs_k(0);\nHistory h_v1_fs(0);\nParam v1_env_t(0);\nParam v1_env_k(0);\nHistory h_v1_env(0);\nParam v1_en_t(0);\nParam v1_en_k(0);\nHistory h_v1_en(0);\nParam v1_br_t(0.9);\nParam v1_br_k(0);\nHistory h_v1_br(0.9);\nHistory ph5(0);\nHistory ph6(0);\nHistory ph7(0);\nHistory ph8(0);\nParam v2_fl_t(0);\nParam v2_fl_k(0);\nHistory h_v2_fl(0);\nParam v2_fr_t(0);\nParam v2_fr_k(0);\nHistory h_v2_fr(0);\nParam v2_fm_t(0);\nParam v2_fm_k(0);\nHistory h_v2_fm(0);\nParam v2_dev_t(0);\nParam v2_dev_k(0);\nHistory h_v2_dev(0);\nParam v2_fs_t(0);\nParam v2_fs_k(0);\nHistory h_v2_fs(0);\nParam v2_env_t(0);\nParam v2_env_k(0);\nHistory h_v2_env(0);\nParam v2_en_t(0);\nParam v2_en_k(0);\nHistory h_v2_en(0);\nParam v2_br_t(0.9);\nParam v2_br_k(0);\nHistory h_v2_br(0.9);\nHistory ph9(0);\nHistory ph10(0);\nHistory ph11(0);\nHistory ph12(0);\nParam v3_fl_t(0);\nParam v3_fl_k(0);\nHistory h_v3_fl(0);\nParam v3_fr_t(0);\nParam v3_fr_k(0);\nHistory h_v3_fr(0);\nParam v3_fm_t(0);\nParam v3_fm_k(0);\nHistory h_v3_fm(0);\nParam v3_dev_t(0);\nParam v3_dev_k(0);\nHistory h_v3_dev(0);\nParam v3_fs_t(0);\nParam v3_fs_k(0);\nHistory h_v3_fs(0);\nParam v3_env_t(0);\nParam v3_env_k(0);\nHistory h_v3_env(0);\nParam v3_en_t(0);\nParam v3_en_k(0);\nHistory h_v3_en(0);\nParam v3_br_t(0.9);\nParam v3_br_k(0);\nHistory h_v3_br(0.9);\nHistory ph13(0);\nHistory ph14(0);\nHistory ph15(0);\nHistory ph16(0);\nParam d0_f_t(0);\nParam d0_f_k(0);\nHistory h_d0_f(0);\nHistory ph17(0);\nParam d1_f_t(0);\nParam d1_f_k(0);\nHistory h_d1_f(0);\nHistory ph18(0);\nParam d2_f_t(0);\nParam d2_f_k(0);\nHistory h_d2_f(0);\nHistory ph19(0);\nParam swell_t(0.8);\nParam swell_k(0);\nHistory h_swell(0.8);\nHistory bq20x1(0);\nHistory bq20x2(0);\nHistory bq20y1(0);\nHistory bq20y2(0);\nHistory bq20b0(0);\nHistory bq20b1(0);\nHistory bq20b2(0);\nHistory bq20a1(0);\nHistory bq20a2(0);\nDelay cdl(60000);\nDelay cdr(60000);\nParam pres_t(0);\nParam pres_k(0);\nHistory h_pres(0);\nHistory bq21x1(0);\nHistory bq21x2(0);\nHistory bq21y1(0);\nHistory bq21y2(0);\nHistory bq21b0(0);\nHistory bq21b1(0);\nHistory bq21b2(0);\nHistory bq21a1(0);\nHistory bq21a2(0);\nHistory bq22x1(0);\nHistory bq22x2(0);\nHistory bq22y1(0);\nHistory bq22y2(0);\nHistory bq22b0(0);\nHistory bq22b1(0);\nHistory bq22b2(0);\nHistory bq22a1(0);\nHistory bq22a2(0);\nHistory bq23x1(0);\nHistory bq23x2(0);\nHistory bq23y1(0);\nHistory bq23y2(0);\nHistory bq23b0(0);\nHistory bq23b1(0);\nHistory bq23b2(0);\nHistory bq23a1(0);\nHistory bq23a2(0);\nHistory bq24x1(0);\nHistory bq24x2(0);\nHistory bq24y1(0);\nHistory bq24y2(0);\nHistory bq24b0(0);\nHistory bq24b1(0);\nHistory bq24b2(0);\nHistory bq24a1(0);\nHistory bq24a2(0);\nHistory bq25x1(0);\nHistory bq25x2(0);\nHistory bq25y1(0);\nHistory bq25y2(0);\nHistory bq25b0(0);\nHistory bq25b1(0);\nHistory bq25b2(0);\nHistory bq25a1(0);\nHistory bq25a2(0);\nHistory bq26x1(0);\nHistory bq26x2(0);\nHistory bq26y1(0);\nHistory bq26y2(0);\nHistory bq26b0(0);\nHistory bq26b1(0);\nHistory bq26b2(0);\nHistory bq26a1(0);\nHistory bq26a2(0);\nHistory bq27x1(0);\nHistory bq27x2(0);\nHistory bq27y1(0);\nHistory bq27y2(0);\nHistory bq27b0(0);\nHistory bq27b1(0);\nHistory bq27b2(0);\nHistory bq27a1(0);\nHistory bq27a2(0);\nHistory bq28x1(0);\nHistory bq28x2(0);\nHistory bq28y1(0);\nHistory bq28y2(0);\nHistory bq28b0(0);\nHistory bq28b1(0);\nHistory bq28b2(0);\nHistory bq28a1(0);\nHistory bq28a2(0);\nHistory bq29x1(0);\nHistory bq29x2(0);\nHistory bq29y1(0);\nHistory bq29y2(0);\nHistory bq29b0(0);\nHistory bq29b1(0);\nHistory bq29b2(0);\nHistory bq29a1(0);\nHistory bq29a2(0);\nHistory bq30x1(0);\nHistory bq30x2(0);\nHistory bq30y1(0);\nHistory bq30y2(0);\nHistory bq30b0(0);\nHistory bq30b1(0);\nHistory bq30b2(0);\nHistory bq30a1(0);\nHistory bq30a2(0);\nHistory bq31x1(0);\nHistory bq31x2(0);\nHistory bq31y1(0);\nHistory bq31y2(0);\nHistory bq31b0(0);\nHistory bq31b1(0);\nHistory bq31b2(0);\nHistory bq31a1(0);\nHistory bq31a2(0);\nHistory bq32x1(0);\nHistory bq32x2(0);\nHistory bq32y1(0);\nHistory bq32y2(0);\nHistory bq32b0(0);\nHistory bq32b1(0);\nHistory bq32b2(0);\nHistory bq32a1(0);\nHistory bq32a2(0);\nHistory bq33x1(0);\nHistory bq33x2(0);\nHistory bq33y1(0);\nHistory bq33y2(0);\nHistory bq33b0(0);\nHistory bq33b1(0);\nHistory bq33b2(0);\nHistory bq33a1(0);\nHistory bq33a2(0);\nHistory bq34x1(0);\nHistory bq34x2(0);\nHistory bq34y1(0);\nHistory bq34y2(0);\nHistory bq34b0(0);\nHistory bq34b1(0);\nHistory bq34b2(0);\nHistory bq34a1(0);\nHistory bq34a2(0);\nParam makeup_t(1.4);\nParam makeup_k(0);\nHistory h_makeup(1.4);\nHistory ccdet(1);\nHistory ccg(1);\nHistory ccrate(1);\nHistory ccdes(1);\nHistory ccmaxd(-1);\nHistory cccnt(0);\nDelay ccdl(4800);\nDelay ccdr(4800);\nHistory inited(0);\n\nif (inited == 0) {\n  w0 = twopi * clamp(140, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.0001) / 20)); a0 = 1 + al;\n  bq20b0 = ((1 - cw) / 2) / a0; bq20b1 = (1 - cw) / a0; bq20b2 = ((1 - cw) / 2) / a0; bq20a1 = (-2 * cw) / a0; bq20a2 = (1 - al) / a0;\n  w0 = twopi * clamp(2000, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.35) / 20)); a0 = 1 + al;\n  bq21b0 = ((1 - cw) / 2) / a0; bq21b1 = (1 - cw) / a0; bq21b2 = ((1 - cw) / 2) / a0; bq21a1 = (-2 * cw) / a0; bq21a2 = (1 - al) / a0;\n  w0 = twopi * clamp(180, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.707) / 20)); a0 = 1 + al;\n  bq22b0 = ((1 - cw) / 2) / a0; bq22b1 = (1 - cw) / a0; bq22b2 = ((1 - cw) / 2) / a0; bq22a1 = (-2 * cw) / a0; bq22a2 = (1 - al) / a0;\n  w0 = twopi * clamp(180, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.707) / 20)); a0 = 1 + al;\n  bq23b0 = ((1 - cw) / 2) / a0; bq23b1 = (1 - cw) / a0; bq23b2 = ((1 - cw) / 2) / a0; bq23a1 = (-2 * cw) / a0; bq23a2 = (1 - al) / a0;\n  w0 = twopi * clamp(210, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.707) / 20)); a0 = 1 + al;\n  bq24b0 = ((1 + cw) / 2) / a0; bq24b1 = (-(1 + cw)) / a0; bq24b2 = ((1 + cw) / 2) / a0; bq24a1 = (-2 * cw) / a0; bq24a2 = (1 - al) / a0;\n  w0 = twopi * clamp(210, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.707) / 20)); a0 = 1 + al;\n  bq25b0 = ((1 + cw) / 2) / a0; bq25b1 = (-(1 + cw)) / a0; bq25b2 = ((1 + cw) / 2) / a0; bq25a1 = (-2 * cw) / a0; bq25a2 = (1 - al) / a0;\n  w0 = twopi * clamp(1800, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.5) / 20)); a0 = 1 + al;\n  bq26b0 = ((1 - cw) / 2) / a0; bq26b1 = (1 - cw) / a0; bq26b2 = ((1 - cw) / 2) / a0; bq26a1 = (-2 * cw) / a0; bq26a2 = (1 - al) / a0;\n  w0 = twopi * clamp(32, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.707) / 20)); a0 = 1 + al;\n  bq27b0 = ((1 + cw) / 2) / a0; bq27b1 = (-(1 + cw)) / a0; bq27b2 = ((1 + cw) / 2) / a0; bq27a1 = (-2 * cw) / a0; bq27a2 = (1 - al) / a0;\n  w0 = twopi * clamp(2000, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.35) / 20)); a0 = 1 + al;\n  bq28b0 = ((1 - cw) / 2) / a0; bq28b1 = (1 - cw) / a0; bq28b2 = ((1 - cw) / 2) / a0; bq28a1 = (-2 * cw) / a0; bq28a2 = (1 - al) / a0;\n  w0 = twopi * clamp(180, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.707) / 20)); a0 = 1 + al;\n  bq29b0 = ((1 - cw) / 2) / a0; bq29b1 = (1 - cw) / a0; bq29b2 = ((1 - cw) / 2) / a0; bq29a1 = (-2 * cw) / a0; bq29a2 = (1 - al) / a0;\n  w0 = twopi * clamp(180, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.707) / 20)); a0 = 1 + al;\n  bq30b0 = ((1 - cw) / 2) / a0; bq30b1 = (1 - cw) / a0; bq30b2 = ((1 - cw) / 2) / a0; bq30a1 = (-2 * cw) / a0; bq30a2 = (1 - al) / a0;\n  w0 = twopi * clamp(210, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.707) / 20)); a0 = 1 + al;\n  bq31b0 = ((1 + cw) / 2) / a0; bq31b1 = (-(1 + cw)) / a0; bq31b2 = ((1 + cw) / 2) / a0; bq31a1 = (-2 * cw) / a0; bq31a2 = (1 - al) / a0;\n  w0 = twopi * clamp(210, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.707) / 20)); a0 = 1 + al;\n  bq32b0 = ((1 + cw) / 2) / a0; bq32b1 = (-(1 + cw)) / a0; bq32b2 = ((1 + cw) / 2) / a0; bq32a1 = (-2 * cw) / a0; bq32a2 = (1 - al) / a0;\n  w0 = twopi * clamp(1800, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.5) / 20)); a0 = 1 + al;\n  bq33b0 = ((1 - cw) / 2) / a0; bq33b1 = (1 - cw) / a0; bq33b2 = ((1 - cw) / 2) / a0; bq33a1 = (-2 * cw) / a0; bq33a2 = (1 - al) / a0;\n  w0 = twopi * clamp(32, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.707) / 20)); a0 = 1 + al;\n  bq34b0 = ((1 + cw) / 2) / a0; bq34b1 = (-(1 + cw)) / a0; bq34b2 = ((1 + cw) / 2) / a0; bq34a1 = (-2 * cw) / a0; bq34a2 = (1 - al) / a0;\n  inited = 1;\n}\n\nv0_fl = v0_fl_t + (h_v0_fl - v0_fl_t) * v0_fl_k; h_v0_fl = v0_fl;\nv0_fr = v0_fr_t + (h_v0_fr - v0_fr_t) * v0_fr_k; h_v0_fr = v0_fr;\nv0_fm = v0_fm_t + (h_v0_fm - v0_fm_t) * v0_fm_k; h_v0_fm = v0_fm;\nv0_dev = v0_dev_t + (h_v0_dev - v0_dev_t) * v0_dev_k; h_v0_dev = v0_dev;\nv0_fs = v0_fs_t + (h_v0_fs - v0_fs_t) * v0_fs_k; h_v0_fs = v0_fs;\nv0_env = v0_env_t + (h_v0_env - v0_env_t) * v0_env_k; h_v0_env = v0_env;\nv0_en = v0_en_t + (h_v0_en - v0_en_t) * v0_en_k; h_v0_en = v0_en;\nv0_br = v0_br_t + (h_v0_br - v0_br_t) * v0_br_k; h_v0_br = v0_br;\nph1 = wrap(ph1 + (v0_fm) / samplerate, 0, 1);\nph2 = wrap(ph2 + (v0_fl + v0_dev * sin(twopi * ph1)) / samplerate, 0, 1);\nph3 = wrap(ph3 + (v0_fr + v0_dev * sin(twopi * ph1)) / samplerate, 0, 1);\nph4 = wrap(ph4 + (v0_fs) / samplerate, 0, 1);\nvg0 = v0_env * v0_en * v0_br * 0.2; vl0 = (sin(twopi * ph2) + 0.25 * sin(twopi * ph4)) * vg0; vr0 = (sin(twopi * ph3) + 0.25 * sin(twopi * ph4)) * vg0;\nv1_fl = v1_fl_t + (h_v1_fl - v1_fl_t) * v1_fl_k; h_v1_fl = v1_fl;\nv1_fr = v1_fr_t + (h_v1_fr - v1_fr_t) * v1_fr_k; h_v1_fr = v1_fr;\nv1_fm = v1_fm_t + (h_v1_fm - v1_fm_t) * v1_fm_k; h_v1_fm = v1_fm;\nv1_dev = v1_dev_t + (h_v1_dev - v1_dev_t) * v1_dev_k; h_v1_dev = v1_dev;\nv1_fs = v1_fs_t + (h_v1_fs - v1_fs_t) * v1_fs_k; h_v1_fs = v1_fs;\nv1_env = v1_env_t + (h_v1_env - v1_env_t) * v1_env_k; h_v1_env = v1_env;\nv1_en = v1_en_t + (h_v1_en - v1_en_t) * v1_en_k; h_v1_en = v1_en;\nv1_br = v1_br_t + (h_v1_br - v1_br_t) * v1_br_k; h_v1_br = v1_br;\nph5 = wrap(ph5 + (v1_fm) / samplerate, 0, 1);\nph6 = wrap(ph6 + (v1_fl + v1_dev * sin(twopi * ph5)) / samplerate, 0, 1);\nph7 = wrap(ph7 + (v1_fr + v1_dev * sin(twopi * ph5)) / samplerate, 0, 1);\nph8 = wrap(ph8 + (v1_fs) / samplerate, 0, 1);\nvg1 = v1_env * v1_en * v1_br * 0.2; vl1 = (sin(twopi * ph6) + 0.25 * sin(twopi * ph8)) * vg1; vr1 = (sin(twopi * ph7) + 0.25 * sin(twopi * ph8)) * vg1;\nv2_fl = v2_fl_t + (h_v2_fl - v2_fl_t) * v2_fl_k; h_v2_fl = v2_fl;\nv2_fr = v2_fr_t + (h_v2_fr - v2_fr_t) * v2_fr_k; h_v2_fr = v2_fr;\nv2_fm = v2_fm_t + (h_v2_fm - v2_fm_t) * v2_fm_k; h_v2_fm = v2_fm;\nv2_dev = v2_dev_t + (h_v2_dev - v2_dev_t) * v2_dev_k; h_v2_dev = v2_dev;\nv2_fs = v2_fs_t + (h_v2_fs - v2_fs_t) * v2_fs_k; h_v2_fs = v2_fs;\nv2_env = v2_env_t + (h_v2_env - v2_env_t) * v2_env_k; h_v2_env = v2_env;\nv2_en = v2_en_t + (h_v2_en - v2_en_t) * v2_en_k; h_v2_en = v2_en;\nv2_br = v2_br_t + (h_v2_br - v2_br_t) * v2_br_k; h_v2_br = v2_br;\nph9 = wrap(ph9 + (v2_fm) / samplerate, 0, 1);\nph10 = wrap(ph10 + (v2_fl + v2_dev * sin(twopi * ph9)) / samplerate, 0, 1);\nph11 = wrap(ph11 + (v2_fr + v2_dev * sin(twopi * ph9)) / samplerate, 0, 1);\nph12 = wrap(ph12 + (v2_fs) / samplerate, 0, 1);\nvg2 = v2_env * v2_en * v2_br * 0.2; vl2 = (sin(twopi * ph10) + 0.25 * sin(twopi * ph12)) * vg2; vr2 = (sin(twopi * ph11) + 0.25 * sin(twopi * ph12)) * vg2;\nv3_fl = v3_fl_t + (h_v3_fl - v3_fl_t) * v3_fl_k; h_v3_fl = v3_fl;\nv3_fr = v3_fr_t + (h_v3_fr - v3_fr_t) * v3_fr_k; h_v3_fr = v3_fr;\nv3_fm = v3_fm_t + (h_v3_fm - v3_fm_t) * v3_fm_k; h_v3_fm = v3_fm;\nv3_dev = v3_dev_t + (h_v3_dev - v3_dev_t) * v3_dev_k; h_v3_dev = v3_dev;\nv3_fs = v3_fs_t + (h_v3_fs - v3_fs_t) * v3_fs_k; h_v3_fs = v3_fs;\nv3_env = v3_env_t + (h_v3_env - v3_env_t) * v3_env_k; h_v3_env = v3_env;\nv3_en = v3_en_t + (h_v3_en - v3_en_t) * v3_en_k; h_v3_en = v3_en;\nv3_br = v3_br_t + (h_v3_br - v3_br_t) * v3_br_k; h_v3_br = v3_br;\nph13 = wrap(ph13 + (v3_fm) / samplerate, 0, 1);\nph14 = wrap(ph14 + (v3_fl + v3_dev * sin(twopi * ph13)) / samplerate, 0, 1);\nph15 = wrap(ph15 + (v3_fr + v3_dev * sin(twopi * ph13)) / samplerate, 0, 1);\nph16 = wrap(ph16 + (v3_fs) / samplerate, 0, 1);\nvg3 = v3_env * v3_en * v3_br * 0.2; vl3 = (sin(twopi * ph14) + 0.25 * sin(twopi * ph16)) * vg3; vr3 = (sin(twopi * ph15) + 0.25 * sin(twopi * ph16)) * vg3;\ntbl = vl0 + vl1 + vl2 + vl3; tbr = vr0 + vr1 + vr2 + vr3;\nd0_f = d0_f_t + (h_d0_f - d0_f_t) * d0_f_k; h_d0_f = d0_f;\nph17 = wrap(ph17 + (d0_f) / samplerate, 0, 1);\nd1_f = d1_f_t + (h_d1_f - d1_f_t) * d1_f_k; h_d1_f = d1_f;\nph18 = wrap(ph18 + (d1_f) / samplerate, 0, 1);\nd2_f = d2_f_t + (h_d2_f - d2_f_t) * d2_f_k; h_d2_f = d2_f;\nph19 = wrap(ph19 + (d2_f) / samplerate, 0, 1);\nswell = swell_t + (h_swell - swell_t) * swell_k; h_swell = swell;\ndrone = (sin(twopi * ph17) + sin(twopi * ph18) + sin(twopi * ph19)) * swell * 0.12 * 0.2;\nbq20y = bq20b0 * (drone) + bq20b1 * bq20x1 + bq20b2 * bq20x2 - bq20a1 * bq20y1 - bq20a2 * bq20y2;\nbq20x2 = bq20x1; bq20x1 = drone; bq20y2 = bq20y1; bq20y1 = bq20y;\nsfl = tbl + bq20y; sfr = tbr + bq20y;\ntl = tanh(clamp(sfl, -1, 1)); tr = tanh(clamp(sfr, -1, 1));\ncxl = cdl.read(0.35 * samplerate); cxr = cdr.read(0.525 * samplerate);\ncdl.write(tl + 0.4 * cxr); cdr.write(tr + 0.4 * cxl);\ndwl = tl + 0.35 * cxl; dwr = tr + 0.35 * cxr;\npres = pres_t + (h_pres - pres_t) * pres_k; h_pres = pres;\nbq21y = bq21b0 * (dwl) + bq21b1 * bq21x1 + bq21b2 * bq21x2 - bq21a1 * bq21y1 - bq21a2 * bq21y2;\nbq21x2 = bq21x1; bq21x1 = dwl; bq21y2 = bq21y1; bq21y1 = bq21y;\nbq22y = bq22b0 * (dwl) + bq22b1 * bq22x1 + bq22b2 * bq22x2 - bq22a1 * bq22y1 - bq22a2 * bq22y2;\nbq22x2 = bq22x1; bq22x1 = dwl; bq22y2 = bq22y1; bq22y1 = bq22y;\nbq23y = bq23b0 * (bq22y) + bq23b1 * bq23x1 + bq23b2 * bq23x2 - bq23a1 * bq23y1 - bq23a2 * bq23y2;\nbq23x2 = bq23x1; bq23x1 = bq22y; bq23y2 = bq23y1; bq23y1 = bq23y;\npdl = clamp(bq23y * 9, -1, 1); pcl = (tanh(pdl + 0.35) - tanh(0.35)) / (tanh(1.35) - tanh(0.35));\nbq24y = bq24b0 * (pcl) + bq24b1 * bq24x1 + bq24b2 * bq24x2 - bq24a1 * bq24y1 - bq24a2 * bq24y2;\nbq24x2 = bq24x1; bq24x1 = pcl; bq24y2 = bq24y1; bq24y1 = bq24y;\nbq25y = bq25b0 * (bq24y) + bq25b1 * bq25x1 + bq25b2 * bq25x2 - bq25a1 * bq25y1 - bq25a2 * bq25y2;\nbq25x2 = bq25x1; bq25x1 = bq24y; bq25y2 = bq25y1; bq25y1 = bq25y;\nbq26y = bq26b0 * (bq25y) + bq26b1 * bq26x1 + bq26b2 * bq26x2 - bq26a1 * bq26y1 - bq26a2 * bq26y2;\nbq26x2 = bq26x1; bq26x1 = bq25y; bq26y2 = bq26y1; bq26y1 = bq26y;\ncil = bq21y + bq26y * pres; cll = tanh(1.5 * clamp(cil, -1, 1)) / tanh(1.5);\nbq27y = bq27b0 * (cll) + bq27b1 * bq27x1 + bq27b2 * bq27x2 - bq27a1 * bq27y1 - bq27a2 * bq27y2;\nbq27x2 = bq27x1; bq27x1 = cll; bq27y2 = bq27y1; bq27y1 = bq27y;\nbq28y = bq28b0 * (dwr) + bq28b1 * bq28x1 + bq28b2 * bq28x2 - bq28a1 * bq28y1 - bq28a2 * bq28y2;\nbq28x2 = bq28x1; bq28x1 = dwr; bq28y2 = bq28y1; bq28y1 = bq28y;\nbq29y = bq29b0 * (dwr) + bq29b1 * bq29x1 + bq29b2 * bq29x2 - bq29a1 * bq29y1 - bq29a2 * bq29y2;\nbq29x2 = bq29x1; bq29x1 = dwr; bq29y2 = bq29y1; bq29y1 = bq29y;\nbq30y = bq30b0 * (bq29y) + bq30b1 * bq30x1 + bq30b2 * bq30x2 - bq30a1 * bq30y1 - bq30a2 * bq30y2;\nbq30x2 = bq30x1; bq30x1 = bq29y; bq30y2 = bq30y1; bq30y1 = bq30y;\npdr = clamp(bq30y * 9, -1, 1); pcr = (tanh(pdr + 0.35) - tanh(0.35)) / (tanh(1.35) - tanh(0.35));\nbq31y = bq31b0 * (pcr) + bq31b1 * bq31x1 + bq31b2 * bq31x2 - bq31a1 * bq31y1 - bq31a2 * bq31y2;\nbq31x2 = bq31x1; bq31x1 = pcr; bq31y2 = bq31y1; bq31y1 = bq31y;\nbq32y = bq32b0 * (bq31y) + bq32b1 * bq32x1 + bq32b2 * bq32x2 - bq32a1 * bq32y1 - bq32a2 * bq32y2;\nbq32x2 = bq32x1; bq32x1 = bq31y; bq32y2 = bq32y1; bq32y1 = bq32y;\nbq33y = bq33b0 * (bq32y) + bq33b1 * bq33x1 + bq33b2 * bq33x2 - bq33a1 * bq33y1 - bq33a2 * bq33y2;\nbq33x2 = bq33x1; bq33x1 = bq32y; bq33y2 = bq33y1; bq33y1 = bq33y;\ncir = bq28y + bq33y * pres; clr = tanh(1.5 * clamp(cir, -1, 1)) / tanh(1.5);\nbq34y = bq34b0 * (clr) + bq34b1 * bq34x1 + bq34b2 * bq34x2 - bq34a1 * bq34y1 - bq34a2 * bq34y2;\nbq34x2 = bq34x1; bq34x1 = clr; bq34y2 = bq34y1; bq34y1 = bq34y;\nmakeup = makeup_t + (h_makeup - makeup_t) * makeup_k; h_makeup = makeup;\nmkl = bq27y * makeup; mkr = bq34y * makeup;\n// compressor cc: threshold -16 dB, knee 8, ratio 3, attack 0.01, release 0.35 (Chromium's algorithm, makeup 1.7625)\nccc = cccnt; ccr = ccrate; ccd = ccdes; ccmd = ccmaxd;\nif (ccc <= 0) { ccc = 32; ccdg = clamp(ccdet, 0.000001, 1); ccsd = asin(ccdg) / halfpi; ccdiff = 20 * log10(max(ccg, 0.000001) / max(ccsd, 0.000001)); if (ccsd > ccg) { ccmd = -1; ccxx = 0.25 * (clamp(ccdiff, -12, 0) + 12); ccrf = 0.35 * samplerate * ((ccxx < 1) ? mix(0.09, 0.16, ccxx) : ((ccxx < 2) ? mix(0.16, 0.42, ccxx - 1) : mix(0.42, 0.98, ccxx - 2))); ccr = pow(10, (5 / ccrf) / 20); } else { if (ccmd == -1 || ccmd < ccdiff) { ccmd = ccdiff; } cceff = max(0.5, ccmd); ccr = 1 - pow(0.25 / cceff, 1 / (max(0.001, 0.01) * samplerate)); } ccd = ccsd; }\ncccnt = ccc - 1; ccrate = ccr; ccdes = ccd; ccmaxd = ccmd;\nccin = max(abs(mkl), abs(mkr));\nccsh = 0;\nif (ccin < 0.3981071705534972) { ccsh = (ccin < 0.15848931924611134) ? ccin : (0.15848931924611134 + (1 - exp(-5.959773585518488 * (ccin - 0.15848931924611134))) / 5.959773585518488); } else { ccsh = pow(10, (-10.871183660889358 + 0.3333333333333333 * (20 * log10(ccin) - -8)) / 20); }\nccatt = (ccin <= 0.0001) ? 1 : ccsh / ccin; ccadb = max(2, -20 * log10(ccatt)); ccsrr = pow(10, (ccadb / (0.0025 * samplerate)) / 20) - 1; ccdv = ccdet + (ccatt - ccdet) * ((ccatt > ccdet) ? ccsrr : 1); ccdet = min(1, ccdv);\nccgv = (ccr < 1) ? (ccg + (ccd - ccg) * ccr) : min(1, ccg * ccr); ccg = ccgv;\ncctot = 1.7625259090798775 * sin(halfpi * ccgv);\nccdl.write(mkl); ccdr.write(mkr); ccol = ccdl.read(floor(0.006 * samplerate)) * cctot; ccor = ccdr.read(floor(0.006 * samplerate)) * cctot;\nout1 = ccol; out2 = ccor;\n",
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
     "id": "obj-53",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      30,
      446,
      280,
      46
     ],
     "text": "om.core — the FM voices and drone (engine_core.js): the hour table, the season octave, the day chords. A bed.",
     "fontsize": 9
    }
   },
   {
    "box": {
     "id": "obj-54",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "patching_rect": [
      30,
      510,
      220,
      22
     ],
     "outlettype": [
      "signal",
      "signal"
     ],
     "text": "gen~ @title om.room",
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
         "code": "// om.room.genexpr — a modal bank on A's natural harmonic series, fed by air and by a little of the core; glints fall into a slow trace\n// Generated by tools/build_gen.py from the web engine's signal graph. Edit the builder, not this file.\n// Inputs and outputs are listed below. Params ending _t/_k are a target and its one-pole coefficient, sent by the planner.\n// in:  in1 coreL, in2 coreR\n// out: out1 roomL, out2 roomR\n\nHistory rs1(9311);\nHistory rap0(0);\nHistory rap1(0);\nHistory bq3x1(0);\nHistory bq3x2(0);\nHistory bq3y1(0);\nHistory bq3y2(0);\nHistory bq3b0(0);\nHistory bq3b1(0);\nHistory bq3b2(0);\nHistory bq3a1(0);\nHistory bq3a2(0);\nParam sym_t(0.00013333333333333334);\nParam sym_k(0);\nHistory h_sym(0.00013333333333333334);\nParam flick_t(0);\nParam flick_k(0);\nHistory h_flick(0);\nHistory ph4(0);\nHistory ph5(0);\nParam m0_f(220);\nParam m0_t60(4);\nParam m0_og(0.5);\nParam m0_pan(0);\nParam m0_fl(0);\nParam m0_in_t(0);\nParam m0_in_k(0);\nHistory h_m0_in(0);\nParam m0_gl_t(0);\nParam m0_gl_k(0);\nHistory h_m0_gl(0);\nParam m0_go_t(0);\nParam m0_go_k(0);\nHistory h_m0_go(0);\nHistory m0l1(0);\nHistory m0l2(0);\nHistory m0r1(0);\nHistory m0r2(0);\nParam m1_f(220);\nParam m1_t60(4);\nParam m1_og(0.5);\nParam m1_pan(0);\nParam m1_fl(0);\nParam m1_in_t(0);\nParam m1_in_k(0);\nHistory h_m1_in(0);\nParam m1_gl_t(0);\nParam m1_gl_k(0);\nHistory h_m1_gl(0);\nParam m1_go_t(0);\nParam m1_go_k(0);\nHistory h_m1_go(0);\nHistory m1l1(0);\nHistory m1l2(0);\nHistory m1r1(0);\nHistory m1r2(0);\nParam m2_f(220);\nParam m2_t60(4);\nParam m2_og(0.5);\nParam m2_pan(0);\nParam m2_fl(0);\nParam m2_in_t(0);\nParam m2_in_k(0);\nHistory h_m2_in(0);\nParam m2_gl_t(0);\nParam m2_gl_k(0);\nHistory h_m2_gl(0);\nParam m2_go_t(0);\nParam m2_go_k(0);\nHistory h_m2_go(0);\nHistory m2l1(0);\nHistory m2l2(0);\nHistory m2r1(0);\nHistory m2r2(0);\nParam m3_f(220);\nParam m3_t60(4);\nParam m3_og(0.5);\nParam m3_pan(0);\nParam m3_fl(0);\nParam m3_in_t(0);\nParam m3_in_k(0);\nHistory h_m3_in(0);\nParam m3_gl_t(0);\nParam m3_gl_k(0);\nHistory h_m3_gl(0);\nParam m3_go_t(0);\nParam m3_go_k(0);\nHistory h_m3_go(0);\nHistory m3l1(0);\nHistory m3l2(0);\nHistory m3r1(0);\nHistory m3r2(0);\nParam m4_f(220);\nParam m4_t60(4);\nParam m4_og(0.5);\nParam m4_pan(0);\nParam m4_fl(0);\nParam m4_in_t(0);\nParam m4_in_k(0);\nHistory h_m4_in(0);\nParam m4_gl_t(0);\nParam m4_gl_k(0);\nHistory h_m4_gl(0);\nParam m4_go_t(0);\nParam m4_go_k(0);\nHistory h_m4_go(0);\nHistory m4l1(0);\nHistory m4l2(0);\nHistory m4r1(0);\nHistory m4r2(0);\nParam m5_f(220);\nParam m5_t60(4);\nParam m5_og(0.5);\nParam m5_pan(0);\nParam m5_fl(0);\nParam m5_in_t(0);\nParam m5_in_k(0);\nHistory h_m5_in(0);\nParam m5_gl_t(0);\nParam m5_gl_k(0);\nHistory h_m5_gl(0);\nParam m5_go_t(0);\nParam m5_go_k(0);\nHistory h_m5_go(0);\nHistory m5l1(0);\nHistory m5l2(0);\nHistory m5r1(0);\nHistory m5r2(0);\nParam m6_f(220);\nParam m6_t60(4);\nParam m6_og(0.5);\nParam m6_pan(0);\nParam m6_fl(0);\nParam m6_in_t(0);\nParam m6_in_k(0);\nHistory h_m6_in(0);\nParam m6_gl_t(0);\nParam m6_gl_k(0);\nHistory h_m6_gl(0);\nParam m6_go_t(0);\nParam m6_go_k(0);\nHistory h_m6_go(0);\nHistory m6l1(0);\nHistory m6l2(0);\nHistory m6r1(0);\nHistory m6r2(0);\nParam m7_f(220);\nParam m7_t60(4);\nParam m7_og(0.5);\nParam m7_pan(0);\nParam m7_fl(0);\nParam m7_in_t(0);\nParam m7_in_k(0);\nHistory h_m7_in(0);\nParam m7_gl_t(0);\nParam m7_gl_k(0);\nHistory h_m7_gl(0);\nParam m7_go_t(0);\nParam m7_go_k(0);\nHistory h_m7_go(0);\nHistory m7l1(0);\nHistory m7l2(0);\nHistory m7r1(0);\nHistory m7r2(0);\nParam m8_f(220);\nParam m8_t60(4);\nParam m8_og(0.5);\nParam m8_pan(0);\nParam m8_fl(0);\nParam m8_in_t(0);\nParam m8_in_k(0);\nHistory h_m8_in(0);\nParam m8_gl_t(0);\nParam m8_gl_k(0);\nHistory h_m8_gl(0);\nParam m8_go_t(0);\nParam m8_go_k(0);\nHistory h_m8_go(0);\nHistory m8l1(0);\nHistory m8l2(0);\nHistory m8r1(0);\nHistory m8r2(0);\nParam m9_f(220);\nParam m9_t60(4);\nParam m9_og(0.5);\nParam m9_pan(0);\nParam m9_fl(0);\nParam m9_in_t(0);\nParam m9_in_k(0);\nHistory h_m9_in(0);\nParam m9_gl_t(0);\nParam m9_gl_k(0);\nHistory h_m9_gl(0);\nParam m9_go_t(0);\nParam m9_go_k(0);\nHistory h_m9_go(0);\nHistory m9l1(0);\nHistory m9l2(0);\nHistory m9r1(0);\nHistory m9r2(0);\nParam m10_f(220);\nParam m10_t60(4);\nParam m10_og(0.5);\nParam m10_pan(0);\nParam m10_fl(0);\nParam m10_in_t(0);\nParam m10_in_k(0);\nHistory h_m10_in(0);\nParam m10_gl_t(0);\nParam m10_gl_k(0);\nHistory h_m10_gl(0);\nParam m10_go_t(0);\nParam m10_go_k(0);\nHistory h_m10_go(0);\nHistory m10l1(0);\nHistory m10l2(0);\nHistory m10r1(0);\nHistory m10r2(0);\nParam m11_f(220);\nParam m11_t60(4);\nParam m11_og(0.5);\nParam m11_pan(0);\nParam m11_fl(0);\nParam m11_in_t(0);\nParam m11_in_k(0);\nHistory h_m11_in(0);\nParam m11_gl_t(0);\nParam m11_gl_k(0);\nHistory h_m11_gl(0);\nParam m11_go_t(0);\nParam m11_go_k(0);\nHistory h_m11_go(0);\nHistory m11l1(0);\nHistory m11l2(0);\nHistory m11r1(0);\nHistory m11r2(0);\nParam m12_f(220);\nParam m12_t60(4);\nParam m12_og(0.5);\nParam m12_pan(0);\nParam m12_fl(0);\nParam m12_in_t(0);\nParam m12_in_k(0);\nHistory h_m12_in(0);\nParam m12_gl_t(0);\nParam m12_gl_k(0);\nHistory h_m12_gl(0);\nParam m12_go_t(0);\nParam m12_go_k(0);\nHistory h_m12_go(0);\nHistory m12l1(0);\nHistory m12l2(0);\nHistory m12r1(0);\nHistory m12r2(0);\nHistory bq19x1(0);\nHistory bq19x2(0);\nHistory bq19y1(0);\nHistory bq19y2(0);\nHistory bq19b0(0);\nHistory bq19b1(0);\nHistory bq19b2(0);\nHistory bq19a1(0);\nHistory bq19a2(0);\nHistory bq20x1(0);\nHistory bq20x2(0);\nHistory bq20y1(0);\nHistory bq20y2(0);\nHistory bq20b0(0);\nHistory bq20b1(0);\nHistory bq20b2(0);\nHistory bq20a1(0);\nHistory bq20a2(0);\nHistory bq21x1(0);\nHistory bq21x2(0);\nHistory bq21y1(0);\nHistory bq21y2(0);\nHistory bq21b0(0);\nHistory bq21b1(0);\nHistory bq21b2(0);\nHistory bq21a1(0);\nHistory bq21a2(0);\nHistory bq22x1(0);\nHistory bq22x2(0);\nHistory bq22y1(0);\nHistory bq22y2(0);\nHistory bq22b0(0);\nHistory bq22b1(0);\nHistory bq22b2(0);\nHistory bq22a1(0);\nHistory bq22a2(0);\nDelay trl(480000);\nDelay trr(480000);\nDelay tsl(480000);\nDelay tsr(480000);\nParam rout_t(1);\nParam rout_k(0);\nHistory h_rout(1);\nHistory inited(0);\n\nif (inited == 0) {\n  w0 = twopi * clamp(90, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (1) / 20)); a0 = 1 + al;\n  bq3b0 = ((1 + cw) / 2) / a0; bq3b1 = (-(1 + cw)) / a0; bq3b2 = ((1 + cw) / 2) / a0; bq3a1 = (-2 * cw) / a0; bq3a2 = (1 - al) / a0;\n  w0 = twopi * clamp(300, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (1) / 20)); a0 = 1 + al;\n  bq19b0 = ((1 + cw) / 2) / a0; bq19b1 = (-(1 + cw)) / a0; bq19b2 = ((1 + cw) / 2) / a0; bq19a1 = (-2 * cw) / a0; bq19a2 = (1 - al) / a0;\n  w0 = twopi * clamp(300, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (1) / 20)); a0 = 1 + al;\n  bq20b0 = ((1 + cw) / 2) / a0; bq20b1 = (-(1 + cw)) / a0; bq20b2 = ((1 + cw) / 2) / a0; bq20a1 = (-2 * cw) / a0; bq20a2 = (1 - al) / a0;\n  w0 = twopi * clamp(2200, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.4) / 20)); a0 = 1 + al;\n  bq21b0 = ((1 - cw) / 2) / a0; bq21b1 = (1 - cw) / a0; bq21b2 = ((1 - cw) / 2) / a0; bq21a1 = (-2 * cw) / a0; bq21a2 = (1 - al) / a0;\n  w0 = twopi * clamp(2200, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.4) / 20)); a0 = 1 + al;\n  bq22b0 = ((1 - cw) / 2) / a0; bq22b1 = (1 - cw) / a0; bq22b2 = ((1 - cw) / 2) / a0; bq22a1 = (-2 * cw) / a0; bq22a2 = (1 - al) / a0;\n  inited = 1;\n}\n\nrs1n = (rs1 * 16807) % 2147483647; rs1 = rs1n; w2 = rs1n / 1073741823.5 - 1;\nrap0v = 0.997 * rap0 + 0.003 * w2; rap1v = 0.9 * rap1 + 0.1 * w2; rap0 = rap0v; rap1 = rap1v; airraw = (w2 * 0.5 + rap1v * 1.1 + rap0v * 3) * 0.35;\nbq3y = bq3b0 * (airraw) + bq3b1 * bq3x1 + bq3b2 * bq3x2 - bq3a1 * bq3y1 - bq3a2 * bq3y2;\nbq3x2 = bq3x1; bq3x1 = airraw; bq3y2 = bq3y1; bq3y1 = bq3y;\nair = bq3y;\nsym = sym_t + (h_sym - sym_t) * sym_k; h_sym = sym;\nflick = flick_t + (h_flick - flick_t) * flick_k; h_flick = flick;\nph4 = wrap(ph4 + (0.31) / samplerate, 0, 1);\nph5 = wrap(ph5 + (0.53) / samplerate, 0, 1);\nflk = (sin(twopi * ph4) + sin(twopi * ph5)) * flick;\nsyl = in1 * sym; syr = in2 * sym;\nbusl = 0; busr = 0; gbl = 0; gbr = 0;\nm0_in = m0_in_t + (h_m0_in - m0_in_t) * m0_in_k; h_m0_in = m0_in;\nm0_gl = m0_gl_t + (h_m0_gl - m0_gl_t) * m0_gl_k; h_m0_gl = m0_gl;\nm0_go = m0_go_t + (h_m0_go - m0_go_t) * m0_go_k; h_m0_go = m0_go;\nmr0 = exp(-6.9078 / (m0_t60 * samplerate)); mw0 = twopi * m0_f / samplerate; mb0 = (1 - mr0) * sqrt(1 - 2 * mr0 * cos(2 * mw0) + mr0 * mr0); mc0 = 2 * mr0 * cos(mw0); md0 = mr0 * mr0;\nmil0 = (air + syl) * m0_in + air * m0_gl; mir0 = (air + syr) * m0_in + air * m0_gl;\nmyl0 = mb0 * mil0 + mc0 * m0l1 - md0 * m0l2; m0l2 = m0l1; m0l1 = myl0;\nmyr0 = mb0 * mir0 + mc0 * m0r1 - md0 * m0r2; m0r2 = m0r1; m0r1 = myr0;\nmog0 = m0_og + m0_fl * flk;\nps6x = 0; ps6l = 0; ps6r = 0;\nif (m0_pan <= 0) { ps6x = m0_pan + 1; ps6l = (myl0 * mog0) + (myr0 * mog0) * cos(ps6x * halfpi); ps6r = (myr0 * mog0) * sin(ps6x * halfpi); } else { ps6x = m0_pan; ps6l = (myl0 * mog0) * cos(ps6x * halfpi); ps6r = (myr0 * mog0) + (myl0 * mog0) * sin(ps6x * halfpi); }\nbusl = busl + ps6l; busr = busr + ps6r; gbl = gbl + myl0 * m0_go; gbr = gbr + myr0 * m0_go;\nm1_in = m1_in_t + (h_m1_in - m1_in_t) * m1_in_k; h_m1_in = m1_in;\nm1_gl = m1_gl_t + (h_m1_gl - m1_gl_t) * m1_gl_k; h_m1_gl = m1_gl;\nm1_go = m1_go_t + (h_m1_go - m1_go_t) * m1_go_k; h_m1_go = m1_go;\nmr1 = exp(-6.9078 / (m1_t60 * samplerate)); mw1 = twopi * m1_f / samplerate; mb1 = (1 - mr1) * sqrt(1 - 2 * mr1 * cos(2 * mw1) + mr1 * mr1); mc1 = 2 * mr1 * cos(mw1); md1 = mr1 * mr1;\nmil1 = (air + syl) * m1_in + air * m1_gl; mir1 = (air + syr) * m1_in + air * m1_gl;\nmyl1 = mb1 * mil1 + mc1 * m1l1 - md1 * m1l2; m1l2 = m1l1; m1l1 = myl1;\nmyr1 = mb1 * mir1 + mc1 * m1r1 - md1 * m1r2; m1r2 = m1r1; m1r1 = myr1;\nmog1 = m1_og + m1_fl * flk;\nps7x = 0; ps7l = 0; ps7r = 0;\nif (m1_pan <= 0) { ps7x = m1_pan + 1; ps7l = (myl1 * mog1) + (myr1 * mog1) * cos(ps7x * halfpi); ps7r = (myr1 * mog1) * sin(ps7x * halfpi); } else { ps7x = m1_pan; ps7l = (myl1 * mog1) * cos(ps7x * halfpi); ps7r = (myr1 * mog1) + (myl1 * mog1) * sin(ps7x * halfpi); }\nbusl = busl + ps7l; busr = busr + ps7r; gbl = gbl + myl1 * m1_go; gbr = gbr + myr1 * m1_go;\nm2_in = m2_in_t + (h_m2_in - m2_in_t) * m2_in_k; h_m2_in = m2_in;\nm2_gl = m2_gl_t + (h_m2_gl - m2_gl_t) * m2_gl_k; h_m2_gl = m2_gl;\nm2_go = m2_go_t + (h_m2_go - m2_go_t) * m2_go_k; h_m2_go = m2_go;\nmr2 = exp(-6.9078 / (m2_t60 * samplerate)); mw2 = twopi * m2_f / samplerate; mb2 = (1 - mr2) * sqrt(1 - 2 * mr2 * cos(2 * mw2) + mr2 * mr2); mc2 = 2 * mr2 * cos(mw2); md2 = mr2 * mr2;\nmil2 = (air + syl) * m2_in + air * m2_gl; mir2 = (air + syr) * m2_in + air * m2_gl;\nmyl2 = mb2 * mil2 + mc2 * m2l1 - md2 * m2l2; m2l2 = m2l1; m2l1 = myl2;\nmyr2 = mb2 * mir2 + mc2 * m2r1 - md2 * m2r2; m2r2 = m2r1; m2r1 = myr2;\nmog2 = m2_og + m2_fl * flk;\nps8x = 0; ps8l = 0; ps8r = 0;\nif (m2_pan <= 0) { ps8x = m2_pan + 1; ps8l = (myl2 * mog2) + (myr2 * mog2) * cos(ps8x * halfpi); ps8r = (myr2 * mog2) * sin(ps8x * halfpi); } else { ps8x = m2_pan; ps8l = (myl2 * mog2) * cos(ps8x * halfpi); ps8r = (myr2 * mog2) + (myl2 * mog2) * sin(ps8x * halfpi); }\nbusl = busl + ps8l; busr = busr + ps8r; gbl = gbl + myl2 * m2_go; gbr = gbr + myr2 * m2_go;\nm3_in = m3_in_t + (h_m3_in - m3_in_t) * m3_in_k; h_m3_in = m3_in;\nm3_gl = m3_gl_t + (h_m3_gl - m3_gl_t) * m3_gl_k; h_m3_gl = m3_gl;\nm3_go = m3_go_t + (h_m3_go - m3_go_t) * m3_go_k; h_m3_go = m3_go;\nmr3 = exp(-6.9078 / (m3_t60 * samplerate)); mw3 = twopi * m3_f / samplerate; mb3 = (1 - mr3) * sqrt(1 - 2 * mr3 * cos(2 * mw3) + mr3 * mr3); mc3 = 2 * mr3 * cos(mw3); md3 = mr3 * mr3;\nmil3 = (air + syl) * m3_in + air * m3_gl; mir3 = (air + syr) * m3_in + air * m3_gl;\nmyl3 = mb3 * mil3 + mc3 * m3l1 - md3 * m3l2; m3l2 = m3l1; m3l1 = myl3;\nmyr3 = mb3 * mir3 + mc3 * m3r1 - md3 * m3r2; m3r2 = m3r1; m3r1 = myr3;\nmog3 = m3_og + m3_fl * flk;\nps9x = 0; ps9l = 0; ps9r = 0;\nif (m3_pan <= 0) { ps9x = m3_pan + 1; ps9l = (myl3 * mog3) + (myr3 * mog3) * cos(ps9x * halfpi); ps9r = (myr3 * mog3) * sin(ps9x * halfpi); } else { ps9x = m3_pan; ps9l = (myl3 * mog3) * cos(ps9x * halfpi); ps9r = (myr3 * mog3) + (myl3 * mog3) * sin(ps9x * halfpi); }\nbusl = busl + ps9l; busr = busr + ps9r; gbl = gbl + myl3 * m3_go; gbr = gbr + myr3 * m3_go;\nm4_in = m4_in_t + (h_m4_in - m4_in_t) * m4_in_k; h_m4_in = m4_in;\nm4_gl = m4_gl_t + (h_m4_gl - m4_gl_t) * m4_gl_k; h_m4_gl = m4_gl;\nm4_go = m4_go_t + (h_m4_go - m4_go_t) * m4_go_k; h_m4_go = m4_go;\nmr4 = exp(-6.9078 / (m4_t60 * samplerate)); mw4 = twopi * m4_f / samplerate; mb4 = (1 - mr4) * sqrt(1 - 2 * mr4 * cos(2 * mw4) + mr4 * mr4); mc4 = 2 * mr4 * cos(mw4); md4 = mr4 * mr4;\nmil4 = (air + syl) * m4_in + air * m4_gl; mir4 = (air + syr) * m4_in + air * m4_gl;\nmyl4 = mb4 * mil4 + mc4 * m4l1 - md4 * m4l2; m4l2 = m4l1; m4l1 = myl4;\nmyr4 = mb4 * mir4 + mc4 * m4r1 - md4 * m4r2; m4r2 = m4r1; m4r1 = myr4;\nmog4 = m4_og + m4_fl * flk;\nps10x = 0; ps10l = 0; ps10r = 0;\nif (m4_pan <= 0) { ps10x = m4_pan + 1; ps10l = (myl4 * mog4) + (myr4 * mog4) * cos(ps10x * halfpi); ps10r = (myr4 * mog4) * sin(ps10x * halfpi); } else { ps10x = m4_pan; ps10l = (myl4 * mog4) * cos(ps10x * halfpi); ps10r = (myr4 * mog4) + (myl4 * mog4) * sin(ps10x * halfpi); }\nbusl = busl + ps10l; busr = busr + ps10r; gbl = gbl + myl4 * m4_go; gbr = gbr + myr4 * m4_go;\nm5_in = m5_in_t + (h_m5_in - m5_in_t) * m5_in_k; h_m5_in = m5_in;\nm5_gl = m5_gl_t + (h_m5_gl - m5_gl_t) * m5_gl_k; h_m5_gl = m5_gl;\nm5_go = m5_go_t + (h_m5_go - m5_go_t) * m5_go_k; h_m5_go = m5_go;\nmr5 = exp(-6.9078 / (m5_t60 * samplerate)); mw5 = twopi * m5_f / samplerate; mb5 = (1 - mr5) * sqrt(1 - 2 * mr5 * cos(2 * mw5) + mr5 * mr5); mc5 = 2 * mr5 * cos(mw5); md5 = mr5 * mr5;\nmil5 = (air + syl) * m5_in + air * m5_gl; mir5 = (air + syr) * m5_in + air * m5_gl;\nmyl5 = mb5 * mil5 + mc5 * m5l1 - md5 * m5l2; m5l2 = m5l1; m5l1 = myl5;\nmyr5 = mb5 * mir5 + mc5 * m5r1 - md5 * m5r2; m5r2 = m5r1; m5r1 = myr5;\nmog5 = m5_og + m5_fl * flk;\nps11x = 0; ps11l = 0; ps11r = 0;\nif (m5_pan <= 0) { ps11x = m5_pan + 1; ps11l = (myl5 * mog5) + (myr5 * mog5) * cos(ps11x * halfpi); ps11r = (myr5 * mog5) * sin(ps11x * halfpi); } else { ps11x = m5_pan; ps11l = (myl5 * mog5) * cos(ps11x * halfpi); ps11r = (myr5 * mog5) + (myl5 * mog5) * sin(ps11x * halfpi); }\nbusl = busl + ps11l; busr = busr + ps11r; gbl = gbl + myl5 * m5_go; gbr = gbr + myr5 * m5_go;\nm6_in = m6_in_t + (h_m6_in - m6_in_t) * m6_in_k; h_m6_in = m6_in;\nm6_gl = m6_gl_t + (h_m6_gl - m6_gl_t) * m6_gl_k; h_m6_gl = m6_gl;\nm6_go = m6_go_t + (h_m6_go - m6_go_t) * m6_go_k; h_m6_go = m6_go;\nmr6 = exp(-6.9078 / (m6_t60 * samplerate)); mw6 = twopi * m6_f / samplerate; mb6 = (1 - mr6) * sqrt(1 - 2 * mr6 * cos(2 * mw6) + mr6 * mr6); mc6 = 2 * mr6 * cos(mw6); md6 = mr6 * mr6;\nmil6 = (air + syl) * m6_in + air * m6_gl; mir6 = (air + syr) * m6_in + air * m6_gl;\nmyl6 = mb6 * mil6 + mc6 * m6l1 - md6 * m6l2; m6l2 = m6l1; m6l1 = myl6;\nmyr6 = mb6 * mir6 + mc6 * m6r1 - md6 * m6r2; m6r2 = m6r1; m6r1 = myr6;\nmog6 = m6_og + m6_fl * flk;\nps12x = 0; ps12l = 0; ps12r = 0;\nif (m6_pan <= 0) { ps12x = m6_pan + 1; ps12l = (myl6 * mog6) + (myr6 * mog6) * cos(ps12x * halfpi); ps12r = (myr6 * mog6) * sin(ps12x * halfpi); } else { ps12x = m6_pan; ps12l = (myl6 * mog6) * cos(ps12x * halfpi); ps12r = (myr6 * mog6) + (myl6 * mog6) * sin(ps12x * halfpi); }\nbusl = busl + ps12l; busr = busr + ps12r; gbl = gbl + myl6 * m6_go; gbr = gbr + myr6 * m6_go;\nm7_in = m7_in_t + (h_m7_in - m7_in_t) * m7_in_k; h_m7_in = m7_in;\nm7_gl = m7_gl_t + (h_m7_gl - m7_gl_t) * m7_gl_k; h_m7_gl = m7_gl;\nm7_go = m7_go_t + (h_m7_go - m7_go_t) * m7_go_k; h_m7_go = m7_go;\nmr7 = exp(-6.9078 / (m7_t60 * samplerate)); mw7 = twopi * m7_f / samplerate; mb7 = (1 - mr7) * sqrt(1 - 2 * mr7 * cos(2 * mw7) + mr7 * mr7); mc7 = 2 * mr7 * cos(mw7); md7 = mr7 * mr7;\nmil7 = (air + syl) * m7_in + air * m7_gl; mir7 = (air + syr) * m7_in + air * m7_gl;\nmyl7 = mb7 * mil7 + mc7 * m7l1 - md7 * m7l2; m7l2 = m7l1; m7l1 = myl7;\nmyr7 = mb7 * mir7 + mc7 * m7r1 - md7 * m7r2; m7r2 = m7r1; m7r1 = myr7;\nmog7 = m7_og + m7_fl * flk;\nps13x = 0; ps13l = 0; ps13r = 0;\nif (m7_pan <= 0) { ps13x = m7_pan + 1; ps13l = (myl7 * mog7) + (myr7 * mog7) * cos(ps13x * halfpi); ps13r = (myr7 * mog7) * sin(ps13x * halfpi); } else { ps13x = m7_pan; ps13l = (myl7 * mog7) * cos(ps13x * halfpi); ps13r = (myr7 * mog7) + (myl7 * mog7) * sin(ps13x * halfpi); }\nbusl = busl + ps13l; busr = busr + ps13r; gbl = gbl + myl7 * m7_go; gbr = gbr + myr7 * m7_go;\nm8_in = m8_in_t + (h_m8_in - m8_in_t) * m8_in_k; h_m8_in = m8_in;\nm8_gl = m8_gl_t + (h_m8_gl - m8_gl_t) * m8_gl_k; h_m8_gl = m8_gl;\nm8_go = m8_go_t + (h_m8_go - m8_go_t) * m8_go_k; h_m8_go = m8_go;\nmr8 = exp(-6.9078 / (m8_t60 * samplerate)); mw8 = twopi * m8_f / samplerate; mb8 = (1 - mr8) * sqrt(1 - 2 * mr8 * cos(2 * mw8) + mr8 * mr8); mc8 = 2 * mr8 * cos(mw8); md8 = mr8 * mr8;\nmil8 = (air + syl) * m8_in + air * m8_gl; mir8 = (air + syr) * m8_in + air * m8_gl;\nmyl8 = mb8 * mil8 + mc8 * m8l1 - md8 * m8l2; m8l2 = m8l1; m8l1 = myl8;\nmyr8 = mb8 * mir8 + mc8 * m8r1 - md8 * m8r2; m8r2 = m8r1; m8r1 = myr8;\nmog8 = m8_og + m8_fl * flk;\nps14x = 0; ps14l = 0; ps14r = 0;\nif (m8_pan <= 0) { ps14x = m8_pan + 1; ps14l = (myl8 * mog8) + (myr8 * mog8) * cos(ps14x * halfpi); ps14r = (myr8 * mog8) * sin(ps14x * halfpi); } else { ps14x = m8_pan; ps14l = (myl8 * mog8) * cos(ps14x * halfpi); ps14r = (myr8 * mog8) + (myl8 * mog8) * sin(ps14x * halfpi); }\nbusl = busl + ps14l; busr = busr + ps14r; gbl = gbl + myl8 * m8_go; gbr = gbr + myr8 * m8_go;\nm9_in = m9_in_t + (h_m9_in - m9_in_t) * m9_in_k; h_m9_in = m9_in;\nm9_gl = m9_gl_t + (h_m9_gl - m9_gl_t) * m9_gl_k; h_m9_gl = m9_gl;\nm9_go = m9_go_t + (h_m9_go - m9_go_t) * m9_go_k; h_m9_go = m9_go;\nmr9 = exp(-6.9078 / (m9_t60 * samplerate)); mw9 = twopi * m9_f / samplerate; mb9 = (1 - mr9) * sqrt(1 - 2 * mr9 * cos(2 * mw9) + mr9 * mr9); mc9 = 2 * mr9 * cos(mw9); md9 = mr9 * mr9;\nmil9 = (air + syl) * m9_in + air * m9_gl; mir9 = (air + syr) * m9_in + air * m9_gl;\nmyl9 = mb9 * mil9 + mc9 * m9l1 - md9 * m9l2; m9l2 = m9l1; m9l1 = myl9;\nmyr9 = mb9 * mir9 + mc9 * m9r1 - md9 * m9r2; m9r2 = m9r1; m9r1 = myr9;\nmog9 = m9_og + m9_fl * flk;\nps15x = 0; ps15l = 0; ps15r = 0;\nif (m9_pan <= 0) { ps15x = m9_pan + 1; ps15l = (myl9 * mog9) + (myr9 * mog9) * cos(ps15x * halfpi); ps15r = (myr9 * mog9) * sin(ps15x * halfpi); } else { ps15x = m9_pan; ps15l = (myl9 * mog9) * cos(ps15x * halfpi); ps15r = (myr9 * mog9) + (myl9 * mog9) * sin(ps15x * halfpi); }\nbusl = busl + ps15l; busr = busr + ps15r; gbl = gbl + myl9 * m9_go; gbr = gbr + myr9 * m9_go;\nm10_in = m10_in_t + (h_m10_in - m10_in_t) * m10_in_k; h_m10_in = m10_in;\nm10_gl = m10_gl_t + (h_m10_gl - m10_gl_t) * m10_gl_k; h_m10_gl = m10_gl;\nm10_go = m10_go_t + (h_m10_go - m10_go_t) * m10_go_k; h_m10_go = m10_go;\nmr10 = exp(-6.9078 / (m10_t60 * samplerate)); mw10 = twopi * m10_f / samplerate; mb10 = (1 - mr10) * sqrt(1 - 2 * mr10 * cos(2 * mw10) + mr10 * mr10); mc10 = 2 * mr10 * cos(mw10); md10 = mr10 * mr10;\nmil10 = (air + syl) * m10_in + air * m10_gl; mir10 = (air + syr) * m10_in + air * m10_gl;\nmyl10 = mb10 * mil10 + mc10 * m10l1 - md10 * m10l2; m10l2 = m10l1; m10l1 = myl10;\nmyr10 = mb10 * mir10 + mc10 * m10r1 - md10 * m10r2; m10r2 = m10r1; m10r1 = myr10;\nmog10 = m10_og + m10_fl * flk;\nps16x = 0; ps16l = 0; ps16r = 0;\nif (m10_pan <= 0) { ps16x = m10_pan + 1; ps16l = (myl10 * mog10) + (myr10 * mog10) * cos(ps16x * halfpi); ps16r = (myr10 * mog10) * sin(ps16x * halfpi); } else { ps16x = m10_pan; ps16l = (myl10 * mog10) * cos(ps16x * halfpi); ps16r = (myr10 * mog10) + (myl10 * mog10) * sin(ps16x * halfpi); }\nbusl = busl + ps16l; busr = busr + ps16r; gbl = gbl + myl10 * m10_go; gbr = gbr + myr10 * m10_go;\nm11_in = m11_in_t + (h_m11_in - m11_in_t) * m11_in_k; h_m11_in = m11_in;\nm11_gl = m11_gl_t + (h_m11_gl - m11_gl_t) * m11_gl_k; h_m11_gl = m11_gl;\nm11_go = m11_go_t + (h_m11_go - m11_go_t) * m11_go_k; h_m11_go = m11_go;\nmr11 = exp(-6.9078 / (m11_t60 * samplerate)); mw11 = twopi * m11_f / samplerate; mb11 = (1 - mr11) * sqrt(1 - 2 * mr11 * cos(2 * mw11) + mr11 * mr11); mc11 = 2 * mr11 * cos(mw11); md11 = mr11 * mr11;\nmil11 = (air + syl) * m11_in + air * m11_gl; mir11 = (air + syr) * m11_in + air * m11_gl;\nmyl11 = mb11 * mil11 + mc11 * m11l1 - md11 * m11l2; m11l2 = m11l1; m11l1 = myl11;\nmyr11 = mb11 * mir11 + mc11 * m11r1 - md11 * m11r2; m11r2 = m11r1; m11r1 = myr11;\nmog11 = m11_og + m11_fl * flk;\nps17x = 0; ps17l = 0; ps17r = 0;\nif (m11_pan <= 0) { ps17x = m11_pan + 1; ps17l = (myl11 * mog11) + (myr11 * mog11) * cos(ps17x * halfpi); ps17r = (myr11 * mog11) * sin(ps17x * halfpi); } else { ps17x = m11_pan; ps17l = (myl11 * mog11) * cos(ps17x * halfpi); ps17r = (myr11 * mog11) + (myl11 * mog11) * sin(ps17x * halfpi); }\nbusl = busl + ps17l; busr = busr + ps17r; gbl = gbl + myl11 * m11_go; gbr = gbr + myr11 * m11_go;\nm12_in = m12_in_t + (h_m12_in - m12_in_t) * m12_in_k; h_m12_in = m12_in;\nm12_gl = m12_gl_t + (h_m12_gl - m12_gl_t) * m12_gl_k; h_m12_gl = m12_gl;\nm12_go = m12_go_t + (h_m12_go - m12_go_t) * m12_go_k; h_m12_go = m12_go;\nmr12 = exp(-6.9078 / (m12_t60 * samplerate)); mw12 = twopi * m12_f / samplerate; mb12 = (1 - mr12) * sqrt(1 - 2 * mr12 * cos(2 * mw12) + mr12 * mr12); mc12 = 2 * mr12 * cos(mw12); md12 = mr12 * mr12;\nmil12 = (air + syl) * m12_in + air * m12_gl; mir12 = (air + syr) * m12_in + air * m12_gl;\nmyl12 = mb12 * mil12 + mc12 * m12l1 - md12 * m12l2; m12l2 = m12l1; m12l1 = myl12;\nmyr12 = mb12 * mir12 + mc12 * m12r1 - md12 * m12r2; m12r2 = m12r1; m12r1 = myr12;\nmog12 = m12_og + m12_fl * flk;\nps18x = 0; ps18l = 0; ps18r = 0;\nif (m12_pan <= 0) { ps18x = m12_pan + 1; ps18l = (myl12 * mog12) + (myr12 * mog12) * cos(ps18x * halfpi); ps18r = (myr12 * mog12) * sin(ps18x * halfpi); } else { ps18x = m12_pan; ps18l = (myl12 * mog12) * cos(ps18x * halfpi); ps18r = (myr12 * mog12) + (myl12 * mog12) * sin(ps18x * halfpi); }\nbusl = busl + ps18l; busr = busr + ps18r; gbl = gbl + myl12 * m12_go; gbr = gbr + myr12 * m12_go;\nbq19y = bq19b0 * (gbl * 0.35) + bq19b1 * bq19x1 + bq19b2 * bq19x2 - bq19a1 * bq19y1 - bq19a2 * bq19y2;\nbq19x2 = bq19x1; bq19x1 = gbl * 0.35; bq19y2 = bq19y1; bq19y1 = bq19y;\nbq20y = bq20b0 * (gbr * 0.35) + bq20b1 * bq20x1 + bq20b2 * bq20x2 - bq20a1 * bq20y1 - bq20a2 * bq20y2;\nbq20x2 = bq20x1; bq20x1 = gbr * 0.35; bq20y2 = bq20y1; bq20y1 = bq20y;\nbq21y = bq21b0 * (bq19y) + bq21b1 * bq21x1 + bq21b2 * bq21x2 - bq21a1 * bq21y1 - bq21a2 * bq21y2;\nbq21x2 = bq21x1; bq21x1 = bq19y; bq21y2 = bq21y1; bq21y1 = bq21y;\nbq22y = bq22b0 * (bq20y) + bq22b1 * bq22x1 + bq22b2 * bq22x2 - bq22a1 * bq22y1 - bq22a2 * bq22y2;\nbq22x2 = bq22x1; bq22x1 = bq20y; bq22y2 = bq22y1; bq22y1 = bq22y;\ndlo_l = trl.read(1.7 * samplerate); dlo_r = trr.read(1.7 * samplerate); dro_l = tsl.read(2.55 * samplerate); dro_r = tsr.read(2.55 * samplerate);\ntrl.write(bq21y + 0.4 * dro_l); trr.write(bq22y + 0.4 * dro_r); tsl.write(dlo_l); tsr.write(dlo_r);\nps23x = 0; ps23l = 0; ps23r = 0;\nif (-0.65 <= 0) { ps23x = -0.65 + 1; ps23l = (dlo_l) + (dlo_r) * cos(ps23x * halfpi); ps23r = (dlo_r) * sin(ps23x * halfpi); } else { ps23x = -0.65; ps23l = (dlo_l) * cos(ps23x * halfpi); ps23r = (dlo_r) + (dlo_l) * sin(ps23x * halfpi); }\nps24x = 0; ps24l = 0; ps24r = 0;\nif (0.65 <= 0) { ps24x = 0.65 + 1; ps24l = (dro_l) + (dro_r) * cos(ps24x * halfpi); ps24r = (dro_r) * sin(ps24x * halfpi); } else { ps24x = 0.65; ps24l = (dro_l) * cos(ps24x * halfpi); ps24r = (dro_r) + (dro_l) * sin(ps24x * halfpi); }\nrout = rout_t + (h_rout - rout_t) * rout_k; h_rout = rout;\nout1 = (busl * 0.75 + 0.5 * (ps23l + ps24l)) * rout; out2 = (busr * 0.75 + 0.5 * (ps23r + ps24r)) * rout;\n",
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
     "id": "obj-55",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      30,
      536,
      280,
      46
     ],
     "text": "om.room — the instrument: modes on A's natural series; walls move, glints with a cause; a little of the core rings it.",
     "fontsize": 9
    }
   },
   {
    "box": {
     "id": "obj-56",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      330,
      420,
      220,
      22
     ],
     "outlettype": [
      "signal",
      "signal"
     ],
     "text": "gen~ @title om.texture",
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
         "numinlets": 0,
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
         "code": "// om.texture.genexpr — unison drift on the carrier, an air bed tuned to the day chord, the answering voice\n// Generated by tools/build_gen.py from the web engine's signal graph. Edit the builder, not this file.\n// Inputs and outputs are listed below. Params ending _t/_k are a target and its one-pole coefficient, sent by the planner.\n// in:  none\n// out: out1 texL, out2 texR\n\nParam u0_f_t(110);\nParam u0_f_k(0);\nHistory h_u0_f(110);\nParam u0_drift_t(0.5);\nParam u0_drift_k(0);\nHistory h_u0_drift(0.5);\nParam u0_det_t(0);\nParam u0_det_k(0);\nHistory h_u0_det(0);\nParam u0_g_t(0.15);\nParam u0_g_k(0);\nHistory h_u0_g(0.15);\nHistory ph1(0);\nHistory ph2(0);\nParam u1_f_t(110);\nParam u1_f_k(0);\nHistory h_u1_f(110);\nParam u1_drift_t(0.5);\nParam u1_drift_k(0);\nHistory h_u1_drift(0.5);\nParam u1_det_t(0);\nParam u1_det_k(0);\nHistory h_u1_det(0);\nParam u1_g_t(0.15);\nParam u1_g_k(0);\nHistory h_u1_g(0.15);\nHistory ph4(0);\nHistory ph5(0);\nHistory rs7(5501);\nHistory tap0(0);\nHistory tap1(0);\nParam air_t(0.03);\nParam air_k(0);\nHistory h_air(0.03);\nParam a0_f_t(880);\nParam a0_f_k(0);\nHistory h_a0_f(880);\nHistory bq9x1(0);\nHistory bq9x2(0);\nHistory bq9y1(0);\nHistory bq9y2(0);\nParam a1_f_t(880);\nParam a1_f_k(0);\nHistory h_a1_f(880);\nHistory bq11x1(0);\nHistory bq11x2(0);\nHistory bq11y1(0);\nHistory bq11y2(0);\nParam a2_f_t(880);\nParam a2_f_k(0);\nHistory h_a2_f(880);\nHistory bq13x1(0);\nHistory bq13x2(0);\nHistory bq13y1(0);\nHistory bq13y2(0);\nHistory bq15x1(0);\nHistory bq15x2(0);\nHistory bq15y1(0);\nHistory bq15y2(0);\nHistory bq15b0(0);\nHistory bq15b1(0);\nHistory bq15b2(0);\nHistory bq15a1(0);\nHistory bq15a2(0);\nHistory bq16x1(0);\nHistory bq16x2(0);\nHistory bq16y1(0);\nHistory bq16y2(0);\nHistory bq16b0(0);\nHistory bq16b1(0);\nHistory bq16b2(0);\nHistory bq16a1(0);\nHistory bq16a2(0);\nParam ans_f_t(300);\nParam ans_f_k(0);\nHistory h_ans_f(300);\nParam ans_lp_t(660);\nParam ans_lp_k(0);\nHistory h_ans_lp(660);\nParam ans_env_t(0);\nParam ans_env_k(0);\nHistory h_ans_env(0);\nHistory anp(0);\nHistory bq17x1(0);\nHistory bq17x2(0);\nHistory bq17y1(0);\nHistory bq17y2(0);\nHistory inited(0);\n\nif (inited == 0) {\n  w0 = twopi * clamp(180, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (1) / 20)); a0 = 1 + al;\n  bq15b0 = ((1 + cw) / 2) / a0; bq15b1 = (-(1 + cw)) / a0; bq15b2 = ((1 + cw) / 2) / a0; bq15a1 = (-2 * cw) / a0; bq15a2 = (1 - al) / a0;\n  w0 = twopi * clamp(180, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (1) / 20)); a0 = 1 + al;\n  bq16b0 = ((1 + cw) / 2) / a0; bq16b1 = (-(1 + cw)) / a0; bq16b2 = ((1 + cw) / 2) / a0; bq16a1 = (-2 * cw) / a0; bq16a2 = (1 - al) / a0;\n  inited = 1;\n}\n\ntl = 0; tr = 0;\nu0_f = u0_f_t + (h_u0_f - u0_f_t) * u0_f_k; h_u0_f = u0_f;\nu0_drift = u0_drift_t + (h_u0_drift - u0_drift_t) * u0_drift_k; h_u0_drift = u0_drift;\nu0_det = u0_det_t + (h_u0_det - u0_det_t) * u0_det_k; h_u0_det = u0_det;\nu0_g = u0_g_t + (h_u0_g - u0_g_t) * u0_g_k; h_u0_g = u0_g;\nph1 = wrap(ph1 + (0.011) / samplerate, 0, 1);\nph2 = wrap(ph2 + (u0_f + u0_det + u0_drift * sin(twopi * ph1)) / samplerate, 0, 1);\npn3x = (-0.45 + 1) * 0.5; pn3l = (sin(twopi * ph2) * u0_g) * cos(pn3x * halfpi); pn3r = (sin(twopi * ph2) * u0_g) * sin(pn3x * halfpi);\ntl = tl + pn3l; tr = tr + pn3r;\nu1_f = u1_f_t + (h_u1_f - u1_f_t) * u1_f_k; h_u1_f = u1_f;\nu1_drift = u1_drift_t + (h_u1_drift - u1_drift_t) * u1_drift_k; h_u1_drift = u1_drift;\nu1_det = u1_det_t + (h_u1_det - u1_det_t) * u1_det_k; h_u1_det = u1_det;\nu1_g = u1_g_t + (h_u1_g - u1_g_t) * u1_g_k; h_u1_g = u1_g;\nph4 = wrap(ph4 + (0.018) / samplerate, 0, 1);\nph5 = wrap(ph5 + (u1_f + u1_det + u1_drift * sin(twopi * ph4)) / samplerate, 0, 1);\npn6x = (0.45 + 1) * 0.5; pn6l = (sin(twopi * ph5) * u1_g) * cos(pn6x * halfpi); pn6r = (sin(twopi * ph5) * u1_g) * sin(pn6x * halfpi);\ntl = tl + pn6l; tr = tr + pn6r;\nrs7n = (rs7 * 16807) % 2147483647; rs7 = rs7n; w8 = rs7n / 1073741823.5 - 1;\ntap0v = 0.997 * tap0 + 0.003 * w8; tap1v = 0.95 * tap1 + 0.05 * w8; tap0 = tap0v; tap1 = tap1v; anz = (w8 * 0.35 + tap1v * 1.2 + tap0v * 6) * 0.3;\nair = air_t + (h_air - air_t) * air_k; h_air = air;\nabl = 0; abr = 0;\na0_f = a0_f_t + (h_a0_f - a0_f_t) * a0_f_k; h_a0_f = a0_f;\nw0 = twopi * clamp(a0_f, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (9)); a0 = 1 + al;\nbq9b0 = (al) / a0; bq9b1 = (0) / a0; bq9b2 = (-al) / a0; bq9a1 = (-2 * cw) / a0; bq9a2 = (1 - al) / a0;\nbq9y = bq9b0 * (anz) + bq9b1 * bq9x1 + bq9b2 * bq9x2 - bq9a1 * bq9y1 - bq9a2 * bq9y2;\nbq9x2 = bq9x1; bq9x1 = anz; bq9y2 = bq9y1; bq9y1 = bq9y;\npn10x = (-0.5 + 1) * 0.5; pn10l = (bq9y) * cos(pn10x * halfpi); pn10r = (bq9y) * sin(pn10x * halfpi);\nabl = abl + pn10l; abr = abr + pn10r;\na1_f = a1_f_t + (h_a1_f - a1_f_t) * a1_f_k; h_a1_f = a1_f;\nw0 = twopi * clamp(a1_f, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (9)); a0 = 1 + al;\nbq11b0 = (al) / a0; bq11b1 = (0) / a0; bq11b2 = (-al) / a0; bq11a1 = (-2 * cw) / a0; bq11a2 = (1 - al) / a0;\nbq11y = bq11b0 * (anz) + bq11b1 * bq11x1 + bq11b2 * bq11x2 - bq11a1 * bq11y1 - bq11a2 * bq11y2;\nbq11x2 = bq11x1; bq11x1 = anz; bq11y2 = bq11y1; bq11y1 = bq11y;\npn12x = (0.1 + 1) * 0.5; pn12l = (bq11y) * cos(pn12x * halfpi); pn12r = (bq11y) * sin(pn12x * halfpi);\nabl = abl + pn12l; abr = abr + pn12r;\na2_f = a2_f_t + (h_a2_f - a2_f_t) * a2_f_k; h_a2_f = a2_f;\nw0 = twopi * clamp(a2_f, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (9)); a0 = 1 + al;\nbq13b0 = (al) / a0; bq13b1 = (0) / a0; bq13b2 = (-al) / a0; bq13a1 = (-2 * cw) / a0; bq13a2 = (1 - al) / a0;\nbq13y = bq13b0 * (anz) + bq13b1 * bq13x1 + bq13b2 * bq13x2 - bq13a1 * bq13y1 - bq13a2 * bq13y2;\nbq13x2 = bq13x1; bq13x1 = anz; bq13y2 = bq13y1; bq13y1 = bq13y;\npn14x = (0.55 + 1) * 0.5; pn14l = (bq13y) * cos(pn14x * halfpi); pn14r = (bq13y) * sin(pn14x * halfpi);\nabl = abl + pn14l; abr = abr + pn14r;\nbq15y = bq15b0 * (abl * air) + bq15b1 * bq15x1 + bq15b2 * bq15x2 - bq15a1 * bq15y1 - bq15a2 * bq15y2;\nbq15x2 = bq15x1; bq15x1 = abl * air; bq15y2 = bq15y1; bq15y1 = bq15y;\nbq16y = bq16b0 * (abr * air) + bq16b1 * bq16x1 + bq16b2 * bq16x2 - bq16a1 * bq16y1 - bq16a2 * bq16y2;\nbq16x2 = bq16x1; bq16x1 = abr * air; bq16y2 = bq16y1; bq16y1 = bq16y;\ntl = tl + bq15y; tr = tr + bq16y;\nans_f = ans_f_t + (h_ans_f - ans_f_t) * ans_f_k; h_ans_f = ans_f;\nans_lp = ans_lp_t + (h_ans_lp - ans_lp_t) * ans_lp_k; h_ans_lp = ans_lp;\nans_env = ans_env_t + (h_ans_env - ans_env_t) * ans_env_k; h_ans_env = ans_env;\nanp = wrap(anp + ans_f / samplerate, 0, 1); tri = 1 - 4 * abs(anp - 0.5);\nw0 = twopi * clamp(ans_lp, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.6) / 20)); a0 = 1 + al;\nbq17b0 = ((1 - cw) / 2) / a0; bq17b1 = (1 - cw) / a0; bq17b2 = ((1 - cw) / 2) / a0; bq17a1 = (-2 * cw) / a0; bq17a2 = (1 - al) / a0;\nbq17y = bq17b0 * (tri) + bq17b1 * bq17x1 + bq17b2 * bq17x2 - bq17a1 * bq17y1 - bq17a2 * bq17y2;\nbq17x2 = bq17x1; bq17x1 = tri; bq17y2 = bq17y1; bq17y1 = bq17y;\npn18x = (-0.2 + 1) * 0.5; pn18l = (bq17y * ans_env) * cos(pn18x * halfpi); pn18r = (bq17y * ans_env) * sin(pn18x * halfpi);\nout1 = tl + pn18l; out2 = tr + pn18r;\n",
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
     "id": "obj-57",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      330,
      446,
      280,
      46
     ],
     "text": "om.texture — unison drift, an air bed on the day chord, the answering voice (by step, along the room's open partials).",
     "fontsize": 9
    }
   },
   {
    "box": {
     "id": "obj-58",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      330,
      510,
      220,
      22
     ],
     "outlettype": [
      "signal",
      "signal"
     ],
     "text": "gen~ @title om.air",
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
         "numinlets": 0,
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
         "code": "// om.air.genexpr — breath-air: a soft band of air (about 2–8 kHz) that rises on each inhale\n// Generated by tools/build_gen.py from the web engine's signal graph. Edit the builder, not this file.\n// Inputs and outputs are listed below. Params ending _t/_k are a target and its one-pole coefficient, sent by the planner.\n// in:  none\n// out: out1 airL, out2 airR\n\nParam bair_t(0);\nParam bair_k(0);\nHistory h_bair(0);\nHistory rs1(991);\nHistory bq3x1(0);\nHistory bq3x2(0);\nHistory bq3y1(0);\nHistory bq3y2(0);\nHistory bq3b0(0);\nHistory bq3b1(0);\nHistory bq3b2(0);\nHistory bq3a1(0);\nHistory bq3a2(0);\nHistory bq4x1(0);\nHistory bq4x2(0);\nHistory bq4y1(0);\nHistory bq4y2(0);\nHistory bq4b0(0);\nHistory bq4b1(0);\nHistory bq4b2(0);\nHistory bq4a1(0);\nHistory bq4a2(0);\nHistory rs5(1993);\nHistory bq7x1(0);\nHistory bq7x2(0);\nHistory bq7y1(0);\nHistory bq7y2(0);\nHistory bq7b0(0);\nHistory bq7b1(0);\nHistory bq7b2(0);\nHistory bq7a1(0);\nHistory bq7a2(0);\nHistory bq8x1(0);\nHistory bq8x2(0);\nHistory bq8y1(0);\nHistory bq8y2(0);\nHistory bq8b0(0);\nHistory bq8b1(0);\nHistory bq8b2(0);\nHistory bq8a1(0);\nHistory bq8a2(0);\nHistory inited(0);\n\nif (inited == 0) {\n  w0 = twopi * clamp(1900, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.5) / 20)); a0 = 1 + al;\n  bq3b0 = ((1 + cw) / 2) / a0; bq3b1 = (-(1 + cw)) / a0; bq3b2 = ((1 + cw) / 2) / a0; bq3a1 = (-2 * cw) / a0; bq3a2 = (1 - al) / a0;\n  w0 = twopi * clamp(7600, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.5) / 20)); a0 = 1 + al;\n  bq4b0 = ((1 - cw) / 2) / a0; bq4b1 = (1 - cw) / a0; bq4b2 = ((1 - cw) / 2) / a0; bq4a1 = (-2 * cw) / a0; bq4a2 = (1 - al) / a0;\n  w0 = twopi * clamp(1900, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.5) / 20)); a0 = 1 + al;\n  bq7b0 = ((1 + cw) / 2) / a0; bq7b1 = (-(1 + cw)) / a0; bq7b2 = ((1 + cw) / 2) / a0; bq7a1 = (-2 * cw) / a0; bq7a2 = (1 - al) / a0;\n  w0 = twopi * clamp(7600, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.5) / 20)); a0 = 1 + al;\n  bq8b0 = ((1 - cw) / 2) / a0; bq8b1 = (1 - cw) / a0; bq8b2 = ((1 - cw) / 2) / a0; bq8a1 = (-2 * cw) / a0; bq8a2 = (1 - al) / a0;\n  inited = 1;\n}\n\nbair = bair_t + (h_bair - bair_t) * bair_k; h_bair = bair;\nrs1n = (rs1 * 16807) % 2147483647; rs1 = rs1n; w2 = rs1n / 1073741823.5 - 1;\nbq3y = bq3b0 * (w2) + bq3b1 * bq3x1 + bq3b2 * bq3x2 - bq3a1 * bq3y1 - bq3a2 * bq3y2;\nbq3x2 = bq3x1; bq3x1 = w2; bq3y2 = bq3y1; bq3y1 = bq3y;\nbq4y = bq4b0 * (bq3y) + bq4b1 * bq4x1 + bq4b2 * bq4x2 - bq4a1 * bq4y1 - bq4a2 * bq4y2;\nbq4x2 = bq4x1; bq4x1 = bq3y; bq4y2 = bq4y1; bq4y1 = bq4y;\nrs5n = (rs5 * 16807) % 2147483647; rs5 = rs5n; w6 = rs5n / 1073741823.5 - 1;\nbq7y = bq7b0 * (w6) + bq7b1 * bq7x1 + bq7b2 * bq7x2 - bq7a1 * bq7y1 - bq7a2 * bq7y2;\nbq7x2 = bq7x1; bq7x1 = w6; bq7y2 = bq7y1; bq7y1 = bq7y;\nbq8y = bq8b0 * (bq7y) + bq8b1 * bq8x1 + bq8b2 * bq8x2 - bq8a1 * bq8y1 - bq8a2 * bq8y2;\nbq8x2 = bq8x1; bq8x1 = bq7y; bq8y2 = bq8y1; bq8y1 = bq8y;\nout1 = bq4y * bair; out2 = bq8y * bair;\n",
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
     "id": "obj-59",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      330,
      536,
      280,
      46
     ],
     "text": "om.air — breath-air: 2–8 kHz rising on each inhale.",
     "fontsize": 9
    }
   },
   {
    "box": {
     "id": "obj-60",
     "maxclass": "newobj",
     "numinlets": 14,
     "numoutlets": 2,
     "patching_rect": [
      630,
      420,
      220,
      22
     ],
     "outlettype": [
      "signal",
      "signal"
     ],
     "text": "gen~ @title om.place",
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
         "numinlets": 14,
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
         "code": "// om.place.genexpr — wind, rain, water, insects, birds, far city, room tone — chosen by the planner; a field recording replaces an element when present\n// Generated by tools/build_gen.py from the web engine's signal graph. Edit the builder, not this file.\n// Inputs and outputs are listed below. Params ending _t/_k are a target and its one-pole coefficient, sent by the planner.\n// in:  in1 field0L, in2 field0R, in3 field1L, in4 field1R, in5 field2L, in6 field2R, in7 field3L, in8 field3R, in9 field4L, in10 field4R, in11 field5L, in12 field5R, in13 field6L, in14 field6R\n// out: out1 placeL, out2 placeR\n\nParam e0_out_t(0);\nParam e0_out_k(0);\nHistory h_e0_out(0);\nParam e1_out_t(0);\nParam e1_out_k(0);\nHistory h_e1_out(0);\nParam e2_out_t(0);\nParam e2_out_k(0);\nHistory h_e2_out(0);\nParam e3_out_t(0);\nParam e3_out_k(0);\nHistory h_e3_out(0);\nParam e4_out_t(0);\nParam e4_out_k(0);\nHistory h_e4_out(0);\nParam e5_out_t(0);\nParam e5_out_k(0);\nHistory h_e5_out(0);\nParam e6_out_t(0);\nParam e6_out_k(0);\nHistory h_e6_out(0);\nParam e0_syn_t(1);\nParam e0_syn_k(0);\nHistory h_e0_syn(1);\nParam e1_syn_t(1);\nParam e1_syn_k(0);\nHistory h_e1_syn(1);\nParam e2_syn_t(1);\nParam e2_syn_k(0);\nHistory h_e2_syn(1);\nParam e3_syn_t(1);\nParam e3_syn_k(0);\nHistory h_e3_syn(1);\nParam e4_syn_t(1);\nParam e4_syn_k(0);\nHistory h_e4_syn(1);\nParam e5_syn_t(1);\nParam e5_syn_k(0);\nHistory h_e5_syn(1);\nParam e6_syn_t(1);\nParam e6_syn_k(0);\nHistory h_e6_syn(1);\nParam e0_fld_t(0);\nParam e0_fld_k(0);\nHistory h_e0_fld(0);\nParam e1_fld_t(0);\nParam e1_fld_k(0);\nHistory h_e1_fld(0);\nParam e2_fld_t(0);\nParam e2_fld_k(0);\nHistory h_e2_fld(0);\nParam e3_fld_t(0);\nParam e3_fld_k(0);\nHistory h_e3_fld(0);\nParam e4_fld_t(0);\nParam e4_fld_k(0);\nHistory h_e4_fld(0);\nParam e5_fld_t(0);\nParam e5_fld_k(0);\nHistory h_e5_fld(0);\nParam e6_fld_t(0);\nParam e6_fld_k(0);\nHistory h_e6_fld(0);\nHistory rs1(7001);\nHistory wn00(0);\nHistory wn01(0);\nHistory ph3(0);\nHistory bq4x1(0);\nHistory bq4x2(0);\nHistory bq4y1(0);\nHistory bq4y2(0);\nHistory rs6(7002);\nHistory wn10(0);\nHistory wn11(0);\nHistory ph8(0);\nHistory bq9x1(0);\nHistory bq9x2(0);\nHistory bq9y1(0);\nHistory bq9y2(0);\nHistory rs11(7101);\nHistory bq13x1(0);\nHistory bq13x2(0);\nHistory bq13y1(0);\nHistory bq13y2(0);\nHistory bq13b0(0);\nHistory bq13b1(0);\nHistory bq13b2(0);\nHistory bq13a1(0);\nHistory bq13a2(0);\nHistory rs14(7103);\nHistory bq16x1(0);\nHistory bq16x2(0);\nHistory bq16y1(0);\nHistory bq16y2(0);\nHistory bq16b0(0);\nHistory bq16b1(0);\nHistory bq16b2(0);\nHistory bq16a1(0);\nHistory bq16a2(0);\nHistory bq17x1(0);\nHistory bq17x2(0);\nHistory bq17y1(0);\nHistory bq17y2(0);\nHistory bq17b0(0);\nHistory bq17b1(0);\nHistory bq17b2(0);\nHistory bq17a1(0);\nHistory bq17a2(0);\nParam rain_r0_t(1000);\nParam rain_r0_k(0);\nHistory h_rain_r0(1000);\nHistory bq18x1(0);\nHistory bq18x2(0);\nHistory bq18y1(0);\nHistory bq18y2(0);\nParam rain_r1_t(1000);\nParam rain_r1_k(0);\nHistory h_rain_r1(1000);\nHistory bq20x1(0);\nHistory bq20x2(0);\nHistory bq20y1(0);\nHistory bq20y2(0);\nParam rain_r2_t(1000);\nParam rain_r2_k(0);\nHistory h_rain_r2(1000);\nHistory bq22x1(0);\nHistory bq22x2(0);\nHistory bq22y1(0);\nHistory bq22y2(0);\nHistory rs24(7201);\nHistory wbnb(0);\nHistory ph26(0);\nHistory bq27x1(0);\nHistory bq27x2(0);\nHistory bq27y1(0);\nHistory bq27y2(0);\nHistory ph29(0);\nHistory bq30x1(0);\nHistory bq30x2(0);\nHistory bq30y1(0);\nHistory bq30y2(0);\nParam ins0_f_t(4000);\nParam ins0_f_k(0);\nHistory h_ins0_f(4000);\nParam ins0_gate_t(0);\nParam ins0_gate_k(0);\nHistory h_ins0_gate(0);\nHistory ph32(0);\nHistory ph33(0);\nHistory bq34x1(0);\nHistory bq34x2(0);\nHistory bq34y1(0);\nHistory bq34y2(0);\nHistory bq34b0(0);\nHistory bq34b1(0);\nHistory bq34b2(0);\nHistory bq34a1(0);\nHistory bq34a2(0);\nParam ins1_f_t(4000);\nParam ins1_f_k(0);\nHistory h_ins1_f(4000);\nParam ins1_gate_t(0);\nParam ins1_gate_k(0);\nHistory h_ins1_gate(0);\nHistory ph36(0);\nHistory ph37(0);\nHistory bq38x1(0);\nHistory bq38x2(0);\nHistory bq38y1(0);\nHistory bq38y2(0);\nHistory bq38b0(0);\nHistory bq38b1(0);\nHistory bq38b2(0);\nHistory bq38a1(0);\nHistory bq38a2(0);\nParam bird_f1(0);\nParam bird_f2(0);\nParam bird_dur(0.1);\nParam bird_go(0);\nData bslot(4, 6);\nHistory blastgo(0);\nHistory bnext(0);\nHistory bq40x1(0);\nHistory bq40x2(0);\nHistory bq40y1(0);\nHistory bq40y2(0);\nHistory bq40b0(0);\nHistory bq40b1(0);\nHistory bq40b2(0);\nHistory bq40a1(0);\nHistory bq40a2(0);\nHistory rs41(7301);\nHistory cbnb(0);\nHistory bq43x1(0);\nHistory bq43x2(0);\nHistory bq43y1(0);\nHistory bq43y2(0);\nHistory bq43b0(0);\nHistory bq43b1(0);\nHistory bq43b2(0);\nHistory bq43a1(0);\nHistory bq43a2(0);\nHistory rs44(7401);\nHistory rtn0(0);\nHistory rtn1(0);\nHistory bq46x1(0);\nHistory bq46x2(0);\nHistory bq46y1(0);\nHistory bq46y2(0);\nHistory bq46b0(0);\nHistory bq46b1(0);\nHistory bq46b2(0);\nHistory bq46a1(0);\nHistory bq46a2(0);\nParam ebus_t(1);\nParam ebus_k(0);\nHistory h_ebus(1);\nHistory inited(0);\n\nif (inited == 0) {\n  w0 = twopi * clamp(1800, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (1) / 20)); a0 = 1 + al;\n  bq13b0 = ((1 + cw) / 2) / a0; bq13b1 = (-(1 + cw)) / a0; bq13b2 = ((1 + cw) / 2) / a0; bq13a1 = (-2 * cw) / a0; bq13a2 = (1 - al) / a0;\n  w0 = twopi * clamp(70, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.5) / 20)); a0 = 1 + al;\n  bq16b0 = ((1 - cw) / 2) / a0; bq16b1 = (1 - cw) / a0; bq16b2 = ((1 - cw) / 2) / a0; bq16a1 = (-2 * cw) / a0; bq16a2 = (1 - al) / a0;\n  w0 = twopi * clamp(7000, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.7) / 20)); a0 = 1 + al;\n  bq17b0 = ((1 - cw) / 2) / a0; bq17b1 = (1 - cw) / a0; bq17b2 = ((1 - cw) / 2) / a0; bq17a1 = (-2 * cw) / a0; bq17a2 = (1 - al) / a0;\n  w0 = twopi * clamp(6500, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.7) / 20)); a0 = 1 + al;\n  bq34b0 = ((1 - cw) / 2) / a0; bq34b1 = (1 - cw) / a0; bq34b2 = ((1 - cw) / 2) / a0; bq34a1 = (-2 * cw) / a0; bq34a2 = (1 - al) / a0;\n  w0 = twopi * clamp(6500, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.7) / 20)); a0 = 1 + al;\n  bq38b0 = ((1 - cw) / 2) / a0; bq38b1 = (1 - cw) / a0; bq38b2 = ((1 - cw) / 2) / a0; bq38a1 = (-2 * cw) / a0; bq38a2 = (1 - al) / a0;\n  w0 = twopi * clamp(5200, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.7) / 20)); a0 = 1 + al;\n  bq40b0 = ((1 - cw) / 2) / a0; bq40b1 = (1 - cw) / a0; bq40b2 = ((1 - cw) / 2) / a0; bq40a1 = (-2 * cw) / a0; bq40a2 = (1 - al) / a0;\n  w0 = twopi * clamp(160, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.7) / 20)); a0 = 1 + al;\n  bq43b0 = ((1 - cw) / 2) / a0; bq43b1 = (1 - cw) / a0; bq43b2 = ((1 - cw) / 2) / a0; bq43a1 = (-2 * cw) / a0; bq43a2 = (1 - al) / a0;\n  w0 = twopi * clamp(500, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.7) / 20)); a0 = 1 + al;\n  bq46b0 = ((1 - cw) / 2) / a0; bq46b1 = (1 - cw) / a0; bq46b2 = ((1 - cw) / 2) / a0; bq46a1 = (-2 * cw) / a0; bq46a2 = (1 - al) / a0;\n  inited = 1;\n}\n\ne0_out = e0_out_t + (h_e0_out - e0_out_t) * e0_out_k; h_e0_out = e0_out;\ne1_out = e1_out_t + (h_e1_out - e1_out_t) * e1_out_k; h_e1_out = e1_out;\ne2_out = e2_out_t + (h_e2_out - e2_out_t) * e2_out_k; h_e2_out = e2_out;\ne3_out = e3_out_t + (h_e3_out - e3_out_t) * e3_out_k; h_e3_out = e3_out;\ne4_out = e4_out_t + (h_e4_out - e4_out_t) * e4_out_k; h_e4_out = e4_out;\ne5_out = e5_out_t + (h_e5_out - e5_out_t) * e5_out_k; h_e5_out = e5_out;\ne6_out = e6_out_t + (h_e6_out - e6_out_t) * e6_out_k; h_e6_out = e6_out;\ne0_syn = e0_syn_t + (h_e0_syn - e0_syn_t) * e0_syn_k; h_e0_syn = e0_syn;\ne1_syn = e1_syn_t + (h_e1_syn - e1_syn_t) * e1_syn_k; h_e1_syn = e1_syn;\ne2_syn = e2_syn_t + (h_e2_syn - e2_syn_t) * e2_syn_k; h_e2_syn = e2_syn;\ne3_syn = e3_syn_t + (h_e3_syn - e3_syn_t) * e3_syn_k; h_e3_syn = e3_syn;\ne4_syn = e4_syn_t + (h_e4_syn - e4_syn_t) * e4_syn_k; h_e4_syn = e4_syn;\ne5_syn = e5_syn_t + (h_e5_syn - e5_syn_t) * e5_syn_k; h_e5_syn = e5_syn;\ne6_syn = e6_syn_t + (h_e6_syn - e6_syn_t) * e6_syn_k; h_e6_syn = e6_syn;\ne0_fld = e0_fld_t + (h_e0_fld - e0_fld_t) * e0_fld_k; h_e0_fld = e0_fld;\ne1_fld = e1_fld_t + (h_e1_fld - e1_fld_t) * e1_fld_k; h_e1_fld = e1_fld;\ne2_fld = e2_fld_t + (h_e2_fld - e2_fld_t) * e2_fld_k; h_e2_fld = e2_fld;\ne3_fld = e3_fld_t + (h_e3_fld - e3_fld_t) * e3_fld_k; h_e3_fld = e3_fld;\ne4_fld = e4_fld_t + (h_e4_fld - e4_fld_t) * e4_fld_k; h_e4_fld = e4_fld;\ne5_fld = e5_fld_t + (h_e5_fld - e5_fld_t) * e5_fld_k; h_e5_fld = e5_fld;\ne6_fld = e6_fld_t + (h_e6_fld - e6_fld_t) * e6_fld_k; h_e6_fld = e6_fld;\nwl = 0; wr = 0;\nrs1n = (rs1 * 16807) % 2147483647; rs1 = rs1n; w2 = rs1n / 1073741823.5 - 1;\nwn00v = 0.997 * wn00 + 0.003 * w2; wn01v = 0.95 * wn01 + 0.05 * w2; wn00 = wn00v; wn01 = wn01v; wn0 = (w2 * 0.35 + wn01v * 1.2 + wn00v * 6) * 0.3;\nph3 = wrap(ph3 + (0.045) / samplerate, 0, 1);\nw0 = twopi * clamp(380 + 220 * sin(twopi * ph3), 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (0.9)); a0 = 1 + al;\nbq4b0 = (al) / a0; bq4b1 = (0) / a0; bq4b2 = (-al) / a0; bq4a1 = (-2 * cw) / a0; bq4a2 = (1 - al) / a0;\nbq4y = bq4b0 * (wn0) + bq4b1 * bq4x1 + bq4b2 * bq4x2 - bq4a1 * bq4y1 - bq4a2 * bq4y2;\nbq4x2 = bq4x1; bq4x1 = wn0; bq4y2 = bq4y1; bq4y1 = bq4y;\npn5x = (-0.6 + 1) * 0.5; pn5l = (bq4y) * cos(pn5x * halfpi); pn5r = (bq4y) * sin(pn5x * halfpi);\nwl = wl + pn5l; wr = wr + pn5r;\nrs6n = (rs6 * 16807) % 2147483647; rs6 = rs6n; w7 = rs6n / 1073741823.5 - 1;\nwn10v = 0.997 * wn10 + 0.003 * w7; wn11v = 0.95 * wn11 + 0.05 * w7; wn10 = wn10v; wn11 = wn11v; wn1 = (w7 * 0.35 + wn11v * 1.2 + wn10v * 6) * 0.3;\nph8 = wrap(ph8 + (0.065) / samplerate, 0, 1);\nw0 = twopi * clamp(500 + 220 * sin(twopi * ph8), 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (0.9)); a0 = 1 + al;\nbq9b0 = (al) / a0; bq9b1 = (0) / a0; bq9b2 = (-al) / a0; bq9a1 = (-2 * cw) / a0; bq9a2 = (1 - al) / a0;\nbq9y = bq9b0 * (wn1) + bq9b1 * bq9x1 + bq9b2 * bq9x2 - bq9a1 * bq9y1 - bq9a2 * bq9y2;\nbq9x2 = bq9x1; bq9x1 = wn1; bq9y2 = bq9y1; bq9y1 = bq9y;\npn10x = (0.6 + 1) * 0.5; pn10l = (bq9y) * cos(pn10x * halfpi); pn10r = (bq9y) * sin(pn10x * halfpi);\nwl = wl + pn10l; wr = wr + pn10r;\nrs11n = (rs11 * 16807) % 2147483647; rs11 = rs11n; w12 = rs11n / 1073741823.5 - 1;\nbq13y = bq13b0 * (w12) + bq13b1 * bq13x1 + bq13b2 * bq13x2 - bq13a1 * bq13y1 - bq13a2 * bq13y2;\nbq13x2 = bq13x1; bq13x1 = w12; bq13y2 = bq13y1; bq13y1 = bq13y;\nrs14n = (rs14 * 16807) % 2147483647; rs14 = rs14n; w15 = rs14n / 1073741823.5 - 1;\nbq16y = bq16b0 * (w15) + bq16b1 * bq16x1 + bq16b2 * bq16x2 - bq16a1 * bq16y1 - bq16a2 * bq16y2;\nbq16x2 = bq16x1; bq16x1 = w15; bq16y2 = bq16y1; bq16y1 = bq16y;\nram = bq13y * (0.5 + 1.6 * bq16y);\nbq17y = bq17b0 * (ram * 0.45) + bq17b1 * bq17x1 + bq17b2 * bq17x2 - bq17a1 * bq17y1 - bq17a2 * bq17y2;\nbq17x2 = bq17x1; bq17x1 = ram * 0.45; bq17y2 = bq17y1; bq17y1 = bq17y;\nrl = bq17y; rr = bq17y;\nrain_r0 = rain_r0_t + (h_rain_r0 - rain_r0_t) * rain_r0_k; h_rain_r0 = rain_r0;\nw0 = twopi * clamp(rain_r0, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (12)); a0 = 1 + al;\nbq18b0 = (al) / a0; bq18b1 = (0) / a0; bq18b2 = (-al) / a0; bq18a1 = (-2 * cw) / a0; bq18a2 = (1 - al) / a0;\nbq18y = bq18b0 * (ram) + bq18b1 * bq18x1 + bq18b2 * bq18x2 - bq18a1 * bq18y1 - bq18a2 * bq18y2;\nbq18x2 = bq18x1; bq18x1 = ram; bq18y2 = bq18y1; bq18y1 = bq18y;\npn19x = (-0.4 + 1) * 0.5; pn19l = (bq18y * 0.35) * cos(pn19x * halfpi); pn19r = (bq18y * 0.35) * sin(pn19x * halfpi);\nrl = rl + pn19l; rr = rr + pn19r;\nrain_r1 = rain_r1_t + (h_rain_r1 - rain_r1_t) * rain_r1_k; h_rain_r1 = rain_r1;\nw0 = twopi * clamp(rain_r1, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (12)); a0 = 1 + al;\nbq20b0 = (al) / a0; bq20b1 = (0) / a0; bq20b2 = (-al) / a0; bq20a1 = (-2 * cw) / a0; bq20a2 = (1 - al) / a0;\nbq20y = bq20b0 * (ram) + bq20b1 * bq20x1 + bq20b2 * bq20x2 - bq20a1 * bq20y1 - bq20a2 * bq20y2;\nbq20x2 = bq20x1; bq20x1 = ram; bq20y2 = bq20y1; bq20y1 = bq20y;\npn21x = (0.1 + 1) * 0.5; pn21l = (bq20y * 0.35) * cos(pn21x * halfpi); pn21r = (bq20y * 0.35) * sin(pn21x * halfpi);\nrl = rl + pn21l; rr = rr + pn21r;\nrain_r2 = rain_r2_t + (h_rain_r2 - rain_r2_t) * rain_r2_k; h_rain_r2 = rain_r2;\nw0 = twopi * clamp(rain_r2, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (12)); a0 = 1 + al;\nbq22b0 = (al) / a0; bq22b1 = (0) / a0; bq22b2 = (-al) / a0; bq22a1 = (-2 * cw) / a0; bq22a2 = (1 - al) / a0;\nbq22y = bq22b0 * (ram) + bq22b1 * bq22x1 + bq22b2 * bq22x2 - bq22a1 * bq22y1 - bq22a2 * bq22y2;\nbq22x2 = bq22x1; bq22x1 = ram; bq22y2 = bq22y1; bq22y1 = bq22y;\npn23x = (0.5 + 1) * 0.5; pn23l = (bq22y * 0.35) * cos(pn23x * halfpi); pn23r = (bq22y * 0.35) * sin(pn23x * halfpi);\nrl = rl + pn23l; rr = rr + pn23r;\nrs24n = (rs24 * 16807) % 2147483647; rs24 = rs24n; w25 = rs24n / 1073741823.5 - 1;\nwbnb = clamp(wbnb * 0.9995 + w25 * 0.02, -1, 1); wbn = wbnb * 0.9;\nql = 0; qr = 0;\nph26 = wrap(ph26 + (0.07) / samplerate, 0, 1);\nw0 = twopi * clamp(180 + 72.0 * sin(twopi * ph26), 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (2)); a0 = 1 + al;\nbq27b0 = (al) / a0; bq27b1 = (0) / a0; bq27b2 = (-al) / a0; bq27a1 = (-2 * cw) / a0; bq27a2 = (1 - al) / a0;\nbq27y = bq27b0 * (wbn) + bq27b1 * bq27x1 + bq27b2 * bq27x2 - bq27a1 * bq27y1 - bq27a2 * bq27y2;\nbq27x2 = bq27x1; bq27x1 = wbn; bq27y2 = bq27y1; bq27y1 = bq27y;\npn28x = (-0.3 + 1) * 0.5; pn28l = (bq27y) * cos(pn28x * halfpi); pn28r = (bq27y) * sin(pn28x * halfpi);\nql = ql + pn28l; qr = qr + pn28r;\nph29 = wrap(ph29 + (0.05) / samplerate, 0, 1);\nw0 = twopi * clamp(420 + 168.0 * sin(twopi * ph29), 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * (2)); a0 = 1 + al;\nbq30b0 = (al) / a0; bq30b1 = (0) / a0; bq30b2 = (-al) / a0; bq30a1 = (-2 * cw) / a0; bq30a2 = (1 - al) / a0;\nbq30y = bq30b0 * (wbn) + bq30b1 * bq30x1 + bq30b2 * bq30x2 - bq30a1 * bq30y1 - bq30a2 * bq30y2;\nbq30x2 = bq30x1; bq30x1 = wbn; bq30y2 = bq30y1; bq30y1 = bq30y;\npn31x = (0.35 + 1) * 0.5; pn31l = (bq30y) * cos(pn31x * halfpi); pn31r = (bq30y) * sin(pn31x * halfpi);\nql = ql + pn31l; qr = qr + pn31r;\nil = 0; ir = 0;\nins0_f = ins0_f_t + (h_ins0_f - ins0_f_t) * ins0_f_k; h_ins0_f = ins0_f;\nins0_gate = ins0_gate_t + (h_ins0_gate - ins0_gate_t) * ins0_gate_k; h_ins0_gate = ins0_gate;\nph32 = wrap(ph32 + (ins0_f) / samplerate, 0, 1);\nph33 = wrap(ph33 + (28) / samplerate, 0, 1);\nbq34y = bq34b0 * (sin(twopi * ph32) * (0.5 + 0.5 * sin(twopi * ph33)) * ins0_gate) + bq34b1 * bq34x1 + bq34b2 * bq34x2 - bq34a1 * bq34y1 - bq34a2 * bq34y2;\nbq34x2 = bq34x1; bq34x1 = sin(twopi * ph32) * (0.5 + 0.5 * sin(twopi * ph33)) * ins0_gate; bq34y2 = bq34y1; bq34y1 = bq34y;\npn35x = (-0.5 + 1) * 0.5; pn35l = (bq34y) * cos(pn35x * halfpi); pn35r = (bq34y) * sin(pn35x * halfpi);\nil = il + pn35l; ir = ir + pn35r;\nins1_f = ins1_f_t + (h_ins1_f - ins1_f_t) * ins1_f_k; h_ins1_f = ins1_f;\nins1_gate = ins1_gate_t + (h_ins1_gate - ins1_gate_t) * ins1_gate_k; h_ins1_gate = ins1_gate;\nph36 = wrap(ph36 + (ins1_f) / samplerate, 0, 1);\nph37 = wrap(ph37 + (42) / samplerate, 0, 1);\nbq38y = bq38b0 * (sin(twopi * ph36) * (0.5 + 0.5 * sin(twopi * ph37)) * ins1_gate) + bq38b1 * bq38x1 + bq38b2 * bq38x2 - bq38a1 * bq38y1 - bq38a2 * bq38y2;\nbq38x2 = bq38x1; bq38x1 = sin(twopi * ph36) * (0.5 + 0.5 * sin(twopi * ph37)) * ins1_gate; bq38y2 = bq38y1; bq38y1 = bq38y;\npn39x = (0.45 + 1) * 0.5; pn39l = (bq38y) * cos(pn39x * halfpi); pn39r = (bq38y) * sin(pn39x * halfpi);\nil = il + pn39l; ir = ir + pn39r;\nif (bird_go != blastgo) { blastgo = bird_go; bs = bnext; poke(bslot, bird_f1, bs, 0); poke(bslot, bird_f2, bs, 1); poke(bslot, bird_dur, bs, 2); poke(bslot, 0, bs, 3); poke(bslot, 1, bs, 4); poke(bslot, 0, bs, 5); bnext = (bnext + 1) % 4; }\nbsum = 0;\nfor (bi = 0; bi < 4; bi += 1) { if (peek(bslot, bi, 4) > 0) { bt = peek(bslot, bi, 3); bd = peek(bslot, bi, 2); bf1 = peek(bslot, bi, 0); bf2 = peek(bslot, bi, 1); bf = (bt < bd) ? bf1 * pow(bf2 / bf1, bt / bd) : bf2; bg = (bt < bd * 0.25) ? 0.9 * bt / (bd * 0.25) : ((bt < bd * 0.55) ? 0.9 : 0.9 * exp(-(bt - bd * 0.55) / (bd * 0.18))); bp = wrap(peek(bslot, bi, 5) + bf / samplerate, 0, 1); poke(bslot, bp, bi, 5); bsum = bsum + sin(twopi * bp) * bg; bt = bt + 1 / samplerate; poke(bslot, bt, bi, 3); if (bt > bd + 0.25) { poke(bslot, 0, bi, 4); } } }\nbq40y = bq40b0 * (bsum) + bq40b1 * bq40x1 + bq40b2 * bq40x2 - bq40a1 * bq40y1 - bq40a2 * bq40y2;\nbq40x2 = bq40x1; bq40x1 = bsum; bq40y2 = bq40y1; bq40y1 = bq40y;\nrs41n = (rs41 * 16807) % 2147483647; rs41 = rs41n; w42 = rs41n / 1073741823.5 - 1;\ncbnb = clamp(cbnb * 0.9995 + w42 * 0.02, -1, 1); cbn = cbnb * 0.9;\nbq43y = bq43b0 * (cbn) + bq43b1 * bq43x1 + bq43b2 * bq43x2 - bq43a1 * bq43y1 - bq43a2 * bq43y2;\nbq43x2 = bq43x1; bq43x1 = cbn; bq43y2 = bq43y1; bq43y1 = bq43y;\nrs44n = (rs44 * 16807) % 2147483647; rs44 = rs44n; w45 = rs44n / 1073741823.5 - 1;\nrtn0v = 0.997 * rtn0 + 0.003 * w45; rtn1v = 0.95 * rtn1 + 0.05 * w45; rtn0 = rtn0v; rtn1 = rtn1v; rtn = (w45 * 0.35 + rtn1v * 1.2 + rtn0v * 6) * 0.3;\nbq46y = bq46b0 * (rtn) + bq46b1 * bq46x1 + bq46b2 * bq46x2 - bq46a1 * bq46y1 - bq46a2 * bq46y2;\nbq46x2 = bq46x1; bq46x1 = rtn; bq46y2 = bq46y1; bq46y1 = bq46y;\npl = 0; pr = 0;\npl = pl + ((wl) * e0_syn + in1 * e0_fld) * e0_out; pr = pr + ((wr) * e0_syn + in2 * e0_fld) * e0_out;\npl = pl + ((rl) * e1_syn + in3 * e1_fld) * e1_out; pr = pr + ((rr) * e1_syn + in4 * e1_fld) * e1_out;\npl = pl + ((ql) * e2_syn + in5 * e2_fld) * e2_out; pr = pr + ((qr) * e2_syn + in6 * e2_fld) * e2_out;\npl = pl + ((il) * e3_syn + in7 * e3_fld) * e3_out; pr = pr + ((ir) * e3_syn + in8 * e3_fld) * e3_out;\npl = pl + ((bq40y) * e4_syn + in9 * e4_fld) * e4_out; pr = pr + ((bq40y) * e4_syn + in10 * e4_fld) * e4_out;\npl = pl + ((bq43y) * e5_syn + in11 * e5_fld) * e5_out; pr = pr + ((bq43y) * e5_syn + in12 * e5_fld) * e5_out;\npl = pl + ((bq46y) * e6_syn + in13 * e6_fld) * e6_out; pr = pr + ((bq46y) * e6_syn + in14 * e6_fld) * e6_out;\nebus = ebus_t + (h_ebus - ebus_t) * ebus_k; h_ebus = ebus;\nout1 = pl * ebus; out2 = pr * ebus;\n",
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
         "id": "obj-in12",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          810,
          30,
          50,
          22
         ],
         "text": "in 12"
        }
       },
       {
        "box": {
         "id": "obj-in13",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          880,
          30,
          50,
          22
         ],
         "text": "in 13"
        }
       },
       {
        "box": {
         "id": "obj-in14",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          950,
          30,
          50,
          22
         ],
         "text": "in 14"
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
          "obj-in12",
          0
         ],
         "destination": [
          "obj-1",
          11
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-in13",
          0
         ],
         "destination": [
          "obj-1",
          12
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-in14",
          0
         ],
         "destination": [
          "obj-1",
          13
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
     "id": "obj-61",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      630,
      446,
      280,
      46
     ],
     "text": "om.place — wind, rain, water, insects, birds, city, room tone (1–2 at a time). Field recordings: an sfplay~ 2 into an element's inlet pair.",
     "fontsize": 9
    }
   },
   {
    "box": {
     "id": "obj-62",
     "maxclass": "newobj",
     "numinlets": 10,
     "numoutlets": 2,
     "patching_rect": [
      330,
      620,
      260,
      22
     ],
     "outlettype": [
      "signal",
      "signal"
     ],
     "text": "gen~ @title om.stage",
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
         "numinlets": 10,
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
         "code": "// om.stage.genexpr — core and room into one breath: the light (tilt), the breath's level, the place and the air, the reverb that follows the sun\n// Generated by tools/build_gen.py from the web engine's signal graph. Edit the builder, not this file.\n// Inputs and outputs are listed below. Params ending _t/_k are a target and its one-pole coefficient, sent by the planner.\n// in:  in1 coreL, in2 coreR, in3 roomL, in4 roomR, in5 texL, in6 texR, in7 airL, in8 airR, in9 placeL, in10 placeR\n// out: out1 stageL, out2 stageR\n\nParam coreg_t(0.62);\nParam coreg_k(0);\nHistory h_coreg(0.62);\nParam roomg_t(300);\nParam roomg_k(0);\nHistory h_roomg(300);\nParam placeg_t(4);\nParam placeg_k(0);\nHistory h_placeg(4);\nParam tilt_t(2300);\nParam tilt_k(0);\nHistory h_tilt(2300);\nParam breath_t(0.9);\nParam breath_k(0);\nHistory h_breath(0.9);\nParam dry_t(0.89);\nParam dry_k(0);\nHistory h_dry(0.89);\nParam send_t(0.76);\nParam send_k(0);\nHistory h_send(0.76);\nParam wet_t(0.66);\nParam wet_k(0);\nHistory h_wet(0.66);\nParam pre_t(0.026);\nParam pre_k(0);\nHistory h_pre(0.026);\nParam rev_size_t(3);\nParam rev_size_k(0);\nHistory h_rev_size(3);\nParam rev_bright_t(3000);\nParam rev_bright_k(0);\nHistory h_rev_bright(3000);\nHistory bq1x1(0);\nHistory bq1x2(0);\nHistory bq1y1(0);\nHistory bq1y2(0);\nHistory bq2x1(0);\nHistory bq2x2(0);\nHistory bq2y1(0);\nHistory bq2y2(0);\nHistory bq3x1(0);\nHistory bq3x2(0);\nHistory bq3y1(0);\nHistory bq3y2(0);\nHistory bq3b0(0);\nHistory bq3b1(0);\nHistory bq3b2(0);\nHistory bq3a1(0);\nHistory bq3a2(0);\nHistory bq4x1(0);\nHistory bq4x2(0);\nHistory bq4y1(0);\nHistory bq4y2(0);\nHistory bq4b0(0);\nHistory bq4b1(0);\nHistory bq4b2(0);\nHistory bq4a1(0);\nHistory bq4a2(0);\nDelay pdl(19200);\nDelay pdr(19200);\nDelay fd0(9600);\nHistory fz0(0);\nDelay fd1(9600);\nHistory fz1(0);\nDelay fd2(9600);\nHistory fz2(0);\nDelay fd3(9600);\nHistory fz3(0);\nDelay fd4(9600);\nHistory fz4(0);\nDelay fd5(9600);\nHistory fz5(0);\nDelay fd6(9600);\nHistory fz6(0);\nDelay fd7(9600);\nHistory fz7(0);\nHistory rol(0);\nHistory ror(0);\nHistory inited(0);\n\nif (inited == 0) {\n  w0 = twopi * clamp(6500, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.5) / 20)); a0 = 1 + al;\n  bq3b0 = ((1 - cw) / 2) / a0; bq3b1 = (1 - cw) / a0; bq3b2 = ((1 - cw) / 2) / a0; bq3a1 = (-2 * cw) / a0; bq3a2 = (1 - al) / a0;\n  w0 = twopi * clamp(6500, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.5) / 20)); a0 = 1 + al;\n  bq4b0 = ((1 - cw) / 2) / a0; bq4b1 = (1 - cw) / a0; bq4b2 = ((1 - cw) / 2) / a0; bq4a1 = (-2 * cw) / a0; bq4a2 = (1 - al) / a0;\n  inited = 1;\n}\n\ncoreg = coreg_t + (h_coreg - coreg_t) * coreg_k; h_coreg = coreg;\nroomg = roomg_t + (h_roomg - roomg_t) * roomg_k; h_roomg = roomg;\nplaceg = placeg_t + (h_placeg - placeg_t) * placeg_k; h_placeg = placeg;\ntilt = tilt_t + (h_tilt - tilt_t) * tilt_k; h_tilt = tilt;\nbreath = breath_t + (h_breath - breath_t) * breath_k; h_breath = breath;\ndry = dry_t + (h_dry - dry_t) * dry_k; h_dry = dry;\nsend = send_t + (h_send - send_t) * send_k; h_send = send;\nwet = wet_t + (h_wet - wet_t) * wet_k; h_wet = wet;\npre = pre_t + (h_pre - pre_t) * pre_k; h_pre = pre;\nrev_size = rev_size_t + (h_rev_size - rev_size_t) * rev_size_k; h_rev_size = rev_size;\nrev_bright = rev_bright_t + (h_rev_bright - rev_bright_t) * rev_bright_k; h_rev_bright = rev_bright;\nsl = in1 * coreg + in3 * roomg + in5; sr = in2 * coreg + in4 * roomg + in6;\nw0 = twopi * clamp(tilt, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.5) / 20)); a0 = 1 + al;\nbq1b0 = ((1 - cw) / 2) / a0; bq1b1 = (1 - cw) / a0; bq1b2 = ((1 - cw) / 2) / a0; bq1a1 = (-2 * cw) / a0; bq1a2 = (1 - al) / a0;\nbq1y = bq1b0 * (sl) + bq1b1 * bq1x1 + bq1b2 * bq1x2 - bq1a1 * bq1y1 - bq1a2 * bq1y2;\nbq1x2 = bq1x1; bq1x1 = sl; bq1y2 = bq1y1; bq1y1 = bq1y;\nw0 = twopi * clamp(tilt, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.5) / 20)); a0 = 1 + al;\nbq2b0 = ((1 - cw) / 2) / a0; bq2b1 = (1 - cw) / a0; bq2b2 = ((1 - cw) / 2) / a0; bq2a1 = (-2 * cw) / a0; bq2a2 = (1 - al) / a0;\nbq2y = bq2b0 * (sr) + bq2b1 * bq2x1 + bq2b2 * bq2x2 - bq2a1 * bq2y1 - bq2a2 * bq2y2;\nbq2x2 = bq2x1; bq2x1 = sr; bq2y2 = bq2y1; bq2y1 = bq2y;\nbq3y = bq3b0 * (in9 * placeg) + bq3b1 * bq3x1 + bq3b2 * bq3x2 - bq3a1 * bq3y1 - bq3a2 * bq3y2;\nbq3x2 = bq3x1; bq3x1 = in9 * placeg; bq3y2 = bq3y1; bq3y1 = bq3y;\nbq4y = bq4b0 * (in10 * placeg) + bq4b1 * bq4x1 + bq4b2 * bq4x2 - bq4a1 * bq4y1 - bq4a2 * bq4y2;\nbq4x2 = bq4x1; bq4x1 = in10 * placeg; bq4y2 = bq4y1; bq4y1 = bq4y;\nbl = (bq1y + bq3y + in7) * breath; brr = (bq2y + bq4y + in8) * breath;\npdl.write(bl * send); pdr.write(brr * send); xl = pdl.read(pre * samplerate); xr = pdr.read(pre * samplerate);\nfdc = exp(-twopi * clamp(rev_bright * 3.0, 200, 16000) / samplerate);\nfo0 = fd0.read(0.0297 * samplerate); fo1 = fd1.read(0.0371 * samplerate); fo2 = fd2.read(0.0411 * samplerate); fo3 = fd3.read(0.0437 * samplerate); fo4 = fd4.read(0.0531 * samplerate); fo5 = fd5.read(0.0599 * samplerate); fo6 = fd6.read(0.0673 * samplerate); fo7 = fd7.read(0.0739 * samplerate);\nfz0v = (1 - fdc) * fo0 + fdc * fz0; fz0 = fz0v; fg0 = pow(10, -3 * 0.0297 / max(rev_size, 0.2)) * fz0v;\nfz1v = (1 - fdc) * fo1 + fdc * fz1; fz1 = fz1v; fg1 = pow(10, -3 * 0.0371 / max(rev_size, 0.2)) * fz1v;\nfz2v = (1 - fdc) * fo2 + fdc * fz2; fz2 = fz2v; fg2 = pow(10, -3 * 0.0411 / max(rev_size, 0.2)) * fz2v;\nfz3v = (1 - fdc) * fo3 + fdc * fz3; fz3 = fz3v; fg3 = pow(10, -3 * 0.0437 / max(rev_size, 0.2)) * fz3v;\nfz4v = (1 - fdc) * fo4 + fdc * fz4; fz4 = fz4v; fg4 = pow(10, -3 * 0.0531 / max(rev_size, 0.2)) * fz4v;\nfz5v = (1 - fdc) * fo5 + fdc * fz5; fz5 = fz5v; fg5 = pow(10, -3 * 0.0599 / max(rev_size, 0.2)) * fz5v;\nfz6v = (1 - fdc) * fo6 + fdc * fz6; fz6 = fz6v; fg6 = pow(10, -3 * 0.0673 / max(rev_size, 0.2)) * fz6v;\nfz7v = (1 - fdc) * fo7 + fdc * fz7; fz7 = fz7v; fg7 = pow(10, -3 * 0.0739 / max(rev_size, 0.2)) * fz7v;\nfd0.write(0.35355339 * (+ fg0 + fg1 + fg2 + fg3 + fg4 + fg5 + fg6 + fg7) + xl * 1.0);\nfd1.write(0.35355339 * (+ fg0 - fg1 + fg2 - fg3 + fg4 - fg5 + fg6 - fg7) + xr * 1.0);\nfd2.write(0.35355339 * (+ fg0 + fg1 - fg2 - fg3 + fg4 + fg5 - fg6 - fg7) + xl * 1.0);\nfd3.write(0.35355339 * (+ fg0 - fg1 - fg2 + fg3 + fg4 - fg5 - fg6 + fg7) + xr * 1.0);\nfd4.write(0.35355339 * (+ fg0 + fg1 + fg2 + fg3 - fg4 - fg5 - fg6 - fg7) + xl * 1.0);\nfd5.write(0.35355339 * (+ fg0 - fg1 + fg2 - fg3 - fg4 + fg5 - fg6 + fg7) + xr * 1.0);\nfd6.write(0.35355339 * (+ fg0 + fg1 - fg2 - fg3 - fg4 - fg5 + fg6 + fg7) + xl * 1.0);\nfd7.write(0.35355339 * (+ fg0 - fg1 - fg2 + fg3 - fg4 + fg5 + fg6 - fg7) + xr * 1.0);\nrvg = 0.6207877522951465 * pow(max(rev_size, 0.2), -0.8894791561697051); roc = exp(-twopi * clamp(rev_bright * 1.5, 200, 16000) / samplerate);\nrolv = (1 - roc) * (fo0 + fo2 + fo4 + fo6) + roc * rol; rorv = (1 - roc) * (fo1 + fo3 + fo5 + fo7) + roc * ror; rol = rolv; ror = rorv; rvl = rolv * rvg; rvr = rorv * rvg;\nout1 = bl * dry + rvl * wet; out2 = brr * dry + rvr * wet;\n",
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
     "id": "obj-63",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      330,
      646,
      560,
      46
     ],
     "text": "om.stage — the light (tilt), the breath's level, place and air, the reverb that follows the sun.",
     "fontsize": 9
    }
   },
   {
    "box": {
     "id": "obj-64",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "patching_rect": [
      330,
      710,
      260,
      22
     ],
     "outlettype": [
      "signal",
      "signal"
     ],
     "text": "gen~ @title om.master",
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
         "code": "// om.master.genexpr — ceiling, the lows centred (LR2 crossover), the low A's harmonics for small speakers, headroom, the limiter, the guard\n// Generated by tools/build_gen.py from the web engine's signal graph. Edit the builder, not this file.\n// Inputs and outputs are listed below. Params ending _t/_k are a target and its one-pole coefficient, sent by the planner.\n// in:  in1 stageL, in2 stageR\n// out: out1 outL, out2 outR\n\nHistory bq1x1(0);\nHistory bq1x2(0);\nHistory bq1y1(0);\nHistory bq1y2(0);\nHistory bq1b0(0);\nHistory bq1b1(0);\nHistory bq1b2(0);\nHistory bq1a1(0);\nHistory bq1a2(0);\nHistory bq2x1(0);\nHistory bq2x2(0);\nHistory bq2y1(0);\nHistory bq2y2(0);\nHistory bq2b0(0);\nHistory bq2b1(0);\nHistory bq2b2(0);\nHistory bq2a1(0);\nHistory bq2a2(0);\nHistory bq3x1(0);\nHistory bq3x2(0);\nHistory bq3y1(0);\nHistory bq3y2(0);\nHistory bq3b0(0);\nHistory bq3b1(0);\nHistory bq3b2(0);\nHistory bq3a1(0);\nHistory bq3a2(0);\nHistory bq4x1(0);\nHistory bq4x2(0);\nHistory bq4y1(0);\nHistory bq4y2(0);\nHistory bq4b0(0);\nHistory bq4b1(0);\nHistory bq4b2(0);\nHistory bq4a1(0);\nHistory bq4a2(0);\nHistory bq5x1(0);\nHistory bq5x2(0);\nHistory bq5y1(0);\nHistory bq5y2(0);\nHistory bq5b0(0);\nHistory bq5b1(0);\nHistory bq5b2(0);\nHistory bq5a1(0);\nHistory bq5a2(0);\nHistory bq6x1(0);\nHistory bq6x2(0);\nHistory bq6y1(0);\nHistory bq6y2(0);\nHistory bq6b0(0);\nHistory bq6b1(0);\nHistory bq6b2(0);\nHistory bq6a1(0);\nHistory bq6a2(0);\nHistory bq7x1(0);\nHistory bq7x2(0);\nHistory bq7y1(0);\nHistory bq7y2(0);\nHistory bq7b0(0);\nHistory bq7b1(0);\nHistory bq7b2(0);\nHistory bq7a1(0);\nHistory bq7a2(0);\nHistory bq8x1(0);\nHistory bq8x2(0);\nHistory bq8y1(0);\nHistory bq8y2(0);\nHistory bq8b0(0);\nHistory bq8b1(0);\nHistory bq8b2(0);\nHistory bq8a1(0);\nHistory bq8a2(0);\nHistory bq9x1(0);\nHistory bq9x2(0);\nHistory bq9y1(0);\nHistory bq9y2(0);\nHistory bq9b0(0);\nHistory bq9b1(0);\nHistory bq9b2(0);\nHistory bq9a1(0);\nHistory bq9a2(0);\nHistory bq10x1(0);\nHistory bq10x2(0);\nHistory bq10y1(0);\nHistory bq10y2(0);\nHistory bq10b0(0);\nHistory bq10b1(0);\nHistory bq10b2(0);\nHistory bq10a1(0);\nHistory bq10a2(0);\nParam headroom_t(0.2);\nParam headroom_k(0);\nHistory h_headroom(0.2);\nHistory lmdet(1);\nHistory lmg(1);\nHistory lmrate(1);\nHistory lmdes(1);\nHistory lmmaxd(-1);\nHistory lmcnt(0);\nDelay lmdl(4800);\nDelay lmdr(4800);\nHistory inited(0);\n\nif (inited == 0) {\n  w0 = twopi * clamp(9000, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.6) / 20)); a0 = 1 + al;\n  bq1b0 = ((1 - cw) / 2) / a0; bq1b1 = (1 - cw) / a0; bq1b2 = ((1 - cw) / 2) / a0; bq1a1 = (-2 * cw) / a0; bq1a2 = (1 - al) / a0;\n  w0 = twopi * clamp(9000, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.6) / 20)); a0 = 1 + al;\n  bq2b0 = ((1 - cw) / 2) / a0; bq2b1 = (1 - cw) / a0; bq2b2 = ((1 - cw) / 2) / a0; bq2a1 = (-2 * cw) / a0; bq2a2 = (1 - al) / a0;\n  w0 = twopi * clamp(9000, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.6) / 20)); a0 = 1 + al;\n  bq3b0 = ((1 - cw) / 2) / a0; bq3b1 = (1 - cw) / a0; bq3b2 = ((1 - cw) / 2) / a0; bq3a1 = (-2 * cw) / a0; bq3a2 = (1 - al) / a0;\n  w0 = twopi * clamp(9000, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.6) / 20)); a0 = 1 + al;\n  bq4b0 = ((1 - cw) / 2) / a0; bq4b1 = (1 - cw) / a0; bq4b2 = ((1 - cw) / 2) / a0; bq4a1 = (-2 * cw) / a0; bq4a2 = (1 - al) / a0;\n  w0 = twopi * clamp(120, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.5) / 20)); a0 = 1 + al;\n  bq5b0 = ((1 - cw) / 2) / a0; bq5b1 = (1 - cw) / a0; bq5b2 = ((1 - cw) / 2) / a0; bq5a1 = (-2 * cw) / a0; bq5a2 = (1 - al) / a0;\n  w0 = twopi * clamp(120, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.5) / 20)); a0 = 1 + al;\n  bq6b0 = ((1 - cw) / 2) / a0; bq6b1 = (1 - cw) / a0; bq6b2 = ((1 - cw) / 2) / a0; bq6a1 = (-2 * cw) / a0; bq6a2 = (1 - al) / a0;\n  w0 = twopi * clamp(120, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.5) / 20)); a0 = 1 + al;\n  bq7b0 = ((1 + cw) / 2) / a0; bq7b1 = (-(1 + cw)) / a0; bq7b2 = ((1 + cw) / 2) / a0; bq7a1 = (-2 * cw) / a0; bq7a2 = (1 - al) / a0;\n  w0 = twopi * clamp(120, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.5) / 20)); a0 = 1 + al;\n  bq8b0 = ((1 + cw) / 2) / a0; bq8b1 = (-(1 + cw)) / a0; bq8b2 = ((1 + cw) / 2) / a0; bq8a1 = (-2 * cw) / a0; bq8a2 = (1 - al) / a0;\n  w0 = twopi * clamp(100, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.6) / 20)); a0 = 1 + al;\n  bq9b0 = ((1 + cw) / 2) / a0; bq9b1 = (-(1 + cw)) / a0; bq9b2 = ((1 + cw) / 2) / a0; bq9a1 = (-2 * cw) / a0; bq9a2 = (1 - al) / a0;\n  w0 = twopi * clamp(420, 1, samplerate * 0.499) / samplerate; cw = cos(w0); al = sin(w0) / (2 * pow(10, (0.6) / 20)); a0 = 1 + al;\n  bq10b0 = ((1 - cw) / 2) / a0; bq10b1 = (1 - cw) / a0; bq10b2 = ((1 - cw) / 2) / a0; bq10a1 = (-2 * cw) / a0; bq10a2 = (1 - al) / a0;\n  inited = 1;\n}\n\nbq1y = bq1b0 * (in1) + bq1b1 * bq1x1 + bq1b2 * bq1x2 - bq1a1 * bq1y1 - bq1a2 * bq1y2;\nbq1x2 = bq1x1; bq1x1 = in1; bq1y2 = bq1y1; bq1y1 = bq1y;\nbq2y = bq2b0 * (bq1y) + bq2b1 * bq2x1 + bq2b2 * bq2x2 - bq2a1 * bq2y1 - bq2a2 * bq2y2;\nbq2x2 = bq2x1; bq2x1 = bq1y; bq2y2 = bq2y1; bq2y1 = bq2y;\nbq3y = bq3b0 * (in2) + bq3b1 * bq3x1 + bq3b2 * bq3x2 - bq3a1 * bq3y1 - bq3a2 * bq3y2;\nbq3x2 = bq3x1; bq3x1 = in2; bq3y2 = bq3y1; bq3y1 = bq3y;\nbq4y = bq4b0 * (bq3y) + bq4b1 * bq4x1 + bq4b2 * bq4x2 - bq4a1 * bq4y1 - bq4a2 * bq4y2;\nbq4x2 = bq4x1; bq4x1 = bq3y; bq4y2 = bq4y1; bq4y1 = bq4y;\nbq5y = bq5b0 * (bq2y) + bq5b1 * bq5x1 + bq5b2 * bq5x2 - bq5a1 * bq5y1 - bq5a2 * bq5y2;\nbq5x2 = bq5x1; bq5x1 = bq2y; bq5y2 = bq5y1; bq5y1 = bq5y;\nbq6y = bq6b0 * (bq4y) + bq6b1 * bq6x1 + bq6b2 * bq6x2 - bq6a1 * bq6y1 - bq6a2 * bq6y2;\nbq6x2 = bq6x1; bq6x1 = bq4y; bq6y2 = bq6y1; bq6y1 = bq6y;\nbq7y = bq7b0 * (bq2y) + bq7b1 * bq7x1 + bq7b2 * bq7x2 - bq7a1 * bq7y1 - bq7a2 * bq7y2;\nbq7x2 = bq7x1; bq7x1 = bq2y; bq7y2 = bq7y1; bq7y1 = bq7y;\nbq8y = bq8b0 * (bq4y) + bq8b1 * bq8x1 + bq8b2 * bq8x2 - bq8a1 * bq8y1 - bq8a2 * bq8y2;\nbq8x2 = bq8x1; bq8x1 = bq4y; bq8y2 = bq8y1; bq8y1 = bq8y;\nmono = 0.5 * (bq5y + bq6y); hx = clamp(mono, -1, 1); hs = tanh(hx * 4) - hx * 0.6;\nbq9y = bq9b0 * (hs) + bq9b1 * bq9x1 + bq9b2 * bq9x2 - bq9a1 * bq9y1 - bq9a2 * bq9y2;\nbq9x2 = bq9x1; bq9x1 = hs; bq9y2 = bq9y1; bq9y1 = bq9y;\nbq10y = bq10b0 * (bq9y) + bq10b1 * bq10x1 + bq10b2 * bq10x2 - bq10a1 * bq10y1 - bq10a2 * bq10y2;\nbq10x2 = bq10x1; bq10x1 = bq9y; bq10y2 = bq10y1; bq10y1 = bq10y;\nheadroom = headroom_t + (h_headroom - headroom_t) * headroom_k; h_headroom = headroom;\nml = (-bq7y + mono + 0.2 * bq10y) * headroom; mr = (-bq8y + mono + 0.2 * bq10y) * headroom;\n// compressor lm: threshold -6 dB, knee 1, ratio 20, attack 0.002, release 0.25 (Chromium's algorithm, makeup 1.4547)\nlmc = lmcnt; lmr = lmrate; lmd = lmdes; lmmd = lmmaxd;\nif (lmc <= 0) { lmc = 32; lmdg = clamp(lmdet, 0.000001, 1); lmsd = asin(lmdg) / halfpi; lmdiff = 20 * log10(max(lmg, 0.000001) / max(lmsd, 0.000001)); if (lmsd > lmg) { lmmd = -1; lmxx = 0.25 * (clamp(lmdiff, -12, 0) + 12); lmrf = 0.25 * samplerate * ((lmxx < 1) ? mix(0.09, 0.16, lmxx) : ((lmxx < 2) ? mix(0.16, 0.42, lmxx - 1) : mix(0.42, 0.98, lmxx - 2))); lmr = pow(10, (5 / lmrf) / 20); } else { if (lmmd == -1 || lmmd < lmdiff) { lmmd = lmdiff; } lmeff = max(0.5, lmmd); lmr = 1 - pow(0.25 / lmeff, 1 / (max(0.001, 0.002) * samplerate)); } lmd = lmsd; }\nlmcnt = lmc - 1; lmrate = lmr; lmdes = lmd; lmmaxd = lmmd;\nlmin = max(abs(ml), abs(mr));\nlmsh = 0;\nif (lmin < 0.5623413251903491) { lmsh = (lmin < 0.5011872336272722) ? lmin : (0.5011872336272722 + (1 - exp(-50.027858395173055 * (lmin - 0.5011872336272722))) / 50.027858395173055); } else { lmsh = pow(10, (-5.6759533965253866 + 0.05 * (20 * log10(lmin) - -5)) / 20); }\nlmatt = (lmin <= 0.0001) ? 1 : lmsh / lmin; lmadb = max(2, -20 * log10(lmatt)); lmsrr = pow(10, (lmadb / (0.0025 * samplerate)) / 20) - 1; lmdv = lmdet + (lmatt - lmdet) * ((lmatt > lmdet) ? lmsrr : 1); lmdet = min(1, lmdv);\nlmgv = (lmr < 1) ? (lmg + (lmd - lmg) * lmr) : min(1, lmg * lmr); lmg = lmgv;\nlmtot = 1.4547172941383701 * sin(halfpi * lmgv);\nlmdl.write(ml); lmdr.write(mr); lmol = lmdl.read(floor(0.006 * samplerate)) * lmtot; lmor = lmdr.read(floor(0.006 * samplerate)) * lmtot;\nout1 = tanh(clamp(lmol * 0.9, -1, 1) * 1.15) * 0.98; out2 = tanh(clamp(lmor * 0.9, -1, 1) * 1.15) * 0.98;\n",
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
     "id": "obj-65",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      330,
      736,
      560,
      46
     ],
     "text": "om.master — lows centred, the low A's harmonics for small speakers, headroom, limiter, guard.",
     "fontsize": 9
    }
   },
   {
    "box": {
     "id": "obj-66",
     "maxclass": "dial",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      900,
      700,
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
     "id": "obj-67",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      946,
      710,
      80,
      18
     ],
     "text": "Volume dB",
     "fontsize": 10
    }
   },
   {
    "box": {
     "id": "obj-68",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      900,
      674,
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
     "id": "obj-69",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      900,
      746,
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
     "id": "obj-70",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      900,
      772,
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
     "id": "obj-71",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "patching_rect": [
      900,
      798,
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
     "id": "obj-72",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      330,
      780,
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
     "numoutlets": 1,
     "patching_rect": [
      420,
      780,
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
     "id": "obj-74",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 0,
     "patching_rect": [
      330,
      840,
      140,
      22
     ],
     "text": "dac~ 1 2"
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
      820,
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
     "maxclass": "meter~",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      500,
      836,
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
     "id": "obj-77",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 3,
     "patching_rect": [
      600,
      780,
      160,
      22
     ],
     "outlettype": [
      "signal",
      "signal",
      "signal"
     ],
     "text": "gen~ @title om.meter",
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
     "id": "obj-78",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      600,
      812,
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
     "id": "obj-79",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      600,
      840,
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
     "id": "obj-80",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      600,
      866,
      110,
      18
     ],
     "text": "LUFS momentary",
     "fontsize": 9
    }
   },
   {
    "box": {
     "id": "obj-81",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      720,
      812,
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
     "id": "obj-82",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      720,
      840,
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
     "id": "obj-83",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      720,
      866,
      110,
      18
     ],
     "text": "LUFS since start",
     "fontsize": 9
    }
   },
   {
    "box": {
     "id": "obj-84",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      840,
      812,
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
     "id": "obj-85",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      840,
      840,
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
     "id": "obj-86",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      840,
      866,
      110,
      18
     ],
     "text": "peak dBFS",
     "fontsize": 9
    }
   },
   {
    "box": {
     "id": "obj-87",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      600,
      892,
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
     "id": "obj-88",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      600,
      920,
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
     "id": "obj-89",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      710,
      920,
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
     "id": "obj-90",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      734,
      920,
      100,
      18
     ],
     "text": "reset the meter",
     "fontsize": 9
    }
   },
   {
    "box": {
     "id": "obj-91",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      30,
      820,
      128,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "open om_take.wav"
    }
   },
   {
    "box": {
     "id": "obj-92",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      30,
      850,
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
     "id": "obj-93",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      56,
      850,
      250,
      34
     ],
     "text": "Record a take (before the volume): open, then toggle on; off to finish. Send it back with the hour.",
     "fontsize": 10
    }
   },
   {
    "box": {
     "id": "obj-94",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      30,
      890,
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
     "id": "obj-95",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 0,
     "patching_rect": [
      1040,
      300,
      100,
      22
     ],
     "outlettype": [],
     "text": "p om.memory",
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
       100,
       100,
       520,
       200
      ],
      "boxes": [
       {
        "box": {
         "id": "obj-1",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20,
          20,
          460,
          80
         ],
         "text": "om.memory — an open gate (author, Dec 2026). The engine does not recall or replay its own past. This slot stays empty until the author decides; nothing is connected here.",
         "fontsize": 12
        }
       }
      ],
      "lines": []
     }
    }
   },
   {
    "box": {
     "id": "obj-96",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      30,
      960,
      900,
      20
     ],
     "text": "Register: R1 measured (sun, clock, 節氣) · R2 tradition (時辰, 節氣 names) · R3 design (every mapping to sound) · R4 hypothesis (none sounds). No health claims: a way of listening, not medicine.",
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
      "obj-16",
      0
     ],
     "destination": [
      "obj-14",
      0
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
      "obj-17",
      0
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
      "obj-19",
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
      "obj-22",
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
      "obj-23",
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
      "obj-26",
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
      "obj-24",
      0
     ],
     "destination": [
      "obj-27",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-24",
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
      "obj-39",
      0
     ],
     "destination": [
      "obj-37",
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
      "obj-40",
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
      "obj-45",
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
      "obj-3",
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
      "obj-48",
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
      7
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
      "obj-51",
      0
     ],
     "destination": [
      "obj-50",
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
      "obj-52",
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
      "obj-54",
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
      "obj-56",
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
      "obj-58",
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
      "obj-60",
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
      "obj-62",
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
      "obj-64",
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
      "obj-54",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-52",
      1
     ],
     "destination": [
      "obj-54",
      1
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
      "obj-62",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-52",
      1
     ],
     "destination": [
      "obj-62",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-54",
      0
     ],
     "destination": [
      "obj-62",
      2
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-54",
      1
     ],
     "destination": [
      "obj-62",
      3
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-56",
      0
     ],
     "destination": [
      "obj-62",
      4
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-56",
      1
     ],
     "destination": [
      "obj-62",
      5
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-58",
      0
     ],
     "destination": [
      "obj-62",
      6
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-58",
      1
     ],
     "destination": [
      "obj-62",
      7
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-60",
      0
     ],
     "destination": [
      "obj-62",
      8
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-60",
      1
     ],
     "destination": [
      "obj-62",
      9
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-62",
      0
     ],
     "destination": [
      "obj-64",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-62",
      1
     ],
     "destination": [
      "obj-64",
      1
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
      "obj-66",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-66",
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
      "obj-70",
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
      "obj-64",
      0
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
      "obj-64",
      1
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
      "obj-71",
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
      1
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
      "obj-74",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-73",
      0
     ],
     "destination": [
      "obj-74",
      1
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
      "obj-73",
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
      "obj-64",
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
      "obj-64",
      1
     ],
     "destination": [
      "obj-77",
      1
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
      "obj-78",
      0
     ],
     "destination": [
      "obj-79",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-77",
      1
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
      "obj-81",
      0
     ],
     "destination": [
      "obj-82",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-77",
      2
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
      "obj-84",
      0
     ],
     "destination": [
      "obj-85",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-89",
      0
     ],
     "destination": [
      "obj-88",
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
      "obj-77",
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
      "obj-94",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-92",
      0
     ],
     "destination": [
      "obj-94",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-64",
      0
     ],
     "destination": [
      "obj-94",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-64",
      1
     ],
     "destination": [
      "obj-94",
      1
     ]
    }
   }
  ]
 }
}