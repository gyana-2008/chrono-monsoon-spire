CHRONO — THE MONSOON SPIRE
MOBILE + AUDIO OPTIMIZATION RELEASE
G.TECH STUDIOS | Mumbai 2099

WHAT CHANGED
- Mobile landscape and portrait sizing now follows the browser VisualViewport, including its visible width, height and offsets. This helps fit the game between Android browser and system bars.
- Added adaptive layouts for short landscape phones: loading poster text and the progress card use a compact two-column dock so the bar stays visible.
- Added responsive portrait layouts for loading, menu and garage.
- The garage now uses narrow side panels in landscape so the 3D chassis area remains visible; portrait uses a scrollable stacked layout.
- Replaced the two square left/right movement keys with a circular analog thumbstick. It feeds the same ArrowLeft/ArrowRight input keys, so gameplay movement and physics were not rewritten.
- Reorganized the mobile action buttons into a compact right-side grid for Jump, Morph, Loop, EMP and Purge.
- Moved the in-game communication panel above the control dock and reduced mobile HUD overlap.
- The first mobile tap/key can request browser fullscreen and, where supported, landscape orientation. The game still adapts when the browser declines either request.
- Audio banks are decoded asynchronously while the visual loading screen is displayed. The first tap only resumes/unlocks the Web Audio context; it no longer performs the large decode during the intro.
- Intro video re-encoded as H.264/AAC, 1920x1080, 30 fps with fast-start metadata. Duration 43.6 seconds.

GAME FLOW
Fresh launch -> intro video -> three loading posters + progress -> main menu -> game.
The intro is muted for autoplay compatibility. Browsers require a user gesture before audible media/Web Audio can play; the first tap/key unlocks sound automatically, without a separate audio confirmation button.

LOCAL TEST
1. Extract the ZIP while preserving this folder and its assets subfolder.
2. Open index.html in Chrome or Edge, or use START_GAME.bat on Windows.
3. Keep assets/ beside index.html. Do not rename/move any asset.
4. On a phone, use the hosted HTTPS URL for best video and audio compatibility.

RENDER UPDATE (IMPORTANT)
The existing Render Static Site is configured to publish the repository folder:
CHRONO_BOT_LOADING_FLOW_FIXED
Keep that Root Directory, Build Command `echo "No build required"`, and Publish Directory `.`.
To update the live site:
1. Extract this ZIP.
2. In your local clone of https://github.com/gyana-2008/chrono-monsoon-spire, replace the existing CHRONO_BOT_LOADING_FLOW_FIXED folder with this folder from the ZIP.
3. Commit and push the replacement to the main branch.
4. Render should automatically build the new commit. Confirm the deploy is Live before testing the URL.
Do not upload the ZIP itself into the publish directory; the folder must contain index.html and assets/.

PRESERVATION
This pass changes responsive presentation, the touch input bridge, visible viewport sizing, audio initialization timing and intro media encoding. The existing game movement/physics, collision, level progression, missions, garage options, morphing, EMP, Ghost Echo and original keyboard bindings are retained.
