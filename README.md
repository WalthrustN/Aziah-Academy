# Aziah Academy

A learning app for Aziah with four subjects: **Reading**, **Math**, **Science** and **Geography**.
It's built with Flutter, so one codebase runs on iPhone/iPad, Android, Windows, Mac, Linux and the web.

## What's in it (v0.1)

| Subject | Playable levels | Planned |
|---|---|---|
| Reading (Read Write Inc.) | Group A sounds, Group B sounds + oral blending, Group C words, Ditty special friends | Red → Grey |
| Math | Counting to 10, adding within 5 / 10 / 20, taking away within 5 / 10, equal groups (×), sharing (÷) | Number pairs, shapes, patterns |
| Science | Animal babies, float or sink, senses, weather | How plants grow |
| Geography | Land or water, animals and continents, flags | Simple maps |

- Each round has 5 questions. Answering everything right first time earns 3 stars,
  and 2 or more stars unlocks the **Next level** button.
- Math is visual: groups slide together for +, items get crossed out for −,
  equal groups for ×, and sharing onto plates for ÷.
- Stars are saved on the device.
- **Your own pictures:** every character, object and background is an image slot.
  See [`assets/images/README.md`](assets/images/README.md) for the file names.

## First-time setup

1. Install Flutter: https://docs.flutter.dev/get-started/install
   (iPhone and Mac builds need a Mac with Xcode. Android needs Android Studio.)
2. Clone the repo and generate the platform folders. This only adds the native
   project files and leaves `lib/` alone:
   ```bash
   git clone <your repo URL> aziah_academy
   cd aziah_academy
   flutter create --org com.walthrust --project-name aziah_academy \
     --platforms=android,ios,web,windows,macos,linux .
   flutter pub get
   flutter test
   ```
3. Run it:
   ```bash
   flutter run -d chrome     # quickest way to try it
   flutter run               # a connected phone or emulator
   flutter run -d macos      # or windows / linux
   ```
4. Commit the generated `android/`, `ios/` etc. folders so you only do step 2 once.

## Reading curriculum

The Read Write Inc. chart from school (photo + typed table) is in [`docs/reading-curriculum.md`](docs/reading-curriculum.md).

## Adding content

All questions live in `lib/data/curriculum.dart`. To add a question, add a
`(name, emoji, answer)` line to a level. To add a level, add a `QuizLevel`
or `MathLevel` to a subject's list.

## Roadmap

1. Audio: read the prompts aloud, say the speed sounds, and record-your-own-voice slots
2. Reading Red → Grey levels
3. Parent screen: reset progress, unlock any level
4. Plants, maps, shapes, patterns
