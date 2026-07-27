import Quickshell
import QtQuick
import Quickshell.Io
import "../../theme"
import Quickshell.Services.Pipewire

Rectangle {
	id: root

	height:		Metrics.wsDotSize
	radius:		height/2
	width:		pillDisplay.width + height
	color: {
		if(muted) return Gruvbox.bgPrimary
		else return Gruvbox.accentPurple
	}

	PwObjectTracker {
		objects: [Pipewire.defaultAudioSink]
	}

	property int volume:		Math.round(Pipewire.defaultAudioSink.audio.volume)
	property string audioSink:	"Speaker"
	property bool muted:		Pipewire.defaultAudioSink?.audio.muted ?? false
	property bool showDetails:	false

	property string sinkIcon:{
			if (audioSink === "Internal" || audioSink === "Computer" || audioSink === "Speaker") return "󰓃"
			if (audioSink === "Headset" || audioSink ==="Headphone") return ""
			else return audioSink
	}
	property string volumeIcon: {
		if (muted) return ""
		if (volume > 75) return ""
		if (volume > 50) return ""
		if (volume > 30) return ""
		else return ""
	}
	
	Behavior on color {ColorAnimation {duration:400}}

	Process {
		id: volumeProc
		command: ["wpctl", "get-volume", "@DEFAULT_SINK@"]
		stdout: SplitParser {
			onRead: data => {
				if (!data) return
				var match = data.match(/Volume:\s*([\d.]+)/)
				if (match) {
					root.volume = Math.round(parseFloat(match[1])*100)
				}
				root.muted = data.includes("[MUTED]")
			}
		}
		Component.onCompleted: running = true
	}

	Process {
		id: sinkProc
		command: ["pactl", "get-default-sink"]
		stdout: SplitParser {
			onRead: data => {
				if (!data) return
				var sink = data.toLowerCase()
				if (sink.includes("headphones") || sink.includes("headset")) {
					root.audioSink = "Headset"
					return
				}
				else if (sink.includes("speaker") || sink.includes("displayport") || sink.includes("hdmi")) {
					root.audioSink = "Speaker"
					return
				}
				else if (sink.includes("bluez") || sink.includes("bluetooth")) {
					root.audioSink = "Bluetooth"
					return
				}
				else root.audioSink = "Other"
			}
		}
		Component.onCompleted: running = true
	}
	Timer {
		id: audioTimer
		interval:	500
		running:	true
		repeat:		true
		onTriggered: {
			sinkProc.running = 	true
			volumeProc.running =	true
		}
	}

	Row {
		id: pillDisplay

		anchors.centerIn:	parent
		spacing:		2
		width:			icon.width + details.width

		Text {
			id: icon
			color: {
				if (muted) return Gruvbox.accentRed
				else return Gruvbox.textPrimary
			}
			font.family:		Gruvbox.fontFamily
			font.pointSize:		Gruvbox.fontSizePrimary

			text:			(root.sinkIcon + " | " + root.volumeIcon)
		}
		Text {
			id: details
			color:			Gruvbox.textSecondary
			font.family:		Gruvbox.fontFamily
			font.pointSize:		Gruvbox.fontSizePrimary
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
			if (containsMouse) root.showDetails = true
			else root.showDetails = false
		}
		onClicked: {
			Quickshell.execDetached("pavucontrol")
		}
	}
}
