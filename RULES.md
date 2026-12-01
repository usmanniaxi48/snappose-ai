# SnapPose AI UI Rules
1. Do not repeat yourself. If a widget, style or logic is used in more than one place, make it one reusable widget in lib/widgets and reuse it.
2. Never hardcode colors, font sizes, spacing, radii or text styles inside screens. Always use the theme (lib/core/theme) and DESIGN.md.
3. All screens go in lib/screens, one file per screen. Keep each file small. Split big widgets into smaller ones.
4. Strings, asset paths and numbers used more than once go in a constants file.
5. Use the single logo at assets/images/logo.png everywhere. No placeholder boxes.
6. Mock data only. No Firebase or backend until I ask.
7. Match the Stitch design for each screen. Do not add screens, buttons or features I did not ask for.
8. After each change run flutter analyze and fix all issues.
9. Ask me before adding any new package.
