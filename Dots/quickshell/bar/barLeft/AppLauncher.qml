import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import "../../theme"

Rectangle {
	id: appButton

	color:				Theme.accentAqua
	radius:				Theme.dotRadius
	height:				Theme.modDotSize
	width:				Theme.wsActiveWidth

	Behavior on color{ColorAnimation {duration: 200}}

	Process {
		id:		appCommand
		command:	["rofi", "-show", "drun"]
	}
	Text {
		anchors.centerIn:	parent
		text:			""
		color:			Theme.textPrimary
		font.family:		Theme.fontFamily
		font.pointSize:		Theme.fontSizePrimary
	}
	MouseArea {
		anchors.fill:		parent
		cursorShape:		Qt.pointingHandCursor
		hoverEnabled:		true

		onContainsMouseChanged: {
			if (containsMouse) appButton.color = Theme.highlightAqua
			else appButton.color = Theme.accentAqua
		}
		onClicked: {
			appCommand.running = true
		}	
	}
}
