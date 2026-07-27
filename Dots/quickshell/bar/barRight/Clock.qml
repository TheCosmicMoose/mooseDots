import QtQuick
import Quickshell
import Quickshell.Io
import "../../theme/"

Rectangle {
	id: 		root

	property int currentHour: 0;

	color: {
			if (currentHour >= 21 || currentHour<= 5) {return Gruvbox.bgSecondary}
			if (currentHour > 5 && currentHour<7) {return Gruvbox.accentOrange}
			if (currentHour >=7 && currentHour<8) {return Gruvbox.accentYellow}
			if (currentHour >=8 && currentHour<11) {return Gruvbox.accentAqua}
			if (currentHour >=11 && currentHour<18) {return Gruvbox.accentBlue}
			if (currentHour >=18 && currentHour<20) {return Gruvbox.accentOrange}
			if (currentHour >=20 && currentHour<21) {return Gruvbox.accentPurple}
			else return Gruvbox.bgSecondary;
			}

	Behavior on color { ColorAnimation { duration: 400; } }

	height:		Metrics.wsDotSize
	radius:		height/2
	width:		(clock.width + height)
	
	
	Text {
		id:clock
		color:			Gruvbox.textPrimary
		font.family:		Gruvbox.fontFamily
		font.pointSize:		Gruvbox.fontSizePrimary
		font.bold:		true
		anchors.centerIn:	parent
		topPadding:			4
	
		text: Qt.formatDateTime(new Date(), "HH:mm")

		Timer {
			interval: 	1000
			running: 	true
			repeat: 	true
			onTriggered: {
				clock.text = Qt.formatDateTime(new Date(), "HH:mm")
				var date = new Date();
				root.currentHour = date.getHours();
			}
		}
	}
}

