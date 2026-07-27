import QtQuick
import Quickshell
import Quickshell.Io
import "../../theme/"

Text {
	id: clock
	color: 		Gruvbox.textSecondary
	font.family:	Gruvbox.fontFamily
	font.pointSize:	Gruvbox.fontSizePrimary
	font.bold:	true
	topPadding:	Metrics.barPadding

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
