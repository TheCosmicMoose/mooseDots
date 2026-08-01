import QtQuick
import Quickshell
import Quickshell.Io
import "../../theme/"

Rectangle {
	id: 		root

	property int currentHour: 0;

	color: {
			if (currentHour >= 21 || currentHour<= 5) {return Theme.bgSecondary}
			if (currentHour > 5 && currentHour<7) {return Theme.accentOrange}
			if (currentHour >=7 && currentHour<8) {return Theme.accentYellow}
			if (currentHour >=8 && currentHour<11) {return Theme.accentAqua}
			if (currentHour >=11 && currentHour<18) {return Theme.accentBlue}
			if (currentHour >=18 && currentHour<20) {return Theme.accentOrange}
			if (currentHour >=20 && currentHour<21) {return Theme.accentPurple}
			else return Theme.bgSecondary;
			}

	Behavior on color { ColorAnimation { duration: 400; } }

	height:		Theme.modDotSize
	radius:		Theme.dotRadius
	width:		(clock.width + height)
	
	
	Text {
		id:clock
		color:			Theme.textPrimary
		font.family:		Theme.fontFamily
		font.pointSize:		Theme.fontSizePrimary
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

