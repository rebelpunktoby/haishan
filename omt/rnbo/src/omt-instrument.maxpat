{
 "patcher": {
  "fileversion": 1,
  "appversion": {
   "major": 8,
   "minor": 6,
   "revision": 0,
   "architecture": "x64",
   "modernui": 1
  },
  "classnamespace": "box",
  "rect": [
   60,
   60,
   980,
   640
  ],
  "gridsize": [
   15,
   15
  ],
  "boxes": [
   {
    "box": {
     "id": "title",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      15,
      900,
      34
     ],
     "text": "OMT instrument · harness — the Motion page (Chrome, ?midi=1, IAC Driver) plays rnbo~. Turn on audio with the speaker. Double-click rnbo~ to design. Export: see omt/rnbo/CONTRACT.md",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "c0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      20,
      70,
      76,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "ctlin 37 1"
    }
   },
   {
    "box": {
     "id": "s0",
     "maxclass": "newobj",
     "numinlets": 6,
     "numoutlets": 1,
     "patching_rect": [
      20,
      100,
      76,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "scale 0 127 0.0 1.0"
    }
   },
   {
    "box": {
     "id": "q0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      20,
      130,
      76,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend energy"
    }
   },
   {
    "box": {
     "id": "c1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      102,
      70,
      76,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "ctlin 36 1"
    }
   },
   {
    "box": {
     "id": "s1",
     "maxclass": "newobj",
     "numinlets": 6,
     "numoutlets": 1,
     "patching_rect": [
      102,
      100,
      76,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "scale 0 127 0.0 1.0"
    }
   },
   {
    "box": {
     "id": "q1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      102,
      130,
      76,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend follow"
    }
   },
   {
    "box": {
     "id": "c2",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      184,
      70,
      76,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "ctlin 20 1"
    }
   },
   {
    "box": {
     "id": "s2",
     "maxclass": "newobj",
     "numinlets": 6,
     "numoutlets": 1,
     "patching_rect": [
      184,
      100,
      76,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "scale 0 127 0.0 1.0"
    }
   },
   {
    "box": {
     "id": "q2",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      184,
      130,
      76,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend form"
    }
   },
   {
    "box": {
     "id": "c3",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      266,
      70,
      76,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "ctlin 24 1"
    }
   },
   {
    "box": {
     "id": "s3",
     "maxclass": "newobj",
     "numinlets": 6,
     "numoutlets": 1,
     "patching_rect": [
      266,
      100,
      76,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "scale 0 127 0.0 1.0"
    }
   },
   {
    "box": {
     "id": "q3",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      266,
      130,
      76,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend still"
    }
   },
   {
    "box": {
     "id": "c4",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      348,
      70,
      76,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "ctlin 22 1"
    }
   },
   {
    "box": {
     "id": "s4",
     "maxclass": "newobj",
     "numinlets": 6,
     "numoutlets": 1,
     "patching_rect": [
      348,
      100,
      76,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "scale 0 127 0.0 1.0"
    }
   },
   {
    "box": {
     "id": "q4",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      348,
      130,
      76,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend height"
    }
   },
   {
    "box": {
     "id": "c5",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      430,
      70,
      76,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "ctlin 23 1"
    }
   },
   {
    "box": {
     "id": "s5",
     "maxclass": "newobj",
     "numinlets": 6,
     "numoutlets": 1,
     "patching_rect": [
      430,
      100,
      76,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "scale 0 127 -1.0 1.0"
    }
   },
   {
    "box": {
     "id": "q5",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      430,
      130,
      76,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend pan"
    }
   },
   {
    "box": {
     "id": "c6",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      512,
      70,
      76,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "ctlin 25 1"
    }
   },
   {
    "box": {
     "id": "s6",
     "maxclass": "newobj",
     "numinlets": 6,
     "numoutlets": 1,
     "patching_rect": [
      512,
      100,
      76,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "scale 0 127 0.0 1.0"
    }
   },
   {
    "box": {
     "id": "q6",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      512,
      130,
      76,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend storm"
    }
   },
   {
    "box": {
     "id": "c7",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      594,
      70,
      76,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "ctlin 35 1"
    }
   },
   {
    "box": {
     "id": "s7",
     "maxclass": "newobj",
     "numinlets": 6,
     "numoutlets": 1,
     "patching_rect": [
      594,
      100,
      76,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "scale 0 127 0.0 1.0"
    }
   },
   {
    "box": {
     "id": "q7",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      594,
      130,
      76,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend edge"
    }
   },
   {
    "box": {
     "id": "c8",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      676,
      70,
      76,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "ctlin 39 1"
    }
   },
   {
    "box": {
     "id": "s8",
     "maxclass": "newobj",
     "numinlets": 6,
     "numoutlets": 1,
     "patching_rect": [
      676,
      100,
      76,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "scale 0 127 0.0 1.0"
    }
   },
   {
    "box": {
     "id": "q8",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      676,
      130,
      76,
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
     "id": "c9",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      758,
      70,
      76,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "ctlin 40 1"
    }
   },
   {
    "box": {
     "id": "s9",
     "maxclass": "newobj",
     "numinlets": 6,
     "numoutlets": 1,
     "patching_rect": [
      758,
      100,
      76,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "scale 0 127 40.0 140.0"
    }
   },
   {
    "box": {
     "id": "q9",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      758,
      130,
      76,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend pulse"
    }
   },
   {
    "box": {
     "id": "c10",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      840,
      70,
      76,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "ctlin 41 1"
    }
   },
   {
    "box": {
     "id": "s10",
     "maxclass": "newobj",
     "numinlets": 6,
     "numoutlets": 1,
     "patching_rect": [
      840,
      100,
      76,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "scale 0 127 0.0 1.0"
    }
   },
   {
    "box": {
     "id": "q10",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      840,
      130,
      76,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend level"
    }
   },
   {
    "box": {
     "id": "cr",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      922,
      70,
      76,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "ctlin 42 1"
    }
   },
   {
    "box": {
     "id": "sr",
     "maxclass": "newobj",
     "numinlets": 6,
     "numoutlets": 1,
     "patching_rect": [
      922,
      100,
      76,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "scale 0 127 420. 460."
    }
   },
   {
    "box": {
     "id": "dr",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      922,
      130,
      40,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "/ 8."
    }
   },
   {
    "box": {
     "id": "qr",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      922,
      160,
      80,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend root"
    }
   },
   {
    "box": {
     "id": "cw",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      20,
      210,
      76,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "ctlin 27 1"
    }
   },
   {
    "box": {
     "id": "tw",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 5,
     "patching_rect": [
      20,
      240,
      140,
      22
     ],
     "outlettype": [
      "",
      "",
      "",
      "",
      ""
     ],
     "text": "t i i i i i"
    }
   },
   {
    "box": {
     "id": "nw",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      180,
      240,
      420,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "expr 1./sqrt(max(1, (($i1>>0)&1)+(($i1>>1)&1)+(($i1>>2)&1)+(($i1>>3)&1)))"
    }
   },
   {
    "box": {
     "id": "bw0",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      20,
      300,
      130,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "expr (($i1>>0)&1)*$f2"
    }
   },
   {
    "box": {
     "id": "qw0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      20,
      330,
      100,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend ground"
    }
   },
   {
    "box": {
     "id": "bw1",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      170,
      300,
      130,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "expr (($i1>>1)&1)*$f2"
    }
   },
   {
    "box": {
     "id": "qw1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      170,
      330,
      100,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend water"
    }
   },
   {
    "box": {
     "id": "bw2",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      320,
      300,
      130,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "expr (($i1>>2)&1)*$f2"
    }
   },
   {
    "box": {
     "id": "qw2",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      320,
      330,
      100,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend fire"
    }
   },
   {
    "box": {
     "id": "bw3",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      470,
      300,
      130,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "expr (($i1>>3)&1)*$f2"
    }
   },
   {
    "box": {
     "id": "qw3",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      470,
      330,
      100,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend wind"
    }
   },
   {
    "box": {
     "id": "ni",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      660,
      210,
      70,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "notein 3"
    }
   },
   {
    "box": {
     "id": "sv",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "patching_rect": [
      700,
      240,
      50,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "sel 0"
    }
   },
   {
    "box": {
     "id": "tv",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      700,
      270,
      50,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "t b f"
    }
   },
   {
    "box": {
     "id": "dv",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      760,
      300,
      50,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "/ 127."
    }
   },
   {
    "box": {
     "id": "qa",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      760,
      330,
      100,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend hitamt"
    }
   },
   {
    "box": {
     "id": "bt",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      620,
      270,
      24,
      24
     ],
     "outlettype": [
      "bang"
     ]
    }
   },
   {
    "box": {
     "id": "ct",
     "maxclass": "newobj",
     "numinlets": 3,
     "numoutlets": 4,
     "patching_rect": [
      660,
      300,
      70,
      22
     ],
     "outlettype": [
      "",
      "",
      "",
      ""
     ],
     "text": "counter"
    }
   },
   {
    "box": {
     "id": "qh",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      660,
      330,
      80,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend hit"
    }
   },
   {
    "box": {
     "id": "cm2",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      560,
      300,
      100,
      20
     ],
     "text": "strike (or click)"
    }
   },
   {
    "box": {
     "id": "lb",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      20,
      390,
      70,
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
     "id": "df",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      20,
      420,
      520,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "root 55, pulse 80, ground 1, level 1, height 0.5, room 0.7, edge 0.4, hitamt 0.6"
    }
   },
   {
    "box": {
     "id": "cm3",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      580,
      390,
      260,
      20
     ],
     "text": "by hand: drag a number, then send it"
    }
   },
   {
    "box": {
     "id": "fn0",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      580,
      420,
      60,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "minimum": 0.0,
     "maximum": 1.0,
     "format": 6
    }
   },
   {
    "box": {
     "id": "fp0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      580,
      450,
      66,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend energy"
    }
   },
   {
    "box": {
     "id": "fn1",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      650,
      420,
      60,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "minimum": 0.0,
     "maximum": 1.0,
     "format": 6
    }
   },
   {
    "box": {
     "id": "fp1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      650,
      450,
      66,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend follow"
    }
   },
   {
    "box": {
     "id": "fn2",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      720,
      420,
      60,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "minimum": 0.0,
     "maximum": 1.0,
     "format": 6
    }
   },
   {
    "box": {
     "id": "fp2",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      720,
      450,
      66,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend form"
    }
   },
   {
    "box": {
     "id": "fn3",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      790,
      420,
      60,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "minimum": 0.0,
     "maximum": 1.0,
     "format": 6
    }
   },
   {
    "box": {
     "id": "fp3",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      790,
      450,
      66,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend still"
    }
   },
   {
    "box": {
     "id": "fn4",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      860,
      420,
      60,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "minimum": 0.0,
     "maximum": 1.0,
     "format": 6
    }
   },
   {
    "box": {
     "id": "fp4",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      860,
      450,
      66,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend storm"
    }
   },
   {
    "box": {
     "id": "rnbo",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      20,
      490,
      300,
      22
     ],
     "outlettype": [
      "signal",
      "signal",
      "list"
     ],
     "text": "rnbo~",
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 8,
       "minor": 6,
       "revision": 0,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "rnbo",
      "rect": [
       80,
       80,
       960,
       780
      ],
      "gridsize": [
       15,
       15
      ],
      "boxes": [
       {
        "box": {
         "id": "p0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          20,
          20,
          140,
          22
         ],
         "outlettype": [
          "",
          ""
         ],
         "text": "param energy @value 0 @min 0 @max 1"
        }
       },
       {
        "box": {
         "id": "p1",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          170,
          20,
          140,
          22
         ],
         "outlettype": [
          "",
          ""
         ],
         "text": "param follow @value 0 @min 0 @max 1"
        }
       },
       {
        "box": {
         "id": "p2",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          320,
          20,
          140,
          22
         ],
         "outlettype": [
          "",
          ""
         ],
         "text": "param form @value 0 @min 0 @max 1"
        }
       },
       {
        "box": {
         "id": "p3",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          470,
          20,
          140,
          22
         ],
         "outlettype": [
          "",
          ""
         ],
         "text": "param still @value 0 @min 0 @max 1"
        }
       },
       {
        "box": {
         "id": "p4",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          620,
          20,
          140,
          22
         ],
         "outlettype": [
          "",
          ""
         ],
         "text": "param height @value 0.5 @min 0 @max 1"
        }
       },
       {
        "box": {
         "id": "p5",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          770,
          20,
          140,
          22
         ],
         "outlettype": [
          "",
          ""
         ],
         "text": "param pan @value 0 @min -1 @max 1"
        }
       },
       {
        "box": {
         "id": "p6",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          20,
          56,
          140,
          22
         ],
         "outlettype": [
          "",
          ""
         ],
         "text": "param storm @value 0 @min 0 @max 1"
        }
       },
       {
        "box": {
         "id": "p7",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          170,
          56,
          140,
          22
         ],
         "outlettype": [
          "",
          ""
         ],
         "text": "param edge @value 0.4 @min 0 @max 1"
        }
       },
       {
        "box": {
         "id": "p8",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          320,
          56,
          140,
          22
         ],
         "outlettype": [
          "",
          ""
         ],
         "text": "param room @value 0.7 @min 0 @max 1"
        }
       },
       {
        "box": {
         "id": "p9",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          470,
          56,
          140,
          22
         ],
         "outlettype": [
          "",
          ""
         ],
         "text": "param pulse @value 80 @min 4 @max 200"
        }
       },
       {
        "box": {
         "id": "p10",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          620,
          56,
          140,
          22
         ],
         "outlettype": [
          "",
          ""
         ],
         "text": "param root @value 55 @min 20 @max 880"
        }
       },
       {
        "box": {
         "id": "p11",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          770,
          56,
          140,
          22
         ],
         "outlettype": [
          "",
          ""
         ],
         "text": "param ground @value 1 @min 0 @max 1"
        }
       },
       {
        "box": {
         "id": "p12",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          20,
          92,
          140,
          22
         ],
         "outlettype": [
          "",
          ""
         ],
         "text": "param water @value 0 @min 0 @max 1"
        }
       },
       {
        "box": {
         "id": "p13",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          170,
          92,
          140,
          22
         ],
         "outlettype": [
          "",
          ""
         ],
         "text": "param fire @value 0 @min 0 @max 1"
        }
       },
       {
        "box": {
         "id": "p14",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          320,
          92,
          140,
          22
         ],
         "outlettype": [
          "",
          ""
         ],
         "text": "param wind @value 0 @min 0 @max 1"
        }
       },
       {
        "box": {
         "id": "p15",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          470,
          92,
          140,
          22
         ],
         "outlettype": [
          "",
          ""
         ],
         "text": "param level @value 1 @min 0 @max 1"
        }
       },
       {
        "box": {
         "id": "p16",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          620,
          92,
          140,
          22
         ],
         "outlettype": [
          "",
          ""
         ],
         "text": "param hit @value 0 @min 0 @max 100000000"
        }
       },
       {
        "box": {
         "id": "p17",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          770,
          92,
          140,
          22
         ],
         "outlettype": [
          "",
          ""
         ],
         "text": "param hitamt @value 0.6 @min 0 @max 1"
        }
       },
       {
        "box": {
         "id": "cb",
         "maxclass": "codebox~",
         "numinlets": 18,
         "numoutlets": 2,
         "patching_rect": [
          20,
          140,
          900,
          560
         ],
         "outlettype": [
          "signal",
          "signal"
         ],
         "code": "// OMT instrument · voice v0.3 (RNBO codebox~)\n// One instrument, two drivers: parameters follow omt/rnbo/CONTRACT.md.\n// Layers: bed (four world ladders, drifting and beating) · line (phrases with gestures and rests) · strike (a bell per world)\n// · storm (pitched grains on Euclidean 16ths) · edge (fold). `room` sets stereo width; the hall comes after the patch.\n\n@state seed = 12345;\n@state sEn = 0;\n@state sFol = 0;\n@state sForm = 0;\n@state sStill = 0;\n@state sH = 0.5;\n@state sPan = 0;\n@state sStorm = 0;\n@state sEdge = 0.4;\n@state sRoom = 0.7;\n@state sPulse = 80;\n@state sRoot = 55;\n@state sW0 = 1;\n@state sW1 = 0;\n@state sW2 = 0;\n@state sW3 = 0;\n@state sLvl = 0;\n@state breathPh = 0;\n@state lf0 = 0;\n@state lf1 = 0.25;\n@state lf2 = 0.5;\n@state lf3 = 0.75;\n@state pumpS = 1;\n@state e8 = 0;\n@state eStep = 0;\n@state barLeft = 0;\n@state durLeft = 0;\n@state phLeft = 0;\n@state restLeft = 0;\n@state gest = 0;\n@state nIdx = 0;\n@state lpi = 2;\n@state loc = 0;\n@state cd1 = 2;\n@state cd2 = -1;\n@state mFirst = 2;\n@state mD1 = 0;\n@state mD2 = 0;\n@state lnPend = 0;\n@state lnJit = 0;\n@state vT1 = 1;\n@state vT2 = 0;\n@state vT3 = 0;\n@state vT4 = 0;\n@state vT5 = 0;\n@state vS0 = 1;\n@state vS1 = 0;\n@state vS2 = 0;\n@state vS3 = 0;\n@state vS4 = 0;\n@state vS5 = 0;\n@state lineF = 220;\n@state lineT = 220;\n@state lineEnv = 0;\n@state lineAmp = 0;\n@state lineDec = 0.9999;\n@state lineVel = 0.7;\n@state linePh = 0;\n@state linePan = 0;\n@state sixPh = 0;\n@state sixStep = 0;\n@state gEnv = 0;\n@state gDec = 0.999;\n@state gS = 0;\n@state shPh = 0;\n@state nzH = 0;\n@state fcA = 800;\n@state fcB = 1200;\n@state sfA = 800;\n@state sfB = 1200;\n@state lowA = 0;\n@state bandA = 0;\n@state lowB = 0;\n@state bandB = 0;\n@state lastHit = 0;\n@state bv = 0;\n@state tE = 0;\n@state tD = 0.99;\n@state tLP = 0;\n@state tPan = 0;\n@state dcxL = 0;\n@state dcyL = 0;\n@state dcxR = 0;\n@state dcyR = 0;\n@state aF = 440;\n@state aK = 0.1;\n@state aPan = 0;\n@state aR1 = 1;\n@state aE1 = 0;\n@state aS1 = 0;\n@state aD1 = 0.999;\n@state aP1 = 0;\n@state aR2 = 2;\n@state aE2 = 0;\n@state aS2 = 0;\n@state aD2 = 0.999;\n@state aP2 = 0;\n@state aR3 = 3;\n@state aE3 = 0;\n@state aS3 = 0;\n@state aD3 = 0.999;\n@state aP3 = 0;\n@state aR4 = 4;\n@state aE4 = 0;\n@state aS4 = 0;\n@state aD4 = 0.999;\n@state aP4 = 0;\n@state bF = 440;\n@state bK = 0.1;\n@state bPan = 0;\n@state bR1 = 1;\n@state bE1 = 0;\n@state bS1 = 0;\n@state bD1 = 0.999;\n@state bP1 = 0;\n@state bR2 = 2;\n@state bE2 = 0;\n@state bS2 = 0;\n@state bD2 = 0.999;\n@state bP2 = 0;\n@state bR3 = 3;\n@state bE3 = 0;\n@state bS3 = 0;\n@state bD3 = 0.999;\n@state bP3 = 0;\n@state bR4 = 4;\n@state bE4 = 0;\n@state bS4 = 0;\n@state bD4 = 0.999;\n@state bP4 = 0;\n@state pl0_0 = 0.0;\n@state pl0_1 = 0.3;\n@state pl0_2 = 0.6;\n@state pl0_3 = 0.9;\n@state pl0_4 = 0.2;\n@state pl0_5 = 0.5;\n@state pl1_0 = 0.7;\n@state pl1_1 = 0.0;\n@state pl1_2 = 0.3;\n@state pl1_3 = 0.6;\n@state pl1_4 = 0.9;\n@state pl1_5 = 0.2;\n@state pl2_0 = 0.4;\n@state pl2_1 = 0.7;\n@state pl2_2 = 0.0;\n@state pl2_3 = 0.3;\n@state pl2_4 = 0.6;\n@state pl2_5 = 0.9;\n@state pl3_0 = 0.1;\n@state pl3_1 = 0.4;\n@state pl3_2 = 0.7;\n@state pl3_3 = 0.0;\n@state pl3_4 = 0.3;\n@state pl3_5 = 0.6;\n@state pr0_0 = 0.4;\n@state pr0_1 = 0.1;\n@state pr0_2 = 0.8;\n@state pr0_3 = 0.5;\n@state pr0_4 = 0.2;\n@state pr0_5 = 0.9;\n@state pr1_0 = 0.7;\n@state pr1_1 = 0.4;\n@state pr1_2 = 0.1;\n@state pr1_3 = 0.8;\n@state pr1_4 = 0.5;\n@state pr1_5 = 0.2;\n@state pr2_0 = 0.0;\n@state pr2_1 = 0.7;\n@state pr2_2 = 0.4;\n@state pr2_3 = 0.1;\n@state pr2_4 = 0.8;\n@state pr2_5 = 0.5;\n@state pr3_0 = 0.3;\n@state pr3_1 = 0.0;\n@state pr3_2 = 0.7;\n@state pr3_3 = 0.4;\n@state pr3_4 = 0.1;\n@state pr3_5 = 0.8;\n\nlet sr = samplerate();\nlet TAU = 6.283185307179586;\n// inputs (raw from the driver; all smoothing happens here, so the feel is designed in the patch)\nlet pEnergy = in1;\nlet pFollow = in2;\nlet pForm = in3;\nlet pStill = in4;\nlet pHeight = in5;\nlet pPan = in6;\nlet pStorm = in7;\nlet pEdge = in8;\nlet pRoom = in9;\nlet pPulse = in10;\nlet pRoot = in11;\nlet pW0 = in12;\nlet pW1 = in13;\nlet pW2 = in14;\nlet pW3 = in15;\nlet pLevel = in16;\nlet pHit = in17;\nlet pHitAmt = in18;\nlet kF = 1 - exp(-1 / (0.03 * sr));   // 30 ms: follows the body\nlet kS = 1 - exp(-1 / (0.4 * sr));    // 400 ms: slow things (worlds, root, level)\nlet kG = 1 - exp(-1 / (0.006 * sr));  // 6 ms: gates and attacks without clicks\nsEn = sEn + (pEnergy - sEn) * kF;\nsFol = sFol + (pFollow - sFol) * kF;\nsForm = sForm + (pForm - sForm) * kS;\nsStill = sStill + (pStill - sStill) * kS;\nsH = sH + (pHeight - sH) * kS;\nsPan = sPan + (pPan - sPan) * kS;\nsStorm = sStorm + (pStorm - sStorm) * kF;\nsEdge = sEdge + (pEdge - sEdge) * kS;\nsRoom = sRoom + (pRoom - sRoom) * kS;\nsPulse = sPulse + (pPulse - sPulse) * kS;\nsRoot = sRoot + (pRoot - sRoot) * kS;\nsW0 = sW0 + (pW0 - sW0) * kS;\nsW1 = sW1 + (pW1 - sW1) * kS;\nsW2 = sW2 + (pW2 - sW2) * kS;\nsW3 = sW3 + (pW3 - sW3) * kS;\nsLvl = sLvl + (pLevel - sLvl) * kS;\n\n// the strongest world leads the line, the strikes and the storm\nlet dw = 0; let dv = sW0;\nif (sW1 > dv) { dw = 1; dv = sW1; }\nif (sW2 > dv) { dw = 2; dv = sW2; }\nif (sW3 > dv) { dw = 3; dv = sW3; }\nlet beatSec = 60 / max(4, sPulse);\nlet ny = sr * 0.45;\n\n// ---- 1 · bed: each world is a ladder of partials over the root. Every partial drifts a few cents on its own slow wave,\n//      and beats against its twin in the other ear (wider with `room`). Form and energy set how many partials sound (the voicing is redrawn every few beats, in no fixed order), height moves the\n//      brightness, stillness lets the partials breathe in turn. At high energy the bed leans on the eighth notes. ----\nlf0 = lf0 + 0.071 / sr; if (lf0 >= 1) lf0 = lf0 - 1; let lv0 = sin(TAU * lf0);\nlf1 = lf1 + 0.113 / sr; if (lf1 >= 1) lf1 = lf1 - 1; let lv1 = sin(TAU * lf1);\nlf2 = lf2 + 0.167 / sr; if (lf2 >= 1) lf2 = lf2 - 1; let lv2 = sin(TAU * lf2);\nlf3 = lf3 + 0.229 / sr; if (lf3 >= 1) lf3 = lf3 - 1; let lv3 = sin(TAU * lf3);\nbreathPh = breathPh + 0.1 / sr; if (breathPh >= 1) breathPh = breathPh - 1;\nlet br0 = 1 + sStill * 0.5 * sin(TAU * (breathPh - 0.0));\nlet br1 = 1 + sStill * 0.5 * sin(TAU * (breathPh - 0.11));\nlet br2 = 1 + sStill * 0.5 * sin(TAU * (breathPh - 0.22));\nlet br3 = 1 + sStill * 0.5 * sin(TAU * (breathPh - 0.33));\nlet br4 = 1 + sStill * 0.5 * sin(TAU * (breathPh - 0.44));\nlet br5 = 1 + sStill * 0.5 * sin(TAU * (breathPh - 0.55));\nlet kV = 1 - exp(-1 / (1.6 * sr));   // voicing changes cross-fade over about two seconds\nvS1 = vS1 + (vT1 - vS1) * kV;\nvS2 = vS2 + (vT2 - vS2) * kV;\nvS3 = vS3 + (vT3 - vS3) * kV;\nvS4 = vS4 + (vT4 - vS4) * kV;\nvS5 = vS5 + (vT5 - vS5) * kV;\nlet bedLv = 0.14 + (0.75 * sFol + 0.25 * sForm) * 0.86;\nlet wide = 0.25 + sRoom;\nlet bpL = sqrt(1 - sPan * 0.45); let bpR = sqrt(1 + sPan * 0.45);\nlet bedL = 0; let bedR = 0;\n// world 土\nif (sW0 > 0.0005) {\n  let f0_0 = sRoot * 1 * (1 + -0.0014 * lv0);\n  pl0_0 = pl0_0 + (f0_0 - 0.0125 * wide) / sr; if (pl0_0 >= 1) pl0_0 = pl0_0 - 1;\n  pr0_0 = pr0_0 + (f0_0 + 0.0125 * wide) / sr; if (pr0_0 >= 1) pr0_0 = pr0_0 - 1;\n  if (f0_0 < ny) {\n    let g0_0 = sW0 * 1.0 * vS0 * clamp(1 + (sH - 0.5) * -0.6, 0, 2) * br0 * (1 + -0.22 * lv1);\n    bedL = bedL + sin(TAU * pl0_0) * g0_0; bedR = bedR + sin(TAU * pr0_0) * g0_0;\n  }\n  let f0_1 = sRoot * 2 * (1 + 0.0014 * lv1);\n  pl0_1 = pl0_1 + (f0_1 - 0.26 * wide) / sr; if (pl0_1 >= 1) pl0_1 = pl0_1 - 1;\n  pr0_1 = pr0_1 + (f0_1 + 0.26 * wide) / sr; if (pr0_1 >= 1) pr0_1 = pr0_1 - 1;\n  if (f0_1 < ny) {\n    let g0_1 = sW0 * 0.8621 * vS1 * clamp(1 + (sH - 0.5) * -0.16, 0, 2) * br1 * (1 + 0.22 * lv2);\n    bedL = bedL + sin(TAU * pl0_1) * g0_1; bedR = bedR + sin(TAU * pr0_1) * g0_1;\n  }\n  let f0_2 = sRoot * 3 * (1 + -0.0014 * lv2);\n  pl0_2 = pl0_2 + (f0_2 - 0.17 * wide) / sr; if (pl0_2 >= 1) pl0_2 = pl0_2 - 1;\n  pr0_2 = pr0_2 + (f0_2 + 0.17 * wide) / sr; if (pr0_2 >= 1) pr0_2 = pr0_2 - 1;\n  if (f0_2 < ny) {\n    let g0_2 = sW0 * 0.7576 * vS2 * clamp(1 + (sH - 0.5) * 0.28, 0, 2) * br2 * (1 + -0.22 * lv3);\n    bedL = bedL + sin(TAU * pl0_2) * g0_2; bedR = bedR + sin(TAU * pr0_2) * g0_2;\n  }\n  let f0_3 = sRoot * 4 * (1 + 0.0014 * lv3);\n  pl0_3 = pl0_3 + (f0_3 - 0.08 * wide) / sr; if (pl0_3 >= 1) pl0_3 = pl0_3 - 1;\n  pr0_3 = pr0_3 + (f0_3 + 0.08 * wide) / sr; if (pr0_3 >= 1) pr0_3 = pr0_3 - 1;\n  if (f0_3 < ny) {\n    let g0_3 = sW0 * 0.6757 * vS3 * clamp(1 + (sH - 0.5) * 0.72, 0, 2) * br3 * (1 + 0.22 * lv0);\n    bedL = bedL + sin(TAU * pl0_3) * g0_3; bedR = bedR + sin(TAU * pr0_3) * g0_3;\n  }\n  let f0_4 = sRoot * 6 * (1 + -0.0014 * lv0);\n  pl0_4 = pl0_4 + (f0_4 - 0.305 * wide) / sr; if (pl0_4 >= 1) pl0_4 = pl0_4 - 1;\n  pr0_4 = pr0_4 + (f0_4 + 0.305 * wide) / sr; if (pr0_4 >= 1) pr0_4 = pr0_4 - 1;\n  if (f0_4 < ny) {\n    let g0_4 = sW0 * 0.6098 * vS4 * clamp(1 + (sH - 0.5) * 1.16, 0, 2) * br4 * (1 + -0.22 * lv1);\n    bedL = bedL + sin(TAU * pl0_4) * g0_4; bedR = bedR + sin(TAU * pr0_4) * g0_4;\n  }\n  let f0_5 = sRoot * 5 * (1 + 0.0014 * lv1);\n  pl0_5 = pl0_5 + (f0_5 - 0.215 * wide) / sr; if (pl0_5 >= 1) pl0_5 = pl0_5 - 1;\n  pr0_5 = pr0_5 + (f0_5 + 0.215 * wide) / sr; if (pr0_5 >= 1) pr0_5 = pr0_5 - 1;\n  if (f0_5 < ny) {\n    let g0_5 = sW0 * 0.5556 * vS5 * clamp(1 + (sH - 0.5) * 1.6, 0, 2) * br5 * (1 + 0.22 * lv2);\n    bedL = bedL + sin(TAU * pl0_5) * g0_5; bedR = bedR + sin(TAU * pr0_5) * g0_5;\n  }\n}\n// world 水\nif (sW1 > 0.0005) {\n  let f1_0 = sRoot * 2 * (1 + 0.0014 * lv1);\n  pl1_0 = pl1_0 + (f1_0 - 0.17 * wide) / sr; if (pl1_0 >= 1) pl1_0 = pl1_0 - 1;\n  pr1_0 = pr1_0 + (f1_0 + 0.17 * wide) / sr; if (pr1_0 >= 1) pr1_0 = pr1_0 - 1;\n  if (f1_0 < ny) {\n    let g1_0 = sW1 * 1.0 * vS0 * clamp(1 + (sH - 0.5) * -0.6, 0, 2) * br0 * (1 + -0.22 * lv3);\n    bedL = bedL + sin(TAU * pl1_0) * g1_0; bedR = bedR + sin(TAU * pr1_0) * g1_0;\n  }\n  let f1_1 = sRoot * 3 * (1 + -0.0014 * lv2);\n  pl1_1 = pl1_1 + (f1_1 - 0.08 * wide) / sr; if (pl1_1 >= 1) pl1_1 = pl1_1 - 1;\n  pr1_1 = pr1_1 + (f1_1 + 0.08 * wide) / sr; if (pr1_1 >= 1) pr1_1 = pr1_1 - 1;\n  if (f1_1 < ny) {\n    let g1_1 = sW1 * 0.8621 * vS1 * clamp(1 + (sH - 0.5) * -0.16, 0, 2) * br1 * (1 + 0.22 * lv0);\n    bedL = bedL + sin(TAU * pl1_1) * g1_1; bedR = bedR + sin(TAU * pr1_1) * g1_1;\n  }\n  let f1_2 = sRoot * 4 * (1 + 0.0014 * lv3);\n  pl1_2 = pl1_2 + (f1_2 - 0.305 * wide) / sr; if (pl1_2 >= 1) pl1_2 = pl1_2 - 1;\n  pr1_2 = pr1_2 + (f1_2 + 0.305 * wide) / sr; if (pr1_2 >= 1) pr1_2 = pr1_2 - 1;\n  if (f1_2 < ny) {\n    let g1_2 = sW1 * 0.7576 * vS2 * clamp(1 + (sH - 0.5) * 0.28, 0, 2) * br2 * (1 + -0.22 * lv1);\n    bedL = bedL + sin(TAU * pl1_2) * g1_2; bedR = bedR + sin(TAU * pr1_2) * g1_2;\n  }\n  let f1_3 = sRoot * 6 * (1 + -0.0014 * lv0);\n  pl1_3 = pl1_3 + (f1_3 - 0.215 * wide) / sr; if (pl1_3 >= 1) pl1_3 = pl1_3 - 1;\n  pr1_3 = pr1_3 + (f1_3 + 0.215 * wide) / sr; if (pr1_3 >= 1) pr1_3 = pr1_3 - 1;\n  if (f1_3 < ny) {\n    let g1_3 = sW1 * 0.6757 * vS3 * clamp(1 + (sH - 0.5) * 0.72, 0, 2) * br3 * (1 + 0.22 * lv2);\n    bedL = bedL + sin(TAU * pl1_3) * g1_3; bedR = bedR + sin(TAU * pr1_3) * g1_3;\n  }\n  let f1_4 = sRoot * 5 * (1 + 0.0014 * lv1);\n  pl1_4 = pl1_4 + (f1_4 - 0.125 * wide) / sr; if (pl1_4 >= 1) pl1_4 = pl1_4 - 1;\n  pr1_4 = pr1_4 + (f1_4 + 0.125 * wide) / sr; if (pr1_4 >= 1) pr1_4 = pr1_4 - 1;\n  if (f1_4 < ny) {\n    let g1_4 = sW1 * 0.6098 * vS4 * clamp(1 + (sH - 0.5) * 1.16, 0, 2) * br4 * (1 + -0.22 * lv3);\n    bedL = bedL + sin(TAU * pl1_4) * g1_4; bedR = bedR + sin(TAU * pr1_4) * g1_4;\n  }\n  let f1_5 = sRoot * 10 * (1 + -0.0014 * lv2);\n  pl1_5 = pl1_5 + (f1_5 - 0.035 * wide) / sr; if (pl1_5 >= 1) pl1_5 = pl1_5 - 1;\n  pr1_5 = pr1_5 + (f1_5 + 0.035 * wide) / sr; if (pr1_5 >= 1) pr1_5 = pr1_5 - 1;\n  if (f1_5 < ny) {\n    let g1_5 = sW1 * 0.5556 * vS5 * clamp(1 + (sH - 0.5) * 1.6, 0, 2) * br5 * (1 + 0.22 * lv0);\n    bedL = bedL + sin(TAU * pl1_5) * g1_5; bedR = bedR + sin(TAU * pr1_5) * g1_5;\n  }\n}\n// world 火\nif (sW2 > 0.0005) {\n  let f2_0 = sRoot * 4.0072 * (1 + -0.0014 * lv2);\n  pl2_0 = pl2_0 + (f2_0 - 0.61 * wide) / sr; if (pl2_0 >= 1) pl2_0 = pl2_0 - 1;\n  pr2_0 = pr2_0 + (f2_0 + 0.61 * wide) / sr; if (pr2_0 >= 1) pr2_0 = pr2_0 - 1;\n  if (f2_0 < ny) {\n    let g2_0 = sW2 * 1.0 * vS0 * clamp(1 + (sH - 0.5) * -0.6, 0, 2) * br0 * (1 + -0.22 * lv1);\n    bedL = bedL + sin(TAU * pl2_0) * g2_0; bedR = bedR + sin(TAU * pr2_0) * g2_0;\n  }\n  let f2_1 = sRoot * 6.0161999999999995 * (1 + 0.0014 * lv3);\n  pl2_1 = pl2_1 + (f2_1 - 0.43 * wide) / sr; if (pl2_1 >= 1) pl2_1 = pl2_1 - 1;\n  pr2_1 = pr2_1 + (f2_1 + 0.43 * wide) / sr; if (pr2_1 >= 1) pr2_1 = pr2_1 - 1;\n  if (f2_1 < ny) {\n    let g2_1 = sW2 * 0.8621 * vS1 * clamp(1 + (sH - 0.5) * -0.16, 0, 2) * br1 * (1 + 0.22 * lv2);\n    bedL = bedL + sin(TAU * pl2_1) * g2_1; bedR = bedR + sin(TAU * pr2_1) * g2_1;\n  }\n  let f2_2 = sRoot * 7.02205 * (1 + -0.0014 * lv0);\n  pl2_2 = pl2_2 + (f2_2 - 0.25 * wide) / sr; if (pl2_2 >= 1) pl2_2 = pl2_2 - 1;\n  pr2_2 = pr2_2 + (f2_2 + 0.25 * wide) / sr; if (pr2_2 >= 1) pr2_2 = pr2_2 - 1;\n  if (f2_2 < ny) {\n    let g2_2 = sW2 * 0.7576 * vS2 * clamp(1 + (sH - 0.5) * 0.28, 0, 2) * br2 * (1 + -0.22 * lv3);\n    bedL = bedL + sin(TAU * pl2_2) * g2_2; bedR = bedR + sin(TAU * pr2_2) * g2_2;\n  }\n  let f2_3 = sRoot * 9.03645 * (1 + 0.0014 * lv1);\n  pl2_3 = pl2_3 + (f2_3 - 0.07 * wide) / sr; if (pl2_3 >= 1) pl2_3 = pl2_3 - 1;\n  pr2_3 = pr2_3 + (f2_3 + 0.07 * wide) / sr; if (pr2_3 >= 1) pr2_3 = pr2_3 - 1;\n  if (f2_3 < ny) {\n    let g2_3 = sW2 * 0.6757 * vS3 * clamp(1 + (sH - 0.5) * 0.72, 0, 2) * br3 * (1 + 0.22 * lv0);\n    bedL = bedL + sin(TAU * pl2_3) * g2_3; bedR = bedR + sin(TAU * pr2_3) * g2_3;\n  }\n  let f2_4 = sRoot * 11.05445 * (1 + -0.0014 * lv2);\n  pl2_4 = pl2_4 + (f2_4 - 0.52 * wide) / sr; if (pl2_4 >= 1) pl2_4 = pl2_4 - 1;\n  pr2_4 = pr2_4 + (f2_4 + 0.52 * wide) / sr; if (pr2_4 >= 1) pr2_4 = pr2_4 - 1;\n  if (f2_4 < ny) {\n    let g2_4 = sW2 * 0.6098 * vS4 * clamp(1 + (sH - 0.5) * 1.16, 0, 2) * br4 * (1 + -0.22 * lv1);\n    bedL = bedL + sin(TAU * pl2_4) * g2_4; bedR = bedR + sin(TAU * pr2_4) * g2_4;\n  }\n  let f2_5 = sRoot * 13.076049999999999 * (1 + 0.0014 * lv3);\n  pl2_5 = pl2_5 + (f2_5 - 0.34 * wide) / sr; if (pl2_5 >= 1) pl2_5 = pl2_5 - 1;\n  pr2_5 = pr2_5 + (f2_5 + 0.34 * wide) / sr; if (pr2_5 >= 1) pr2_5 = pr2_5 - 1;\n  if (f2_5 < ny) {\n    let g2_5 = sW2 * 0.5556 * vS5 * clamp(1 + (sH - 0.5) * 1.6, 0, 2) * br5 * (1 + 0.22 * lv2);\n    bedL = bedL + sin(TAU * pl2_5) * g2_5; bedR = bedR + sin(TAU * pr2_5) * g2_5;\n  }\n}\n// world 風\nif (sW3 > 0.0005) {\n  let f3_0 = sRoot * 16 * (1 + 0.0014 * lv3);\n  pl3_0 = pl3_0 + (f3_0 - 0.125 * wide) / sr; if (pl3_0 >= 1) pl3_0 = pl3_0 - 1;\n  pr3_0 = pr3_0 + (f3_0 + 0.125 * wide) / sr; if (pr3_0 >= 1) pr3_0 = pr3_0 - 1;\n  if (f3_0 < ny) {\n    let g3_0 = sW3 * 1.0 * vS0 * clamp(1 + (sH - 0.5) * -0.6, 0, 2) * br0 * (1 + -0.22 * lv3);\n    bedL = bedL + sin(TAU * pl3_0) * g3_0; bedR = bedR + sin(TAU * pr3_0) * g3_0;\n  }\n  let f3_1 = sRoot * 24 * (1 + -0.0014 * lv0);\n  pl3_1 = pl3_1 + (f3_1 - 0.035 * wide) / sr; if (pl3_1 >= 1) pl3_1 = pl3_1 - 1;\n  pr3_1 = pr3_1 + (f3_1 + 0.035 * wide) / sr; if (pr3_1 >= 1) pr3_1 = pr3_1 - 1;\n  if (f3_1 < ny) {\n    let g3_1 = sW3 * 0.8621 * vS1 * clamp(1 + (sH - 0.5) * -0.16, 0, 2) * br1 * (1 + 0.22 * lv0);\n    bedL = bedL + sin(TAU * pl3_1) * g3_1; bedR = bedR + sin(TAU * pr3_1) * g3_1;\n  }\n  let f3_2 = sRoot * 32 * (1 + 0.0014 * lv1);\n  pl3_2 = pl3_2 + (f3_2 - 0.26 * wide) / sr; if (pl3_2 >= 1) pl3_2 = pl3_2 - 1;\n  pr3_2 = pr3_2 + (f3_2 + 0.26 * wide) / sr; if (pr3_2 >= 1) pr3_2 = pr3_2 - 1;\n  if (f3_2 < ny) {\n    let g3_2 = sW3 * 0.7576 * vS2 * clamp(1 + (sH - 0.5) * 0.28, 0, 2) * br2 * (1 + -0.22 * lv1);\n    bedL = bedL + sin(TAU * pl3_2) * g3_2; bedR = bedR + sin(TAU * pr3_2) * g3_2;\n  }\n  let f3_3 = sRoot * 40 * (1 + -0.0014 * lv2);\n  pl3_3 = pl3_3 + (f3_3 - 0.17 * wide) / sr; if (pl3_3 >= 1) pl3_3 = pl3_3 - 1;\n  pr3_3 = pr3_3 + (f3_3 + 0.17 * wide) / sr; if (pr3_3 >= 1) pr3_3 = pr3_3 - 1;\n  if (f3_3 < ny) {\n    let g3_3 = sW3 * 0.6757 * vS3 * clamp(1 + (sH - 0.5) * 0.72, 0, 2) * br3 * (1 + 0.22 * lv2);\n    bedL = bedL + sin(TAU * pl3_3) * g3_3; bedR = bedR + sin(TAU * pr3_3) * g3_3;\n  }\n  let f3_4 = sRoot * 28 * (1 + 0.0014 * lv3);\n  pl3_4 = pl3_4 + (f3_4 - 0.08 * wide) / sr; if (pl3_4 >= 1) pl3_4 = pl3_4 - 1;\n  pr3_4 = pr3_4 + (f3_4 + 0.08 * wide) / sr; if (pr3_4 >= 1) pr3_4 = pr3_4 - 1;\n  if (f3_4 < ny) {\n    let g3_4 = sW3 * 0.6098 * vS4 * clamp(1 + (sH - 0.5) * 1.16, 0, 2) * br4 * (1 + -0.22 * lv3);\n    bedL = bedL + sin(TAU * pl3_4) * g3_4; bedR = bedR + sin(TAU * pr3_4) * g3_4;\n  }\n  let f3_5 = sRoot * 36 * (1 + -0.0014 * lv0);\n  pl3_5 = pl3_5 + (f3_5 - 0.305 * wide) / sr; if (pl3_5 >= 1) pl3_5 = pl3_5 - 1;\n  pr3_5 = pr3_5 + (f3_5 + 0.305 * wide) / sr; if (pr3_5 >= 1) pr3_5 = pr3_5 - 1;\n  if (f3_5 < ny) {\n    let g3_5 = sW3 * 0.5556 * vS5 * clamp(1 + (sH - 0.5) * 1.6, 0, 2) * br5 * (1 + 0.22 * lv0);\n    bedL = bedL + sin(TAU * pl3_5) * g3_5; bedR = bedR + sin(TAU * pr3_5) * g3_5;\n  }\n}\nlet ph8 = e8;   // eighth-note phase (advanced in the line section, one sample behind: inaudible)\nlet pumpD = clamp((sEn - 0.45) * 1.1, 0, 0.5);\npumpS = pumpS + ((1 - pumpD * ph8) - pumpS) * kG;\nlet bedG = bedLv * pumpS * 0.07;\nbedL = bedL * bedG * bpL; bedR = bedR * bedG * bpR;\n\n// ---- 2 · line: phrases, not scales. A phrase has a gesture (an interval cell, a leap that falls back, a repeated note\n//      that breaks away, or an answer: the cell of the last phrase turned upside down), an uneven length and uneven note values,\n//      then a rest. Pitches are partials of the leading world, so a step is a jump through the harmonic series, not a scale step,\n//      folded into the register that height points at. Notes land a little behind the grid, more so when the body is slow. ----\ne8 = e8 + 2 / (beatSec * sr);\nif (e8 >= 1) {\n  e8 = e8 - 1; eStep = (eStep + 1) % 8;\n  seed = (seed * 16807) % 2147483647; let r1 = seed / 2147483647;\n  seed = (seed * 16807) % 2147483647; let r2 = seed / 2147483647;\n  seed = (seed * 16807) % 2147483647; let r3 = seed / 2147483647;\n  seed = (seed * 16807) % 2147483647; let r4 = seed / 2147483647;\n  seed = (seed * 16807) % 2147483647; let r9 = seed / 2147483647;\n  // the voicing of the bed changes every few beats (longer in stillness), never in ladder order\n  if (eStep % 2 == 0) { barLeft = barLeft - 1; }\n  if (barLeft < 1) {\n    barLeft = (2 + floor(r9 * 4)) * (1 + floor(sStill * 2));\n    let dens = clamp(sForm * 1.2 + sEn * 0.5 + sStill * 0.4, 0, 1);\n    seed = (seed * 16807) % 2147483647; let rv1 = seed / 2147483647;\n    vT1 = 0; if (rv1 < (0.12 + 0.88 * dens) * 0.93) vT1 = 1;\n    seed = (seed * 16807) % 2147483647; let rv2 = seed / 2147483647;\n    vT2 = 0; if (rv2 < (0.12 + 0.88 * dens) * 0.86) vT2 = 1;\n    seed = (seed * 16807) % 2147483647; let rv3 = seed / 2147483647;\n    vT3 = 0; if (rv3 < (0.12 + 0.88 * dens) * 0.79) vT3 = 1;\n    seed = (seed * 16807) % 2147483647; let rv4 = seed / 2147483647;\n    vT4 = 0; if (rv4 < (0.12 + 0.88 * dens) * 0.72) vT4 = 1;\n    seed = (seed * 16807) % 2147483647; let rv5 = seed / 2147483647;\n    vT5 = 0; if (rv5 < (0.12 + 0.88 * dens) * 0.65) vT5 = 1;\n  }\n  if (durLeft > 0) durLeft = durLeft - 1;\n  if (durLeft < 1) {\n    if (phLeft > 0) {\n      lnPend = 1;\n    } else if (restLeft > 0) {\n      restLeft = restLeft - 1;\n    } else if (sEn > 0.03 && r3 < 0.5 + 0.5 * sFol) {\n      gest = floor(r1 * 4); if (gest == 2 && r2 > 0.4) gest = 1; if (gest == 3 && mD1 == 0) gest = 0;\n      phLeft = 2 + floor(r2 * (2 + sFol * 5)); nIdx = 0;\n      if (gest == 3) { lpi = mFirst; cd1 = 0 - mD1; cd2 = 0 - mD2; }\n      else {\n        lpi = floor(r4 * 7);\n        cd1 = 2 + floor(r2 * 3); if (r3 < 0.5) cd1 = 0 - cd1;\n        cd2 = 1 + floor(r4 * 4); if (cd2 == abs(cd1)) cd2 = cd2 + 1; if (cd1 > 0) cd2 = 0 - cd2;\n      }\n      mFirst = lpi; mD1 = cd1; mD2 = cd2;\n      lnPend = 1;\n    }\n  }\n  if (lnPend > 0) lnJit = floor(r4 * (0.004 + 0.035 * (1 - sFol)) * sr) + 1;\n}\nif (lnPend > 0) { lnJit = lnJit - 1; }\nif (lnPend > 0 && lnJit < 1) {\n  lnPend = 0;\n  seed = (seed * 16807) % 2147483647; let r10 = seed / 2147483647;\n  seed = (seed * 16807) % 2147483647; let r11 = seed / 2147483647;\n  seed = (seed * 16807) % 2147483647; let r12 = seed / 2147483647;\n  let st = 0;\n  if (nIdx > 0) {\n    if (gest == 0 || gest == 3) { st = cd2; if (nIdx % 2 == 1) st = cd1; }\n    if (gest == 1) { st = 0 - 1 - floor(r10 * 2); if (nIdx == 1) st = 3 + floor(r10 * 3); }\n    if (gest == 2) { st = 0; if (phLeft == 1) st = cd1 * 2; }\n    if (r11 < 0.1 + 0.25 * sEdge * sEn) { loc = loc + 1; if (r12 < 0.5) loc = loc - 2; }   // octave displacement\n    loc = clamp(loc, -1, 1); if (r12 > 0.8) loc = loc * 0.5;\n    loc = floor(loc + 0.5);\n  }\n  let np = 9;\n  if (dw == 1) np = 9;\n  if (dw == 2) np = 9;\n  if (dw == 3) np = 7;\n  lpi = lpi + st;\n  if (lpi > np) lpi = np + np - lpi; if (lpi < 0) lpi = 0 - lpi; lpi = clamp(lpi, 0, np);\n  let lh = 1;\n  if (dw == 0) {\n    if (lpi == 0) lh = 1; if (lpi == 1) lh = 2; if (lpi == 2) lh = 3; if (lpi == 3) lh = 4; if (lpi == 4) lh = 6; if (lpi == 5) lh = 5; if (lpi == 6) lh = 7; if (lpi == 7) lh = 9; if (lpi == 8) lh = 11; if (lpi == 9) lh = 13;\n  } else if (dw == 1) {\n    if (lpi == 0) lh = 2; if (lpi == 1) lh = 3; if (lpi == 2) lh = 4; if (lpi == 3) lh = 6; if (lpi == 4) lh = 5; if (lpi == 5) lh = 10; if (lpi == 6) lh = 9; if (lpi == 7) lh = 7; if (lpi == 8) lh = 14; if (lpi == 9) lh = 11;\n  } else if (dw == 2) {\n    if (lpi == 0) lh = 4; if (lpi == 1) lh = 6; if (lpi == 2) lh = 7; if (lpi == 3) lh = 9; if (lpi == 4) lh = 11; if (lpi == 5) lh = 13; if (lpi == 6) lh = 14; if (lpi == 7) lh = 15; if (lpi == 8) lh = 17; if (lpi == 9) lh = 19;\n  } else if (dw == 3) {\n    if (lpi == 0) lh = 16; if (lpi == 1) lh = 24; if (lpi == 2) lh = 32; if (lpi == 3) lh = 40; if (lpi == 4) lh = 28; if (lpi == 5) lh = 36; if (lpi == 6) lh = 44; if (lpi == 7) lh = 52;\n  }\n  let cR = 260 * exp(sH * 0.9); if (dw == 3) cR = cR * 1.6;   // register centre, about C4 to G4 (higher for 風); two octaves around it\n  let f = sRoot * lh; if (loc > 0) f = f * 2; if (loc < 0) f = f * 0.5;\n  if (f < cR * 0.5) f = f * 2; if (f < cR * 0.5) f = f * 2; if (f < cR * 0.5) f = f * 2; if (f < cR * 0.5) f = f * 2; if (f < cR * 0.5) f = f * 2; if (f < cR * 0.5) f = f * 2;\n  if (f > cR * 2.3) f = f * 0.5; if (f > cR * 2.3) f = f * 0.5; if (f > cR * 2.3) f = f * 0.5; if (f > cR * 2.3) f = f * 0.5; if (f > cR * 2.3) f = f * 0.5; if (f > cR * 2.3) f = f * 0.5;\n  lineT = f;\n  let rd = (r10 + r12) * 0.5; let d = 1; if (rd > 0.3 + 0.4 * sFol) d = 2; if (rd > 0.7 + 0.2 * sFol) d = 3; if (rd > 0.94) d = 5;\n  phLeft = phLeft - 1;\n  let vel = 0.62 + 0.25 * r11; if (nIdx == 0) vel = 1;\n  if (phLeft < 1) { d = d + 2; vel = 0.55; restLeft = floor(r12 * (6 - 5.5 * sFol)); }   // phrase end: longer, softer, then breathe\n  durLeft = d;\n  lineVel = vel * (0.45 + 0.55 * sFol);\n  lineEnv = 1; lineDec = exp(-1 / ((0.1 + d * beatSec * 0.45) * sr));\n  linePan = clamp(sPan * 0.6 + (r12 - 0.5) * 0.35, -1, 1);\n  nIdx = nIdx + 1;\n}\nlineF = lineF + (lineT - lineF) * (1 - exp(-1 / (0.022 * sr)));   // a short glide\nlineEnv = lineEnv * lineDec;\nlineAmp = lineAmp + (lineEnv * lineVel - lineAmp) * kG;\nlinePh = linePh + lineF / sr; if (linePh >= 1) linePh = linePh - 1;\nlet lfm = (0.25 + 1.3 * sEn) * lineAmp;   // brighter when the body pushes\nlet lx = sin(TAU * linePh + lfm * sin(2 * TAU * linePh)) * lineAmp * 0.1 * (0.35 + 0.65 * clamp(sFol * 2.5, 0, 1)) * (1 - 0.4 * sStill);\nlet lineL = lx * sqrt(0.5 * (1 - linePan)); let lineR = lx * sqrt(0.5 * (1 + linePan));\n\n// ---- 3 · strike: every change of `hit` rings one bell (two voices, so tails overlap). Each world has its own body:\n//      土 low and woody · 水 soft and round · 火 short and hard · 風 long and glassy. `hitamt` sets level and brightness. ----\nif (pHit != lastHit) {\n  lastHit = pHit;\n  seed = (seed * 16807) % 2147483647; let r5 = seed / 2147483647;\n  seed = (seed * 16807) % 2147483647; let r6 = seed / 2147483647;\n  let ha = clamp(pHitAmt, 0.2, 1); let hb = ha * ha;\n  let sh = 4; let fl = 110; let fh = 330; let att = 0.002; let thA = 0; let thL = 0.01;\n  let q1 = 1; let q2 = 2; let q3 = 3; let q4 = 4; let a2 = 0; let a3 = 0; let a4 = 0; let t1 = 1; let t2 = 1; let t3 = 1; let t4 = 1;\n  if (dw == 0) {\n    let si0 = floor(r5 * 3); if (si0 == 0) sh = 4; if (si0 == 1) sh = 6; if (si0 == 2) sh = 8;\n    fl = 110; fh = 330; att = 0.002; thA = 0.5; thL = 0.03;\n    q2 = 2.76; q3 = 5.4; q4 = 8.93; a2 = 0.45; a3 = 0.22; a4 = 0.1;\n    t1 = 1.1; t2 = 0.32; t3 = 0.14; t4 = 0.07;\n  } else if (dw == 1) {\n    let si1 = floor(r5 * 4); if (si1 == 0) sh = 10; if (si1 == 1) sh = 12; if (si1 == 2) sh = 15; if (si1 == 3) sh = 18;\n    fl = 300; fh = 900; att = 0.014; thA = 0; thL = 0.01;\n    q2 = 2.0; q3 = 3.01; q4 = 4.2; a2 = 0.22; a3 = 0.08; a4 = 0.03;\n    t1 = 3.6; t2 = 1.9; t3 = 1.0; t4 = 0.5;\n  } else if (dw == 2) {\n    let si2 = floor(r5 * 4); if (si2 == 0) sh = 14; if (si2 == 1) sh = 18; if (si2 == 2) sh = 22; if (si2 == 3) sh = 26;\n    fl = 500; fh = 1500; att = 0.001; thA = 0.35; thL = 0.008;\n    q2 = 2.41; q3 = 3.89; q4 = 5.63; a2 = 0.6; a3 = 0.42; a4 = 0.26;\n    t1 = 0.75; t2 = 0.45; t3 = 0.3; t4 = 0.2;\n  } else if (dw == 3) {\n    let si3 = floor(r5 * 2); if (si3 == 0) sh = 32; if (si3 == 1) sh = 48;\n    fl = 1000; fh = 3000; att = 0.004; thA = 0; thL = 0.01;\n    q2 = 2.32; q3 = 4.25; q4 = 6.63; a2 = 0.34; a3 = 0.2; a4 = 0.1;\n    t1 = 8.0; t2 = 5.0; t3 = 3.0; t4 = 1.8;\n  }\n  let bf = sRoot * sh;\n  if (bf < fl) bf = bf * 2; if (bf < fl) bf = bf * 2; if (bf < fl) bf = bf * 2; if (bf < fl) bf = bf * 2; if (bf < fl) bf = bf * 2; if (bf < fl) bf = bf * 2;\n  if (bf > fh) bf = bf * 0.5; if (bf > fh) bf = bf * 0.5; if (bf > fh) bf = bf * 0.5; if (bf > fh) bf = bf * 0.5; if (bf > fh) bf = bf * 0.5; if (bf > fh) bf = bf * 0.5;\n  let amp = 0.2 * ha;\n  let pn = clamp(sPan * 0.7 + (r6 - 0.5) * 0.5, -1, 1);\n  if (bv == 0) {\n    aF = bf; aK = 1 - exp(-1 / (att * sr)); aPan = pn;\n    aR1 = q1; aR2 = q2; aR3 = q3; aR4 = q4;\n    aE1 = amp; aE2 = amp * a2 * (0.4 + 0.6 * hb); aE3 = amp * a3 * hb; aE4 = amp * a4 * hb;\n    aD1 = exp(-1 / (t1 * sr)); aD2 = exp(-1 / (t2 * sr)); aD3 = exp(-1 / (t3 * sr)); aD4 = exp(-1 / (t4 * sr));\n  } else {\n    bF = bf; bK = 1 - exp(-1 / (att * sr)); bPan = pn;\n    bR1 = q1; bR2 = q2; bR3 = q3; bR4 = q4;\n    bE1 = amp; bE2 = amp * a2 * (0.4 + 0.6 * hb); bE3 = amp * a3 * hb; bE4 = amp * a4 * hb;\n    bD1 = exp(-1 / (t1 * sr)); bD2 = exp(-1 / (t2 * sr)); bD3 = exp(-1 / (t3 * sr)); bD4 = exp(-1 / (t4 * sr));\n  }\n  bv = 1 - bv;\n  tE = thA * amp * 2; tD = exp(-1 / (thL * sr)); tPan = pn;\n}\nlet bellL = 0; let bellR = 0;\nlet ax = 0;\naE1 = aE1 * aD1; aS1 = aS1 + (aE1 - aS1) * aK; aP1 = aP1 + aF * aR1 / sr; if (aP1 >= 1) aP1 = aP1 - 1;\nif (aF * aR1 < ny) ax = ax + sin(TAU * aP1) * aS1;\naE2 = aE2 * aD2; aS2 = aS2 + (aE2 - aS2) * aK; aP2 = aP2 + aF * aR2 / sr; if (aP2 >= 1) aP2 = aP2 - 1;\nif (aF * aR2 < ny) ax = ax + sin(TAU * aP2) * aS2;\naE3 = aE3 * aD3; aS3 = aS3 + (aE3 - aS3) * aK; aP3 = aP3 + aF * aR3 / sr; if (aP3 >= 1) aP3 = aP3 - 1;\nif (aF * aR3 < ny) ax = ax + sin(TAU * aP3) * aS3;\naE4 = aE4 * aD4; aS4 = aS4 + (aE4 - aS4) * aK; aP4 = aP4 + aF * aR4 / sr; if (aP4 >= 1) aP4 = aP4 - 1;\nif (aF * aR4 < ny) ax = ax + sin(TAU * aP4) * aS4;\nbellL = bellL + ax * sqrt(0.5 * (1 - aPan)); bellR = bellR + ax * sqrt(0.5 * (1 + aPan));\nlet bx = 0;\nbE1 = bE1 * bD1; bS1 = bS1 + (bE1 - bS1) * bK; bP1 = bP1 + bF * bR1 / sr; if (bP1 >= 1) bP1 = bP1 - 1;\nif (bF * bR1 < ny) bx = bx + sin(TAU * bP1) * bS1;\nbE2 = bE2 * bD2; bS2 = bS2 + (bE2 - bS2) * bK; bP2 = bP2 + bF * bR2 / sr; if (bP2 >= 1) bP2 = bP2 - 1;\nif (bF * bR2 < ny) bx = bx + sin(TAU * bP2) * bS2;\nbE3 = bE3 * bD3; bS3 = bS3 + (bE3 - bS3) * bK; bP3 = bP3 + bF * bR3 / sr; if (bP3 >= 1) bP3 = bP3 - 1;\nif (bF * bR3 < ny) bx = bx + sin(TAU * bP3) * bS3;\nbE4 = bE4 * bD4; bS4 = bS4 + (bE4 - bS4) * bK; bP4 = bP4 + bF * bR4 / sr; if (bP4 >= 1) bP4 = bP4 - 1;\nif (bF * bR4 < ny) bx = bx + sin(TAU * bP4) * bS4;\nbellL = bellL + bx * sqrt(0.5 * (1 - bPan)); bellR = bellR + bx * sqrt(0.5 * (1 + bPan));\nseed = (seed * 16807) % 2147483647; let rt = seed / 2147483647;\ntE = tE * tD; tLP = tLP + ((rt * 2 - 1) * tE - tLP) * 0.25;   // the mallet: a short soft thump (土, 火)\nbellL = bellL + tLP * sqrt(0.5 * (1 - tPan)); bellR = bellR + tLP * sqrt(0.5 * (1 + tPan));\n\n// ---- 4 · storm: grains of pitched noise. Each sixteenth that the even (Euclidean) pattern allows fires one grain,\n//      tuned to a partial of the leading world; the pattern thins as the storm grows, so energy reads as rhythm.\n//      The noise is sampled-and-held (coarser with storm and edge), then rung through two narrow filters, left and right. ----\nsixPh = sixPh + 4 / (beatSec * sr);\nlet sg = 0.12;\nif (dw == 1) sg = 0.2;\nif (dw == 2) sg = 0.45;\nif (dw == 3) sg = 0.15;\nif (sixPh >= 1) {\n  sixPh = sixPh - 1; sixStep = (sixStep + 1) % 16;\n  let ek = clamp(floor(16 - (sg * 2.2 + 0.2) * sStorm * 14 + 0.5), 3, 13);\n  if (floor((sixStep + 1) * ek / 16) != floor(sixStep * ek / 16)) {\n    seed = (seed * 16807) % 2147483647; let r7 = seed / 2147483647;\n    seed = (seed * 16807) % 2147483647; let r8 = seed / 2147483647;\n    gEnv = 0.7; if (sixStep % 4 == 0) gEnv = 1;\n    gDec = exp(-1 / (beatSec * 0.2 * sr));\n    let ja = floor(r7 * 6); let jb = floor(r8 * 6); let ha2 = 4; let hb2 = 6;\n    if (dw == 0) {\n      if (ja == 0) ha2 = 1; if (ja == 1) ha2 = 2; if (ja == 2) ha2 = 3; if (ja == 3) ha2 = 4; if (ja == 4) ha2 = 6; if (ja == 5) ha2 = 5;\n      if (jb == 0) hb2 = 1; if (jb == 1) hb2 = 2; if (jb == 2) hb2 = 3; if (jb == 3) hb2 = 4; if (jb == 4) hb2 = 6; if (jb == 5) hb2 = 5;\n    } else if (dw == 1) {\n      if (ja == 0) ha2 = 2; if (ja == 1) ha2 = 3; if (ja == 2) ha2 = 4; if (ja == 3) ha2 = 6; if (ja == 4) ha2 = 5; if (ja == 5) ha2 = 10;\n      if (jb == 0) hb2 = 2; if (jb == 1) hb2 = 3; if (jb == 2) hb2 = 4; if (jb == 3) hb2 = 6; if (jb == 4) hb2 = 5; if (jb == 5) hb2 = 10;\n    } else if (dw == 2) {\n      if (ja == 0) ha2 = 4; if (ja == 1) ha2 = 6; if (ja == 2) ha2 = 7; if (ja == 3) ha2 = 9; if (ja == 4) ha2 = 11; if (ja == 5) ha2 = 13;\n      if (jb == 0) hb2 = 4; if (jb == 1) hb2 = 6; if (jb == 2) hb2 = 7; if (jb == 3) hb2 = 9; if (jb == 4) hb2 = 11; if (jb == 5) hb2 = 13;\n    } else if (dw == 3) {\n      if (ja == 0) ha2 = 16; if (ja == 1) ha2 = 24; if (ja == 2) ha2 = 32; if (ja == 3) ha2 = 40; if (ja == 4) ha2 = 28; if (ja == 5) ha2 = 36;\n      if (jb == 0) hb2 = 16; if (jb == 1) hb2 = 24; if (jb == 2) hb2 = 32; if (jb == 3) hb2 = 40; if (jb == 4) hb2 = 28; if (jb == 5) hb2 = 36;\n    }\n    let ga = sRoot * ha2; let gb = sRoot * hb2 * 1.5;\n    if (ga < 420) ga = ga * 2; if (ga < 420) ga = ga * 2; if (ga < 420) ga = ga * 2; if (ga < 420) ga = ga * 2; if (ga < 420) ga = ga * 2; if (ga > 1700) ga = ga * 0.5; if (ga > 1700) ga = ga * 0.5; if (ga > 1700) ga = ga * 0.5; if (ga > 1700) ga = ga * 0.5; if (ga > 1700) ga = ga * 0.5;\n    if (gb < 630) gb = gb * 2; if (gb < 630) gb = gb * 2; if (gb < 630) gb = gb * 2; if (gb < 630) gb = gb * 2; if (gb < 630) gb = gb * 2; if (gb > 2550) gb = gb * 0.5; if (gb > 2550) gb = gb * 0.5; if (gb > 2550) gb = gb * 0.5; if (gb > 2550) gb = gb * 0.5; if (gb > 2550) gb = gb * 0.5;\n    fcA = ga * (0.7 + 0.8 * sH); fcB = gb * (0.7 + 0.8 * sH);\n  }\n}\ngEnv = gEnv * gDec;\nlet gFloor = 1 - clamp((sStorm - 0.25) * 5, 0, 1) * 0.9;   // a low storm is a steady murmur; above 0.35 it is all rhythm\ngS = gS + (max(gEnv, gFloor) - gS) * kG;\nshPh = shPh + (11000 - 9000 * clamp(sStorm * 0.7 + sEdge * 0.4, 0, 1)) / sr;\nif (shPh >= 1) { shPh = shPh - 1; seed = (seed * 16807) % 2147483647; nzH = seed / 1073741823.5 - 1; }\nsfA = sfA + (fcA - sfA) * kG; sfB = sfB + (fcB - sfB) * kG;\nlet fa = 2 * sin(3.141592653589793 * min(sfA, 5500) / sr); let fb = 2 * sin(3.141592653589793 * min(sfB, 5500) / sr);\nlowA = lowA + fa * bandA; bandA = bandA + fa * (nzH - lowA - 0.07 * bandA);\nlowB = lowB + fb * bandB; bandB = bandB + fb * (nzH - lowB - 0.07 * bandB);\nlet stG = sStorm * sqrt(sStorm) * 0.085 * gS;\nlet stormL = (bandA * 0.85 + bandB * 0.15) * stG; let stormR = (bandB * 0.85 + bandA * 0.15) * stG;\n\n// ---- 5 · edge: bed, line and storm fold over themselves as edge × energy rises (the bell stays clean).\n//      Then `room` sets the stereo width, a 20 Hz filter removes any offset, and a soft ceiling holds peaks under −3 dBFS. ----\nlet bodyL = bedL + lineL + stormL; let bodyR = bedR + lineR + stormR;\nlet drv = sEdge * sEn;\nlet fk = 1 + drv * 9;\nbodyL = bodyL + (sin(bodyL * fk) / fk * (1 + drv * 0.8) - bodyL) * clamp(drv * 2, 0, 1);\nbodyR = bodyR + (sin(bodyR * fk) / fk * (1 + drv * 0.8) - bodyR) * clamp(drv * 2, 0, 1);\nlet mixL = bodyL + bellL; let mixR = bodyR + bellR;\nlet mid = (mixL + mixR) * 0.5; let side = (mixL - mixR) * 0.5 * (0.45 + 0.8 * sRoom);\nmixL = mid + side; mixR = mid - side;\nlet dcR = 1 - 125.66 / sr;\ndcyL = mixL - dcxL + dcR * dcyL; dcxL = mixL; dcyR = mixR - dcxR + dcR * dcyR; dcxR = mixR;\nout1 = 0.7 * tanh(dcyL * sLvl * 1.4);\nout2 = 0.7 * tanh(dcyR * sLvl * 1.4);\n",
         "fontface": 0,
         "fontsize": 11.0
        }
       },
       {
        "box": {
         "id": "o1",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20,
          720,
          60,
          22
         ],
         "text": "out~ 1"
        }
       },
       {
        "box": {
         "id": "o2",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          860,
          720,
          60,
          22
         ],
         "text": "out~ 2"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "p0",
          0
         ],
         "destination": [
          "cb",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p1",
          0
         ],
         "destination": [
          "cb",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p2",
          0
         ],
         "destination": [
          "cb",
          2
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p3",
          0
         ],
         "destination": [
          "cb",
          3
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p4",
          0
         ],
         "destination": [
          "cb",
          4
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p5",
          0
         ],
         "destination": [
          "cb",
          5
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p6",
          0
         ],
         "destination": [
          "cb",
          6
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p7",
          0
         ],
         "destination": [
          "cb",
          7
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p8",
          0
         ],
         "destination": [
          "cb",
          8
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p9",
          0
         ],
         "destination": [
          "cb",
          9
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p10",
          0
         ],
         "destination": [
          "cb",
          10
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p11",
          0
         ],
         "destination": [
          "cb",
          11
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p12",
          0
         ],
         "destination": [
          "cb",
          12
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p13",
          0
         ],
         "destination": [
          "cb",
          13
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p14",
          0
         ],
         "destination": [
          "cb",
          14
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p15",
          0
         ],
         "destination": [
          "cb",
          15
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p16",
          0
         ],
         "destination": [
          "cb",
          16
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p17",
          0
         ],
         "destination": [
          "cb",
          17
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "cb",
          0
         ],
         "destination": [
          "o1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "cb",
          1
         ],
         "destination": [
          "o2",
          0
         ]
        }
       }
      ]
     },
     "rnboattrcache": {},
     "varname": "omt",
     "saved_object_attributes": {
      "optimization": "O1",
      "parameter_enable": 1,
      "uuid": "1326f80e-396c-4dda-bf8d-f17d9d9b9d29"
     }
    }
   },
   {
    "box": {
     "id": "dac",
     "maxclass": "ezdac~",
     "numinlets": 2,
     "numoutlets": 0,
     "patching_rect": [
      20,
      540,
      45,
      45
     ]
    }
   },
   {
    "box": {
     "id": "cm4",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      90,
      550,
      520,
      20
     ],
     "text": "space: add your reverb between rnbo~ and the speaker for the Mac set (the site adds its own hall)"
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "source": [
      "c0",
      0
     ],
     "destination": [
      "s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "s0",
      0
     ],
     "destination": [
      "q0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "q0",
      0
     ],
     "destination": [
      "rnbo",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "c1",
      0
     ],
     "destination": [
      "s1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "s1",
      0
     ],
     "destination": [
      "q1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "q1",
      0
     ],
     "destination": [
      "rnbo",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "c2",
      0
     ],
     "destination": [
      "s2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "s2",
      0
     ],
     "destination": [
      "q2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "q2",
      0
     ],
     "destination": [
      "rnbo",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "c3",
      0
     ],
     "destination": [
      "s3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "s3",
      0
     ],
     "destination": [
      "q3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "q3",
      0
     ],
     "destination": [
      "rnbo",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "c4",
      0
     ],
     "destination": [
      "s4",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "s4",
      0
     ],
     "destination": [
      "q4",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "q4",
      0
     ],
     "destination": [
      "rnbo",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "c5",
      0
     ],
     "destination": [
      "s5",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "s5",
      0
     ],
     "destination": [
      "q5",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "q5",
      0
     ],
     "destination": [
      "rnbo",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "c6",
      0
     ],
     "destination": [
      "s6",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "s6",
      0
     ],
     "destination": [
      "q6",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "q6",
      0
     ],
     "destination": [
      "rnbo",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "c7",
      0
     ],
     "destination": [
      "s7",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "s7",
      0
     ],
     "destination": [
      "q7",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "q7",
      0
     ],
     "destination": [
      "rnbo",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "c8",
      0
     ],
     "destination": [
      "s8",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "s8",
      0
     ],
     "destination": [
      "q8",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "q8",
      0
     ],
     "destination": [
      "rnbo",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "c9",
      0
     ],
     "destination": [
      "s9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "s9",
      0
     ],
     "destination": [
      "q9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "q9",
      0
     ],
     "destination": [
      "rnbo",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "c10",
      0
     ],
     "destination": [
      "s10",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "s10",
      0
     ],
     "destination": [
      "q10",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "q10",
      0
     ],
     "destination": [
      "rnbo",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "cr",
      0
     ],
     "destination": [
      "sr",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "sr",
      0
     ],
     "destination": [
      "dr",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "dr",
      0
     ],
     "destination": [
      "qr",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "qr",
      0
     ],
     "destination": [
      "rnbo",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "cw",
      0
     ],
     "destination": [
      "tw",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tw",
      4
     ],
     "destination": [
      "nw",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tw",
      3
     ],
     "destination": [
      "bw0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "nw",
      0
     ],
     "destination": [
      "bw0",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "bw0",
      0
     ],
     "destination": [
      "qw0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "qw0",
      0
     ],
     "destination": [
      "rnbo",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tw",
      2
     ],
     "destination": [
      "bw1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "nw",
      0
     ],
     "destination": [
      "bw1",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "bw1",
      0
     ],
     "destination": [
      "qw1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "qw1",
      0
     ],
     "destination": [
      "rnbo",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tw",
      1
     ],
     "destination": [
      "bw2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "nw",
      0
     ],
     "destination": [
      "bw2",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "bw2",
      0
     ],
     "destination": [
      "qw2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "qw2",
      0
     ],
     "destination": [
      "rnbo",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tw",
      0
     ],
     "destination": [
      "bw3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "nw",
      0
     ],
     "destination": [
      "bw3",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "bw3",
      0
     ],
     "destination": [
      "qw3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "qw3",
      0
     ],
     "destination": [
      "rnbo",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ni",
      1
     ],
     "destination": [
      "sv",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "sv",
      1
     ],
     "destination": [
      "tv",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tv",
      1
     ],
     "destination": [
      "dv",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "dv",
      0
     ],
     "destination": [
      "qa",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "qa",
      0
     ],
     "destination": [
      "rnbo",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tv",
      0
     ],
     "destination": [
      "ct",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "bt",
      0
     ],
     "destination": [
      "ct",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ct",
      0
     ],
     "destination": [
      "qh",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "qh",
      0
     ],
     "destination": [
      "rnbo",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "lb",
      0
     ],
     "destination": [
      "df",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "df",
      0
     ],
     "destination": [
      "rnbo",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fn0",
      0
     ],
     "destination": [
      "fp0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fp0",
      0
     ],
     "destination": [
      "rnbo",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fn1",
      0
     ],
     "destination": [
      "fp1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fp1",
      0
     ],
     "destination": [
      "rnbo",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fn2",
      0
     ],
     "destination": [
      "fp2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fp2",
      0
     ],
     "destination": [
      "rnbo",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fn3",
      0
     ],
     "destination": [
      "fp3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fp3",
      0
     ],
     "destination": [
      "rnbo",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fn4",
      0
     ],
     "destination": [
      "fp4",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fp4",
      0
     ],
     "destination": [
      "rnbo",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rnbo",
      0
     ],
     "destination": [
      "dac",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rnbo",
      1
     ],
     "destination": [
      "dac",
      1
     ]
    }
   }
  ]
 }
}