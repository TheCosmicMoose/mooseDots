import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import "../../theme"

Text {
	id: 	root

	color:			Gruvbox.textPrimary
	font.bold:		true
	font.family:		Gruvbox.fontFamily
	font.pointSize:		11
	topPadding:		Metrics.barPadding

	//text: Hyprland.activeToplevel ? Hyprland.activeToplevel.title: "Desktop"
	text: {
		if (!Hyprland.activeToplevel) return "Desktop"
		if (!Hyprland.activeToplevel.wayland) return "...Loading"
		else return Hyprland.activeToplevel.wayland.appId
	elide: right
	}
}
