import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import "../../theme"

Rectangle {
	id: root

	color:			Gruvbox.accentRed
	radius:			height/2
	height:			Metrics.wsDotSize
	width:			Metrics.wsDotSize

	Process {
		id: 		pbCommand
		command: ["wlogout", "-b", "6"]
	}
	Text {
		anchors.centerIn:		parent
		text: 				"⏻"
		color:				Gruvbox.textPrimary
		font.family:			Gruvbox.fontFamily
		font.pointSize:			Gruvbox.fontSizePrimary
	}
	MouseArea {
		anchors.fill:			parent
		cursorShape:			Qt.PointingHandCursor
		hoverEnabled:			true

		onContainsMouseChanged: {
			if(containsMouse) root.color = "#fb4934"
			else root.color = Gruvbox.accentRed
		}
		onClicked: {
			pbCommand.running =  true
		}
	}
}

