import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import "../../theme"

Rectangle {
	id: appButton

	color:				Gruvbox.accentAqua
	radius:				height/2
	height:				Metrics.wsDotSize
	width:				Metrics.wsActiveWidth

	Behavior on color{ColorAnimation {duration: 200}}

	Process {
		id:		appCommand
		command:	["rofi", "-show", "drun"]
	}
	Text {
		anchors.centerIn:	parent
		text:			""
		color:			Gruvbox.textPrimary
		font.family:		Gruvbox.fontFamily
		font.pointSize:		Gruvbox.fontSizePrimary
	}
	MouseArea {
		anchors.fill:		parent
		cursorShape:		Qt.pointingHandCursor
		hoverEnabled:		true

		onContainsMouseChanged: {
			if (containsMouse) appButton.color = "#8ec07c"
			else appButton.color = Gruvbox.accentAqua
		}
		onClicked: {
			appCommand.running = true
		}	
	}
}
