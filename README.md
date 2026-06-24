## Week 2 — Challenges Overview

### Challenge 1 — Dismissible Task Manager

A task management screen built for Palestinian aid volunteers. It displays a list of real volunteer tasks and allows two interactions: swipe left to dismiss a task (with a red delete background), and drag the handle on the left to reorder priorities.

After dismissing a task, a SnackBar appears with an Undo button that restores the item to its original position. Each task also has a checkbox — checking it strikes through the task text with a single continuous line to mark it as done without removing it from the list.

**Widgets used:** `Dismissible`, `ReorderableListView`, `ReorderableDragStartListener`, `SnackBar`, `Checkbox`, `RichText`

**Difficulties:**
- The strikethrough line was rendering word-by-word instead of across the full task text. This happened because `TextDirection.rtl` inside a `Text` widget breaks the text into separate runs. Switching to `RichText` with a single `TextSpan` fixed it.
- `ReorderableListView` requires every item to have a unique `Key` — using `ValueKey(task)` on both `Dismissible` and the list item solved key conflicts.

---

### Challenge 2 — Colour Matching Drag & Drop

A drag-and-drop colour matching game themed around Palestinian cities. Three draggable coloured circles (Gaza → red, Jerusalem → green, Haifa → blue) must be dragged to their matching bordered containers below.

Correct drops lock the item in place and show a ✓. Wrong drops are visually rejected. When all three are matched a congratulations banner appears. A reset button restores the game to its initial state.

**Widgets used:** `Draggable`, `DragTarget`, `AnimatedContainer`

**Difficulties:**
- Matching logic had to be done entirely through the `data` field of `Draggable` (a `CityColor` object) rather than string or index comparisons, as required. `onWillAcceptWithDetails` compares `details.data.color.value` directly.
- After a correct match, the original draggable needed to visually disappear without being removed from the list, so it renders as a faded ghost instead of being conditionally hidden.

---

### Challenge 3 — Sequential Loading Dots

An animated loading indicator using the colours of the Palestinian flag (black, green, red). Three dots animate one after the other in a continuous loop — each dot scales up and fades in, then back down, with a 250ms offset between them.

**Widgets used:** `AnimationController`, `AnimatedBuilder`, `Tween`, `CurvedAnimation`, `Transform.scale`, `Opacity`

**Difficulties:**
- Managing three separate `AnimationController` instances required careful `initState` and `dispose` handling. Each controller is disposed in a loop inside `dispose()` to avoid "controller used after dispose" errors.
- Sequential timing is handled with `Future.delayed` offsets (0ms, 250ms, 500ms) before calling `repeat(reverse: true)` on each controller. The `if (!mounted) return` guard inside each delayed callback prevents state updates if the widget is removed before the delay completes.