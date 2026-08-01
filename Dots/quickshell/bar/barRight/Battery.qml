import QtQuick
import Quickshell
import Quickshell.Services.UPower
import Quickshell.Io
import "../../theme/"

Rectangle {
	id: root

	height:		Theme.modDotSize
	radius:		Theme.dotRadius
	width:		batteryDisplay.width + height

	color: {
		if (batteryPercent == 100)	{ return Theme.accentGray}
		if (batteryPercent >  50)	{ return Theme.accentGreen}
		if (batteryPercent >  25)	{ return Theme.accentYellow}
		if (batteryPercent >  5)	{ return Theme.accentOrange}
		if (batteryPercent <= 5)	{ return Theme.bgPrimary}
	}

	property bool hasBattery:	true
	property real batteryPercent:	Math.round(UPower.displayDevice.percentage*100)
	property bool showPercentage:	false
	property bool isCharging:	UPower.displayDevice.state === UPowerDeviceState.Charging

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
			font.family:			Theme.fontFamily
			font.pointSize:			Theme.fontSizePrimary
			font.bold:			true


			color: {
				if (root.batteryPercent == 100) {return Theme.highlightGreen}
				if (root.batteryPercent >   50)	{return Theme.textPrimary}
				if (root.batteryPercent <=   5) {return Theme.highlightRed}
				else {return Theme.textPrimary}
			}

			property string batIcon: {
				if (root.isCharging) {return "󰂄"}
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
		
		Text {
			id:		percentDisplay

			visible:	root.showPercentage
			text:{
				if (root.showPercentage == false) {return ""}
				else {return " | " + root.batteryPercent + "%"}
			}	

			font.family:		Theme.fontFamily
			font.bold:		true
			font.pointSize:		Theme.fontSizePrimary
			color:			Theme.textPrimary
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
