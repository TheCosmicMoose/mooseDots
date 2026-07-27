import QtQuick
import Quickshell
import Quickshell.Services.UPower
import Quickshell.Io
import "../../theme/"

Rectangle {
	id: root

	height:		Metrics.wsDotSize
	radius:		height/2
	width:		batteryDisplay.width + height
	
	color: {
		if (batteryPercent == 100)	{ return Gruvbox.accentGray}
		if (batteryPercent >  50)	{ return Gruvbox.accentGreen}
		if (batteryPercent >  25)	{ return Gruvbox.accentYellow}
		if (batteryPercent >  5)	{ return Gruvbox.accentOrange}
		if (batteryPercent <= 5)	{ return Gruvbox.bgPrimary}
	}

	property bool hasBattery:	false
	property real batteryPercent:	100
	property bool showPercentage:	false

	function checkBattery() {
		if (UPower.displayDevice.isPresent) {
			hasBattery = UPower.displayDevice.isPresent
		}
	}

	Component.onCompleted: checkBattery()
	
	visible:	hasBattery

	Behavior on width { NumberAnimation {duration: 100;} }
	Behavior on color { ColorAnimation {duration: 400;} }
	
	Row {
		id:			batteryDisplay
		anchors.centerIn:	parent	
		spacing:		2
		width:			iconDisplay.implicitWidth + percentDisplay.implicitWidth

		Text {
			id: iconDisplay
		
		//text:			(root.batteryPercent + "%")
			font.family:			Gruvbox.fontFamily
			font.pointSize:			Gruvbox.fontSizePrimary
			font.bold:			true


			color: {
				if (root.batteryPercent == 100) {return "#b8bb26"}
				if (root.batteryPercent >   50)	{return Gruvbox.textPrimary}
				if (root.batteryPercent <=   5) {return "#fb4934"}
				else {return Gruvbox.textPrimary}
			}

			property string batIcon: {
				if (root.batteryPercent == 100) {return "󰁹"}
				if (root.batteryPercent > 90)	{return "󰂂"}
				if (root.batteryPercent > 80)	{return "󰂁"}
				if (root.batteryPercent > 70)	{return "󰂀"}
				if (root.batteryPercent > 60)	{return "󰁿"}
				if (root.batteryPercent > 50)	{return "󰁾"}
				if (root.batteryPercent > 40)	{return "󰁽"}
				if (root.batteryPercent > 30)	{return "󰁼"}
				if (root.batteryPercent > 20)	{return "󰁻"}
				if (root.batteryPercent > 5)	{return "󰁺"}
				if (root.batteryPercent <=5)	{return "󰂃"}
				else {return "󰁹"}
			}
			text:	iconDisplay.batIcon
		
			Timer {
				interval:	1000
				running:	true
				repeat:		true
				onTriggered: {
					root.batteryPercent = Math.round(UPower.displayDevice.percentage*100)
				}
			}
		Text {
			id:		percentDisplay

			visible:	root.showPercentage
			text:{
				if (root.showPercentage == false) {return ""}
				else {return " " + root.batteryPercent + "%"}
			}	

			font.family:		Gruvbox.fontFamily
			font.bold:		true
			font.pointSize:		Gruvbox.fontSizePrimary
			color:			Gruvbox.textPrimary
			anchors.left:		iconDisplay.right
		}	
	}
	}
	MouseArea {
		anchors.fill: 	parent
		cursorShape:	Qt.PointingHandCursor
		hoverEnabled:	true

		onContainsMouseChanged: {
			if (containsMouse) {root.showPercentage = true}
			else {root.showPercentage = false}
		}
	}
}
