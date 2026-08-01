import Quickshell
import Quickshell.Io
import Quickshell.Networking
import QtQuick
import "../../theme/"
import "../../services/"

Rectangle {
	id: root

	height: 	Theme.modDotSize
	width:		networkRow.width + height
	radius:		Theme.dotRadius
	color: 		networkColor

	property bool wired:		Networking.devices.values[0].connected
	property bool wifi:		Networking.devices.values[1].connected
	property bool connected:	wired||wifi
	property string wifiName:	Networking.devices.values[1].networks.values[0].name
	property string wiredAddress:	Networking.devices.values[0].networks.address
	property bool fullConnection:	Networking.connectivity == 4
	property bool showDetails:	false
	property real signalStrength: {
		if(wifi) {
			return Networking.devices.values[1].networks.values[0].signalStrength
		}
		else return 0
	}
	property string networkIcon: {
		if(wired) {
			if(fullConnection) return ""
			else return "󰈀"
		}
		if(wifi) {
			if(fullConnection) {
				if(signalStrength > 0.8) return "󰤨"
				if(signalStrength > 0.6) return "󰤥"
				if(signalStrength > 0.4) return "󰤢"
				if(signalStrength > 0.2) return "󰤟"
				else if(signalStrength <= 0.2) return "󰤯"
			}
			else return "󰤫"
		}
		else return "󰅛"
	}
	property color networkColor: {
		if(wired) return Theme.accentOrange
		if(wifi) return Theme.accentAqua
		else return Theme.bgModule
	}

	Behavior on width {NumberAnimation {duration:Theme.animDuration}}
	Behavior on color {ColorAnimation {duration:Theme.animDuration}}

	Row {
		id: networkRow
		anchors.centerIn:	parent

		Text {
			id: iconDisplay
			font.family:	Theme.fontFamily
			font.pointSize:	Theme.fontSizeLarge
			color:		Theme.textPrimary
			text:		root.networkIcon
		}
		Text {
			id: detailsDisplay
			font.family:	Theme.fontFamily
			font.pointSize:	Theme.fontSizePrimary
			color:		Theme.textSecondary
			text: {
				if(!root.showDetails) return ""
				if(root.wired) return " | " + root.wiredAddress
				if(root.wifi) return " | " + root.wifiName
				else return " | Disconnected"
			}
		}
	}
	MouseArea {
		anchors.fill:		parent
		hoverEnabled:		true

		onContainsMouseChanged: {
			if(containsMouse)root.showDetails = true
			else root.showDetails = false
		}
		onClicked: {

		}
		onDoubleClicked: {
			Quickshell.execDetached("nm-connection-editor")
		}
	}
}
