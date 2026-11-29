CHRONO — THE MONSOON SPIRE | AAA PRESENTATION BUILD

WHAT CHANGED
- Added a startup-only fullscreen intro-video stage using assets/chrono_intro.mp4.
- Added a Skip Intro button and Space/Escape skip behavior. Intro playback is muted-autoplay so no confirmation button is required.
- Replaced the previous canvas-only loading slideshow with three full-bleed 16:9 image backgrounds and a decode/font readiness progress bar.
- Progress reflects completion of all three image decode tasks and document font readiness.
- Added premium layered glass/metal UI styling, textured navigation tiles, subtle menu ambient lighting, and a menu-only canvas lighting pass.
- Added full-screen image-backed result screens that fade in from black: storm/red failure and nature/gold victory.

PRESERVED
- Existing single game animation loop, canvas world renderer, procedural level generation, biome data, player controls, movement, gravity, collision/update logic, morphing, EMP, Ghost Echo, garage, briefing, HUD, scoring and mission progression.
- Existing audio engine and in-game sound effects.

ASSET NOTES
- Three loading images are supplied as 1920x1080 PNG files. The source artwork was 1672x941 (16:9); it has been upscaled with Lanczos and restrained sharpening, not cropped or stretched.
- The third loading image is the standalone Chrono key-art poster; its title treatment is part of that source image.
- All paths are relative to index.html and work in the included assets folder.

RUN LOCALLY
1. Extract the ZIP while preserving its folder structure.
2. Open index.html in a current version of Chrome or Edge.
3. The intro starts muted automatically; ordinary browser interaction can unlock its soundtrack. The loader then runs automatically.

DEPLOY
- Netlify: drag the extracted project folder into Netlify Drop, or connect the folder's Git repository.
- Render: create a Static Site from the repository; publish directory is "." and no build is required.
- Keep the assets folder beside index.html. Do not upload index.html by itself.

TESTING
- Static JavaScript syntax and HTML structure are checked in this build step. Browser playback still depends on the user's browser autoplay policy and local media support.

VALIDATION NOTE
- The final inline JavaScript passed `node --check`.
- All referenced video/image asset paths were verified in the release folder; all three loading PNGs are 1920x1080.
- A full automated browser visual run could not be completed in this environment because Chromium navigation was blocked by its execution policy. Please do the first visual run in your local Edge/Chrome after extraction.

STARTUP HANDOFF FIX
- Intro video starts automatically in muted mode so browser autoplay restrictions do not block the sequence.
- The separate “PLAY CINEMATIC WITH SOUND” prompt has been removed.
- The first ordinary click, tap, or key press attempts to unlock the video's soundtrack when the browser permits it.
- When the video ends or is skipped, the loading screen starts automatically.
- If the video asset is missing, unsupported, or cannot start, the game automatically falls through to loading rather than getting stuck.
- The loading screen is mandatory: after all poster assets decode, it replays all three posters for 4.2 seconds each before the main menu can appear.

MANDATORY LOADING HANDOFF REPAIR
- The loading UI is promoted above the intro and menu in the screen stack.
- Starting the loader explicitly hides the home menu before showing loading art.
- The loader cannot finish before all image-decode attempts and font readiness have settled.
- After readiness, each of the three loading posters is shown for 4.2 seconds (12.6 seconds total).
- The loader cannot be skipped by Space or an old optional skip control.
- Only the loader's completion routine can reveal the home menu.
