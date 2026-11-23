# Fini poses

The pose PNGs in `assets/mascot/` are drawn from `assets/logo/safini-mascot.png` (the brand art, `FiniPose.phone`) with the Codex desktop app's
image generation, one run per pose:

    codex exec --skip-git-repo-check -s workspace-write -i safini-mascot.png - < prompt.txt

Then cropped to the character, scaled to 600px on the long side, and quantized to 256 colours
(21-29 KB each instead of ~250 KB). Keep new poses the same way so they sit at the same scale.

Shared prompt, with POSE replaced:

> The attached image is Fini, the Safini app mascot: a cute penguin with a dark pine-green baseball cap
> worn backwards, round yellow glasses, orange beak and feet, very dark green-black body, cream-white
> belly, flat vector cartoon style with soft shading and a thin dark outline. Draw the SAME character in
> the SAME art style, proportions and exact colors, in a new pose: POSE No text, no sticker border, no
> white outline, no background: fully transparent background PNG, square 1024x1024, full body,
> character centered with a little padding.

| File | Pose | Used for |
| --- | --- | --- |
| fini-wave.png | waving hello with the right flipper raised high, big friendly open-beak smile | kid hello, no-child Today |
| fini-cheer.png | jumping with joy, both flippers raised high above the head, eyes happily closed in upward arcs, huge open-beak smile, feet off the ground, a few small gold sparkles around (sparkles only, no confetti). | 5 of 5, phone connected, kid setup done |
| fini-point.png | standing turned three-quarters to the viewer's right, pointing with the left flipper toward the right edge of the image as if presenting something, friendly smile, the other flipper on the hip. | Fini's bubble (points at it) |
| fini-oops.png | oops / slightly worried: one flipper scratching the back of the head under the cap, an awkward apologetic smile with a single small blue sweat drop near the cap, eyebrows raised. | errors, battery tips |
| fini-wait.png | patiently waiting: holding a dark green smartphone in both flippers and looking at its screen, the screen shows three small white loading dots, a calm curious expression. | waiting for the kid's phone, kid Today "sent to parent" |
| fini-relax.png | relaxing happily, leaning back on a small cream deck chair with both flippers behind the head, eyes content, a small warm sun with soft rays floating beside him. | kid Today with nothing to do |
| fini-peek.png | curious and friendly, peeking from behind a large pine-green rounded card, only the head, cap, glasses and two flippers visible over its top edge, eyes looking to the side with a gentle smile. | kid hello "your parent sees" |
| fini-kid-phone.png | scene, not a pose: Fini points at a smaller kid penguin (rosy cheeks, mint scarf, no cap) who holds its own glowing phone. References: fini-point.png + avatar char_01. | kid phone question |
| fini-gift.png | scene: Fini beaming, holding out an open pine-green gift box with gold ribbon, a checklist, hourglass, star and heart rising out of it, confetti and sparkles. References: fini-cheer.png + fini-point.png. | "try Pro for free" |
| fini-sleep.png | sleeping on a cream pillow, eyes closed in calm arcs, round yellow glasses on, a pine-green nightcap with light mint stars, white trim and a white pom-pom instead of the cap, a gold crescent moon and three gold sparkles above. Drawn by the team; made transparent by redrawing it with the prompt "redraw EXACTLY, only remove the background". | home-screen widget at night, every other night |
| fini-sleep-zzz.png | asleep on the belly in the usual backwards cap and glasses, blue "Z Z Z" rising to the upper right. Drawn by the team as a small picture, redrawn 1:1 at full size. | home-screen widget at night, the other nights |

# Object art (no emoji)

The app never shows an emoji: tasks, gifts and app categories store an emoji as their key, and
`lib/core/art/safini_art.dart` maps each key to a picture in `assets/art/`. Kids are always a penguin
(`assets/avatar/characters/`). A new emoji key needs a new picture; `test/safini_art_test.dart` fails
on any emoji in app code without one.

The Codex CLI ships inside the ChatGPT app:
`/Applications/ChatGPT.app/Contents/Resources/codex-cli/CodexCLI.app/Contents/MacOS/codex`.
One run per picture, with the mascot as the style reference:

    codex exec --skip-git-repo-check -s workspace-write -i safini-mascot.png - < prompt.txt

Prompt, with SUBJECT and NAME replaced:

> Generate ONE image with your image generation tool and save it as out/NAME.png in the current folder.
> Style reference: the attached image is Fini, the Safini app mascot. Draw in the SAME flat vector
> cartoon style: soft shading, a thin dark outline (#0C231C), and the Safini palette: pine green
> #1A5C4A, light mint #DCEDE5, coin gold #E8A33D, warm orange #E07A3F, cream #F7F5F0, plus natural
> colors where the object needs them. Subject: SUBJECT. App icon illustration of a single object or
> small group, no character, no penguin, no people, no text, no letters, no numbers, no logos, no
> sticker border, no white outline, fully transparent background PNG, square 1024x1024, centered with
> generous padding, simple shapes that stay readable at small sizes.

About 2 minutes each; five at a time in parallel works. Then crop to the alpha bounds, pad 6% to a
square, scale to 256px and quantize to 256 colours (about 12 KB each).
