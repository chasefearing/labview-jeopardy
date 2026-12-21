![LabVIEW Jeopardy](labview-jeopardy.png)

# This is Jeopardy! LabVIEW Edition!

A complete Jeopardy game experience built in LabVIEW, with real hardware buzzers read through NI-DAQmx.

Built for the Madison LabVIEW User Group (LVUG) as an exercise in AI-assisted LabVIEW development
with the Zühlke `labview-mcp` tooling.

*Not affiliated with or endorsed by the owners of the Jeopardy! television show.*

## What it does

- A host-run game board: 6 categories x 5 clues per round, Jeopardy and Double Jeopardy rounds,
  then Final Jeopardy.
- 1 to 8 players or teams, with names and scores on the scoreboard.
- Hardware buzzers on DAQ digital inputs. The first press after a clue is armed wins; a player who
  answers wrong is locked out for the rest of that clue.
- Daily Doubles with wagers. A Daily Double reached too early in a round is moved to another tile.
- Every category, clue and setting comes from one file, `game.json`, which you edit with the
  companion editor described below.

## Requirements

- LabVIEW 2026 (64-bit). The project is saved in that version.
- NI-DAQmx driver.
- For buzzers: an NI mioDAQ USB-6421 (or any DAQmx device with four digital inputs), four
  momentary push buttons and wire.

## Running the game

1. Open `LVUGJeopardy.lvproj` in LabVIEW.
2. Check the `DAQ` section of `game.json` (device name, lines, polarity; see below).
3. Open and run `Main.vi`. The host drives the game from the front panel.

Note: a MAX-simulated DAQ device returns changing digital data, so the game sees phantom
buzzer presses on one. Use a real device for play.

## Buzzer wiring

![mioDAQ buzzer wiring](mioDAQ-buzzer-pinout.png)

Each button switches +5 V (pin 24) onto its own digital line. The USB-6421's internal 47 kOhm
pull-downs hold a released line LOW, so no external resistors are needed. A press reads HIGH
(`"Active Low": false`).

| Player | Pin | Signal | DAQmx line    |
|--------|-----|--------|---------------|
| P1     | 25  | P0.0   | `port0/line0` |
| P2     | 26  | P0.1   | `port0/line1` |
| P3     | 28  | P0.2   | `port0/line2` |
| P4     | 29  | P0.3   | `port0/line3` |

+5 V runs out to every player station, so a cable shorted to ground loads the DAQ's +5 V output
(50 mA limit on USB 2.0). If the buttons have LEDs, power them from a separate 5 V supply and tie
its ground to D GND.

## game.json

```json
{
  "Title": "LabVIEW User Group Jeopardy",
  "DAQ": {
    "Device": "Dev1",
    "Lines": "port0/line0:3",
    "Active Low": false,
    "Poll ms": 2
  },
  "Players": ["Team 1", "Team 2", "Team 3", "Team 4"],
  "Rounds": [
    {
      "Name": "Jeopardy",
      "Categories": [
        {
          "Name": "Acronyms",
          "Clues": [
            {"Clue": "DAQ", "Answer": "Data Acquisition", "Value": 200, "Daily Double": false}
          ]
        }
      ]
    }
  ],
  "Final": {"Category": "...", "Clue": "...", "Answer": "..."}
}
```

(Shortened: a real file has 6 categories of 5 clues in each round.) The game checks the file
when it loads it:

- Every key must be present. LabVIEW's `Unflatten From JSON` returns error -375006 for a missing
  key; extra keys are ignored.
- At least one round; each round is exactly 6 categories x 5 clues.
- Values go by row: 200-1000 in round 1, 400-2000 in round 2.
- No Daily Double in rows 1-2.

## Editing the clues: Jeopardy Editor

`Tools/Jeopardy Editor.html` is a single-file editor for `game.json`. It needs no install and no
server.

1. Open it in Microsoft Edge or Google Chrome (it uses the browser's File System Access API).
2. Click **Open game folder...** and pick the folder that holds `game.json`.
3. Edit the title, players, categories, clues and Final, then save. The editor writes `game.json`
   in place and keeps one `game.backup-YYYY-MM-DD.json` per day.

How it works:

- **Values are fixed by row.** Move a clue and its value follows the row it lands on.
- **Daily Doubles stay with the game.** The editor never shows or changes the `Daily Double`
  flags; a flag stays on its board square when clues or categories are moved.
- **Plain ASCII.** Typographic quotes and dashes are converted as you type; any other non-ASCII
  character is flagged and saved as a `\uXXXX` escape.
- **Live reload.** While a folder is open, the editor checks `game.json` every second. If the file
  changes on disk (another tool or an AI assistant writing proposed clues), it merges that change
  with your unsaved edits: fields only the disk changed are loaded and highlighted for you to
  accept or revert, fields only you changed are kept, and fields both changed keep your version
  and are listed as clashes. Each reload is one undo step.
- **Images (for a future game version).** Image files go in `media/` beside `game.json` and a
  clue holds the bare file name in an `"Image"` key. The current game ignores this key.

## Project layout

| Path           | Contents |
|----------------|----------|
| `Main.vi`      | Top-level VI: front panel, event loop, message handling |
| `UI/`          | Panel updates (board, tiles, categories, scoreboard, host controls) |
| `UI/Handlers/` | One VI per message the main loop handles |
| `Logic/`       | Game rules: clue selection, buzz registration, judging, Daily Doubles, Final scoring |
| `IO/`          | `game.json` loading and validation, the DAQmx buzzer task and poller |
| `Typedefs/`    | Shared type definitions (config, state, display, messages, references) |
| `Tools/`       | Jeopardy Editor and a front-panel styling helper VI |

## License

MIT; see [LICENSE](LICENSE).
