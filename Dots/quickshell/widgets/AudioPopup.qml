import Quickshell
import QtQuick
import Quickshell.Services.Pipewire
import QtQuick.Controls
import "../theme"
import "../bar"

PopupWindow {
	id:		root

	required property var anchorItem

	color:		"transparent"
	grabFocus:	true
	anchor.item:	anchorItem
	anchor.rect.x:	anchorItem.width / 2 - width / 2
	anchor.rect.y:	anchorItem.height + 8
	visible: false
	implicitHeight:		background.implicitHeight
	implicitWidth:		background.implicitWidth

	// Audio Properties
	property var pipe:		Pipewire.defaultAudioSink
	property string sink:		pipe.name.toLowerCase()
	property string sinkType: {
		if(!sink) return "loading"
		if(sink.includes("headphone") || sink.includes("headset")) return "headphone"
		if(sink.includes("speaker") || sink.includes("displayport") || sink.includes("hdmi")) return "speaker" 
		if(sink.includes("bluez") || sink.includes("bluetooth")) return "bluetooth"
		else return "other"
	}

	PwObjectTracker {
		objects: [ Pipewire.defaultAudioSink]
	}
	Rectangle {
		id: background
		implicitWidth:		controlRow.width + 16
		implicitHeight:		Theme.modContainerHeight
		radius:			Theme.dotRadius
		border.color:		Theme.highlightPurpleA
		border.width:		2
		color:			Theme.accentPurpleA

		anchors.centerIn:	parent

		Row {
			id: controlRow
			anchors.centerIn:	parent
			spacing:		8
			leftPadding:		0
	
			Rectangle {
				id: sourceButton
				property bool hovered
				height:		Theme.modDotSize
				width:		Theme.modDotSize
				radius:		Theme.dotRadius

				color: {
					if(root.sinkType === "bluetooth") {
						if(hovered) return Theme.highlightBlue
						else return Theme.accentBlue
					}
					if(root.sinkType === "headphone") {
						if(hovered) return Theme.highlightAqua
						else return Theme.accentAqua
					}
					if(root.sinkType === "speaker") {
						if(hovered) return Theme.highlightPurple
						else return Theme.accentPurple
					}
					else return Theme.bgModule
				}
				Text {
					anchors.centerIn:		parent
					font.family:			Theme.fontFamily
					font.pointSize:			Theme.fontSizePrimary
					color:				Theme.textPrimary
					text: {
						if(root.sinkType === "bluetooth") return "󰂰"
						if(root.sinkType === "speaker") return "󰓃"
						if(root.sinkType === "headphone") return ""
						else return ""
					}
				}
				MouseArea {
					anchors.fill:		parent
					hoverEnabled:		true

					onContainsMouseChanged: {
						if(containsMouse) sourceButton.hovered = true
						else sourceButton.hovered = false
					}
				}
			}
			Rectangle {
				id: muteButton
				
				property bool hovered:	false

				height:		Theme.modDotSize
				width:		Theme.modDotSize
				radius:		Theme.dotRadiusAlt
	
				color: {
					if(root.pipe.audio.muted) {
						if(hovered) return Theme.hightlightRed
						else return Theme.accentRed
					}
					else {
						if(hovered) return 
						else return Theme.accentPurple
					}
				}
				Text {
					anchors.centerIn:	parent
					font.family:		Theme.fontFamily
					font.pointSize:		Theme.fontSizePrimary
					color: 			Theme.textPrimary
	
					text:			""
				}
				MouseArea {
					anchors.fill:	parent
					hoverEnabled:	true

					onContainsMouseChanged: {
						if (containsMouse) muteButton.hovered = true;
						else muteButton.hovered = false;
					}
					onClicked: {
						if(root.pipe.audio.muted) root.pipe.audio.muted = false
						else root.pipe.audio.muted = true
					}
				}
			}
			Slider {
				id: volumeSlider
	
				value:		root.pipe.audio.volume
				onValueChanged:	root.pipe.audio.volume = value
				width:		150
				topPadding:	16
	
				background: Rectangle {
					x:		volumeSlider.leftPadding
					y:		volumeSlider.topPadding + volumeSlider.availableHeight / 2 - height / 2
					implicitWidth:	300
					implicitHeight:	4
					width:		volumeSlider.availableWidth
					height:		implicitHeight
					radius:		height/2
					color:		Theme.accentPurple
	
					Rectangle {
						width: 		volumeSlider.visualPosition * parent.width
						height:		parent.height
						color:		Theme.textPrimary
						radius:		parent.radius
					}
				}
				handle:	Rectangle {
					x:		volumeSlider.leftPadding + volumeSlider.visualPosition * (volumeSlider.availableWidth - width)
					y:		volumeSlider.topPadding + volumeSlider.availableHeight / 2 - height / 2
					width:		Theme.modDotSize/2
					height:		Theme.modDotSize*0.75
					radius:		width/2
					color:		volumeSlider.pressed ? Theme.highlightPurple : Theme.textPrimary
	
					Text {
						color:			Theme.accentPurple
						anchors.centerIn:	parent
						font.family:		Theme.fontFamily
						font.pointSize:		Theme.fontSizePrimary
						text:			"|"
					}
				}
			}
		}
	}

}

