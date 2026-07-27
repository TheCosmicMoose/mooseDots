import Quickshell
import Quickshell.Io
import Quickshell.Networking
import QtQuick
import "../../theme/"
import "../../services/"

Rectangle {
	id: root

	height: 	Metrics.wsDotSize
	width:		readOut.width + height
	radius:		height/2
	color: {
		if (connectionType === "ethernet") return Gruvbox.accentPurple
		if (connectionType === "wifi") return Gruvbox.accentAqua
		else return Gruvbox.bgModule
	}
	
	property bool showInfo:			false
	property string connectionType:		SystemInfo.networkType
	property string networkName: {
		if (SystemInfo.networkType === "ethernet") return "Ethernet Connected"
		if (SystemInfo.networkType === "wifi") return SystemInfo.networkInfo
		return "No Network Connection"
	}

	property string networkIcon: {
		if (root.connectionType === "ethernet") return ""
		if (root.connectionType === "wifi") return ""
		return "󰱟"
	}

	Behavior on width {NumberAnimation {duration: 50} }
	Behavior on color {ColorAnimation {duration: 200} }

	Row {
		id: readOut
		spacing:		2
		anchors.centerIn:	parent
		width:			type.width + name.width

		Text {
			id:	type
			font.family:		Gruvbox.fontFamily
			font.pointSize:		Gruvbox.fontSizePrimary
			color:			Gruvbox.textPrimary
			
			text:			root.networkIcon			
		}
		Text {
			id:	name
			font.family:		Gruvbox.fontFamily
			font.pointSize:		Gruvbox.fontSizePrimary
			color:			Gruvbox.textPrimary
			visible:		root.showInfo
			elide:			Text.ElideRight
			text: {
				if (!name.visible) {return ""}
				return "| " + root.networkName
			}
			Behavior on width {NumberAnimation {duration: 400}}
		}
	}
	MouseArea {
		anchors.fill:		parent
		cursorShape:		Qt.PointingHandCursor
		hoverEnabled:		true

		onContainsMouseChanged: {
			if (containsMouse) {root.showInfo = true}
			else {root.showInfo = false}
		}
		onClicked: {
			Quickshell.execDetached("nm-connection-editor")
		}
	}
}
