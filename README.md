# Motion Lab

## Set up
    flutter create motion_lab --empty
Copy `pubspec.yaml`, `lib/`, `test/`, `assets/`, `NOTES.md` into that folder (overwrite what exists), then:

    flutter pub get
    flutter analyze
    flutter test
    flutter run

If pub get complains about a version, use the commands from the sheet instead:
`flutter pub add animations lottie rive:^0.13.20`

## Needs you
1. Put one Lottie `.json` in `assets/lottie/` named `heart.json`, and one `.riv` in `assets/rive/` named `demo.riv`. If your Rive file has a different state machine or input name, change the three constants at the top of `lib/demos/designer_demo.dart` (`_riveMachine`, `_riveInput`; the input must be a bool).
2. Fill the source and licence table in `NOTES.md`, plus the lines marked FILL IN.
3. Run each demo once and confirm the observation answers in NOTES.md.
4. Git: commit and push the tags below to the pair repo.
5. Part 6 (Firebase) in your own repo, with your own screenshots.
6. Screen recording under 60 s, and show the work to the instructor before the session ends.

## Which files go with which tag
| Tag | Files |
|---|---|
| p1-setup | pubspec.yaml, assets/, lib/main.dart |
| p2-implicit | lib/demos/implicit_demo.dart, tween_demo.dart |
| p3-explicit | explicit_demo.dart, staggered_demo.dart, staggered_list_demo.dart, physics_demo.dart |
| p4-motion | hero_demo.dart, precanned_demo.dart, onboarding_demo.dart, animated_list_demo.dart, shopping_list_demo.dart |
| p5-custom | custom_demo.dart, ring_demo.dart, dots_demo.dart, designer_demo.dart, lib/widgets/, assets files |
| tests / notes | test/animations_test.dart, NOTES.md |
