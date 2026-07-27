pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io
import "../../theme/"
import "../../services/"

Rectangle {
	id: root

	height:		Metrics.wsDotSize
	width:		Metrics.wsDotSize
	radius:		height/2
	color:		Gruvbox.accentRed

	property string icon:		""
	property real memUsage:		Math.floor(parseFloat(SystemInfo.memoryUsage))/100
	property int memPercent:	parseInt(SystemInfo.memoryUsage)
	property bool showDetails:	false

	Item {
		id: progressMeter
		anchors.centerIn:	parent
		width:			28
		height:			28

		property real angle:		root.memUsage * (360 - 2 * gapAngle)
		property real meterRadius:	12
		property real lineWidth:	3
		property real gapAngle:		45

		Canvas {
			id: canvas

			anchors.fill:		parent
			antialiasing:		true

			onPaint: {
				const ctx = getContext("2d");
				ctx.reset
				const centerX = width/2;
				const centerY = height/2;
				const start = Math.PI / 2 + progressMeter.gapAngle * Math.PI / 180;
				const total = (360 - 2 * progressMeter.gapAngle) * Math.PI / 180;
				const progress = progressMeter.angle * Math.PI / 180;

				ctx.lineCap =		"round";
				ctx.lineWidth =		progressMeter.lineWidth;
				ctx.strokeStyle = 	"#fb4934";
				ctx.beginPath();
				ctx.arc(centerX, centerY, progressMeter.meterRadius, start, start + total, false);
				ctx.stroke();

				if (progressMeter.angle > 0) {
					ctx.strokeStyle =	Gruvbox.textSecondary;
					ctx.beginPath();
					ctx.arc(centerX, centerY, progressMeter.meterRadius, start, start + progress, false);
					ctx.stroke();
				}
			}
			Connections {
				target: progressMeter
				function onAngleChanged() {canvas.requestPaint();}
			}
		}
	}

	Text {
		id: icon

		anchors.centerIn:	parent
		font.family:		Gruvbox.fontFamily
		color:			Gruvbox.textPrimary
		font.pixelSize:		12
		font.bold:		root.showDetails
		text: {
			if (root.showDetails) {
				return root.memPercent
			}
			else {return root.icon}
		}
	}

	MouseArea {
		anchors.fill:		parent
		cursorShape:		Qt.PointingHandCursor
		hoverEnabled:		true

		onContainsMouseChanged: {
			if (containsMouse) {root.showDetails = true}
			else {root.showDetails = false}
		}
		onClicked: {
			Quickshell.execDetached("gnome-system-monitor")
		}
	}
}
