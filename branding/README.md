# SETH-OS visual identity

This directory contains original SETH-OS artwork and desktop assets.

- `seth-os-wallpaper.svg`: default 16:9 desktop wallpaper.
- `seth-os-wallpaper-aurora.svg`: abstract blue aurora variant.
- `seth-os-wallpaper-lagoon.svg`: Côte d’Ivoire-inspired lagoon variant.
- `seth-os-wallpaper-elephant.svg`: Côte d’Ivoire savanna and elephant edition.
- `seth-os-wallpaper-elephant-night.svg`: night landscape and elephant edition.

The default wallpaper is applied automatically at the first KDE Plasma login after installation. If application fails, it is retried on the next login. Users can select the other variants from Plasma's wallpaper settings.

The centered translucent panel is not yet enabled. It will be integrated only after its applet layout is validated against the exact Plasma 6 version used by the ISO.

Artwork is original project content and may be redistributed with SETH-OS under CC0-1.0. Do not use Ubuntu or KDE trademarks in a way that suggests official endorsement.


## Plasma glass style

The SETH-OS Plasma style is installed in `/usr/share/plasma/desktoptheme/SETH-OS`.
Its panel background uses Plasma's documented nine-slice SVG frame, with a dark navy glass treatment and a subtle cyan edge. The style enables the Plasma background-contrast effect for legibility. The style is selected during first login when `plasma-apply-desktoptheme` is available; otherwise the user configuration is prepared for the next session.

The glass style is a visual skin only. It does not yet change the panel's geometry or create the centered dock layout; that must be validated separately against the exact Plasma 6 build before being enabled by default.
\nThe live welcome screen, Calamares installer branding and Plymouth boot splash are separate from desktop wallpaper/theme assets. Their exact Kubuntu 26.04 components must be identified and tested before replacing their artwork. `tools/inspect-live-branding.sh` is a read-only inventory helper for the live environment.\n
## Konsole glass terminal

SETH-OS installs a dedicated Konsole profile with a dark navy translucent background, blur where supported by the compositor, readable light text and a coordinated color palette. The profile is selected for new users and applied once at first Plasma login for existing users; users can still customize it afterward. Transparency depends on Plasma/KWin compositing being enabled and may be unavailable in some virtual machines or remote sessions.

## Centered Windows 11-style dock

On first Plasma login, SETH-OS creates a compact, floating, translucent bottom panel aligned to the center, with the launcher, pinned applications, task manager, system tray, clock and show-desktop widget when available. The helper backs up the existing Plasma panel configuration and removes the old panel only after the new template has loaded and created a replacement. The layout remains native KDE Plasma and adapts to screen size; transparency depends on KWin compositing.

## SETH-OS session identity

The desktop session chooser labels the supported Plasma session as SETH-OS. Upstream session launch commands and package identifiers are preserved; the Ubuntu `ID=ubuntu` value remains unchanged for APT and system compatibility. Visible release name, support URLs and LSB description use SETH-OS branding.

## SETH-OS global visual theme

SETH-OS adds a dedicated navy/cyan color scheme and an Aurorae window decoration. The titlebar controls are ordered on the left like macOS: red close, yellow minimize and green maximize/restore. The theme uses translucent navy titlebars and KWin blur where the graphics compositor supports it. New user accounts receive the window-manager defaults from `/etc/skel`; existing accounts receive them at first Plasma login. The window decoration is a native KWin/Aurorae theme, not a mockup. Some third-party applications may retain their own client-side titlebars and may not follow KWin decoration settings.

## SETH-OS application launcher

SETH-OS uses the upstream Papirus Dark icon theme for a consistent, professionally maintained icon family. The Kickoff menu uses the native KDE launcher icon (`start-here-kde`); no project-drawn replacement icon is shipped. SDDM receives the same Papirus Dark icon-theme preference while retaining Breeze authentication components. The launcher remains the native Plasma application menu: search, categories, favorites, session actions and installed applications keep their normal behavior. Its hover/click feedback and menu transitions are provided by Plasma's native animation system; no fake animation overlay is used.
