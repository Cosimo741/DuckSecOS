// DuckSecOS panel: duck kickoff, task manager, pager (cube faces), clock.
var panel = new Panel();
panel.location = "bottom";
panel.height = 44;
panel.floating = true;
var kickoff = panel.addWidget("org.kde.plasma.kickoff");
kickoff.currentConfigGroup = ["General"];
kickoff.writeConfig("icon", "ducksecos");
kickoff.writeConfig("favoritesDisplay", 1);
panel.addWidget("org.kde.plasma.pager");
panel.addWidget("org.kde.plasma.icontasks");
panel.addSpacer();
panel.addWidget("org.kde.plasma.systemtray");
panel.addWidget("org.kde.plasma.digitalclock");
panel.addWidget("org.kde.plasma.showdesktop");
