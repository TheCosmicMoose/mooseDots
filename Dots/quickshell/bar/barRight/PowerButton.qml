import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import "../../theme"

Rectangle {
	id: root

	color:			Theme.accentRed
	radius:			Theme.dotRadius
	height:			Theme.modDotSize
	width:			Theme.modDotSize

	Process {
		id: 		pbCommand
		command: ["wlogout", "-b", "6"]
	}
	Text {
		anchors.centerIn:		parent
		text: 				"⏻"
		color:				Theme.textPrimary
		font.family:			Theme.fontFamily
		font.pointSize:			Theme.fontSizePrimary
	}
	MouseArea {
		anchors.fill:			parent
		cursorShape:			Qt.PointingHandCursor
		hoverEnabled:			true

		onContainsMouseChanged: {
			if(containsMouse) root.color = Theme.highlightRed
			else root.color = Theme.accentRed
		}
		onClicked: {
			pbCommand.running =  true
		}
	}
}

