import Quickshell
import QtQuick
import Quickshell.Io
import "../../theme"
import "../../widgets"
import Quickshell.Services.Pipewire

Rectangle {
	id: root

	height:		Theme.modDotSize
	radius:		height/2
	width:		pillDisplay.width + height
	color: {
		if(muted) return Theme.bgPrimary
		else return Theme.accentPurple
	}

	PwObjectTracker {
		objects: [Pipewire.defaultAudioSink]
	}

	property int volume:		sink.audio.volume*100
	property var sink:		Pipewire.defaultAudioSink
	property string sinkRaw:	sink.name.toLowerCase()
	property string audioSink:	{
		if(!sink) return
		if(sinkRaw.includes("headphone") || sinkRaw.includes("headset")) return "headphone"
		if(sinkRaw.includes("speaker") || sinkRaw.includes("hdmi") || sinkRaw.includes("displayport")) return "speaker"
		if(sinkRaw.includes("bluez") || sinkRaw.includes("bluetooth")) return "bluetooth"
		else return "other"
	}
	property bool muted:		Pipewire.defaultAudioSink?.audio.muted ?? false
	property bool showDetails:	false

	property string sinkIcon:{
			if (audioSink === "speaker") return "󰓃"
			if (audioSink === "headphone") return ""
			if (audioSink === "bluetooth") return "󰂰" 
			else return ""
	}
	property string volumeIcon: {
		if (muted) return ""
		if (volume > 75) return ""
		if (volume > 50) return ""
		if (volume > 25) return ""
		else return ""
	}
	
	Behavior on color {ColorAnimation {duration:400}}

	Row {
		id: pillDisplay

		anchors.centerIn:	parent
		spacing:		2
		width:			icon.width + details.width

		Text {
			id: icon
			color: {
				if (muted) return Theme.accentRed
				else return Theme.textPrimary
			}
			font.family:		Theme.fontFamily
			font.pointSize:		Theme.fontSizePrimary

			text:			(root.sinkIcon + " | " + root.volumeIcon)
		}
		Text {
			id: details
			color:			Theme.textSecondary
			font.family:		Theme.fontFamily
			font.pointSize:		Theme.fontSizePrimary
			font.bold:		true

			text: {
				if (!root.showDetails) return ""
				else return (root.volume + "%")
			}
		}
	}
	MouseArea {
		id: mouseArea
		anchors.fill:		parent
		cursorShape:		Qt.PointingHandCursor
		hoverEnabled:		true

		onContainsMouseChanged: {
			if(containsMouse) root.showDetails = true
			else root.showDetails = false
		}
		onClicked: {
			if(!audioPopup.visible) audioPopup.visible = true
			else audioPopup.visible = false
		}
		onDoubleClicked: {
			Quickshell.execDetached("pavucontrol")
		}

	}
	AudioPopup {
		id: audioPopup
		anchorItem:	root
	}
}
