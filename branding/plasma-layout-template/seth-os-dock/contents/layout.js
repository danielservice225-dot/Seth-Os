// SETH-OS optional centered dock template for KDE Plasma 6.
var plasma = getApiVersion(1);

const panel = new Panel();
panel.location = "bottom";
panel.alignment = "center";
panel.lengthMode = "fit";
panel.height = Math.round(gridUnit * 3.4);
panel.hiding = "none";
panel.floating = true;
panel.opacity = "translucent";

function addIfAvailable(pluginId) {
    if (knownWidgetTypes.includes(pluginId)) {
        return panel.addWidget(pluginId);
    }
    print("SETH-OS Dock: optional widget unavailable: " + pluginId);
    return null;
}

const launcher = addIfAvailable("org.kde.plasma.kickoff");
if (launcher) {
    launcher.currentConfigGroup = ["General"];
    // Use the icon supplied by KDE/Papirus, not a project-drawn replacement.
    launcher.writeConfig("icon", "start-here-kde");
    launcher.writeConfig("showLabels", false);
}

const tasks = addIfAvailable("org.kde.plasma.icontasks");
if (tasks) {
    tasks.currentConfigGroup = ["General"];
    tasks.writeConfig("fill", false);
    tasks.writeConfig("iconSpacing", 2);
    tasks.writeConfig("indicateAudioStreams", true);
    tasks.writeConfig("maxStripes", 1);
    tasks.writeConfig("showOnlyCurrentDesktop", false);
    tasks.writeConfig("showOnlyCurrentScreen", false);
    tasks.writeConfig(
        "launchers",
        "applications:org.kde.dolphin.desktop,applications:org.kde.konsole.desktop,preferred://browser,applications:systemsettings.desktop"
    );
}

addIfAvailable("org.kde.plasma.systemtray");
addIfAvailable("org.kde.plasma.digitalclock");
addIfAvailable("org.kde.plasma.showdesktop");
