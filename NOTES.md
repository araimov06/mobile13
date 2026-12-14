# Motion Lab: lab notes

## Sources and licences (rule 5: a file without these scores zero for its task)

| File                     | Source URL                                                     | Author        | Licence               |
| ------------------------ | -------------------------------------------------------------- | ------------- | --------------------- |
| assets/lottie/heart.json | https://lottiefiles.com/free-animation/spotify-like-NP83a6FDf5 | vignesh vicky | Lottie Simple License |
| assets/rive/demo.riv | FILL IN | FILL IN | FILL IN |

## Inline questions

### Part 1
1. First question of the decision tree on docs.flutter.dev/ui/animations: FILL IN (read the page and copy it in your own words).
2. Pre-canned, Shared element (Hero) and Animated list. You never create a controller there, but OpenContainer / FadeThroughTransition, Hero flights and AnimatedList all run an AnimationController inside the framework.
3. With timeDilation = 5.0 the page transition of the route that opens the demo also becomes 5x slower (300 ms becomes 1500 ms). So do the ripple on the list tile and the FAB press.

### Part 2 (check each one by running it)
1. Tapping twice quickly while the box grows: it turns around from where it is. Example: 300 ms into a 600 ms easeInOut grow the box is about 160 px (the curve is at 0.5, so 100 + 0.5 × 120 = 160). The second tap sets a new end of 100 and the widget animates from 160 to 100. It does not jump and it does not restart from 100. An implicit animation always starts from the value it is showing right now.
2. With begin: 0.5 the logo starts at 0.5 and animates to 0 when the screen opens (begin and end differ on the first build). After that begin is ignored: every later tap animates from the current value to the new end.
3. elasticOut goes past the end point and comes back. bounceOut does not: it bounces off the end but never exceeds it. It is still a tween between two values: the tween is linear, the curve only feeds it a t that can leave [0, 1]. For Tween(100, 200) and a curve value of 1.1 the result is 210.

### Part 3 (check each one by running it)
1. Console error: "... was disposed with an active Ticker". It comes from the controller line in the State: the controller was created (so it owns a ticker) and the commented-out `_controller.dispose()` in `dispose()` never stopped it.
2. Critical damping = 2 × √(180 × 1) = 2 × 13.42 = 26.83. damping 12 is below that: the card overshoots the centre and wobbles back. damping 30 is above it: no overshoot, it creeps to the centre more slowly. Any damping of 26.83 or more gives no overshoot.
3. Width (0.25 to 0.6) and radius (0.5 to 0.8) overlap between 0.5 and 0.6. Radius and colour (0.75 to 1.0) overlap between 0.75 and 0.8. Strictly one after another: opacity 0.0 to 0.25, width 0.25 to 0.5, radius 0.5 to 0.75, colour 0.75 to 1.0.
4. AnimatedBuilder rebuilds only its own builder subtree (one Text, or one Container). setState in an addListener rebuilds the whole State.build every frame: Scaffold, AppBar, buttons and all. At 60 frames per second that is 60 full rebuilds per second for a one-line change.

### Part 4
1. Two Heroes with the same tag on one screen: "There are multiple heroes that share the same tag within a subtree." It is thrown when the route transition starts (the push), not when the screen is built.
2. The data is gone from `_items`, but the row is still on screen for 300 ms. The list needs a widget to draw for each of those frames, and it only gets it from the builder you pass.
3. SharedAxisTransition tells the user that two screens are neighbours in space or in a flow. Use it for onboarding steps, a settings sub page, a multi-step form. FadeThroughTransition is for screens that are not related to each other, such as the tabs of a bottom navigation bar.

### Part 5
1. Without `super(repaint: progress)` the wave freezes. Nothing tells the render object that the animation changed, and the widget is not rebuilt either. Setting `shouldRepaint` to true does not help, because it is only asked when a rebuild gives the CustomPaint a new painter object, and no rebuild happens.
2. Length in seconds = (op − ip) / fr. Example: fr 30, ip 0, op 90 gives 90 / 30 = 3 s. composition.duration is the same 3 s. FILL IN the real numbers from your own file.
3. A Rive state machine reacts at run time to inputs (a bool, a number or a trigger) and blends between states, so one file can show many behaviours. A Lottie file is one fixed timeline.
4. CustomPainter is better when the file size must stay tiny (a few lines of code against a JSON of kilobytes), when colours must follow the theme (Lottie colours are baked in), and when the shape comes from data, such as a ring at 0.75 or a chart.

## Checkpoint questions

1. One frame of the explicit demo: the screen refresh (vsync) makes SchedulerBinding call every Ticker. The Ticker is created by `SingleTickerProviderStateMixin` in explicit_demo.dart, when the AnimationController line in `_ExplicitDemoState` passes `vsync: this`. The ticker calls the AnimationController (same file), which sets its value and notifies listeners. CurvedAnimation `_turns` (same file) maps that linear value through easeInOut. RotationTransition (created in `build`, same file) listens to `_turns`, rebuilds, and gives its Transform a new angle. The render object (RenderTransform) repaints the logo.
2. Implicit: ImplicitDemo, because only the end value changes and Flutter does the rest. Explicit: ExplicitDemo, because it needs forward, reverse, repeat, stop and a slider that scrubs. Switch from implicit to explicit when you need to stop, repeat, scrub, react to the status, or run several animations on one clock.
3. The Tween decides which values (begin to end). The Curve decides how fast it gets there. Tween(100, 200) at half the duration: linear gives 100 + 0.5 × 100 = 150. easeIn is smaller: at t = 0.5 the curve is about 0.32, so the value is about 131.
4. A Hero needs the same tag on the old and the new route. Without it there is no flight, and a duplicate tag on one screen throws an error. AnimatedList needs its GlobalKey and an insertItem or removeItem call for every change in the data. Without that the list shows the wrong item or throws a RangeError, and nothing animates.
5. Dispose: the controller owns a ticker. If the State goes away without it, the ticker keeps running: an error in debug and a leak in release (the State stays in memory and keeps getting frames). vsync: it ties the ticker to the screen refresh and mutes it while the screen is not visible. Without it an animation would keep ticking off screen and waste battery.
