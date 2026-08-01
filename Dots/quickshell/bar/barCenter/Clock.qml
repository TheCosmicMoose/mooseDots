import QtQuick
import Quickshell
import Quickshell.Io
import "../../theme/"

Text {
	id: clock
	color: 		Theme.textSecondary
	font.family:	Theme.fontFamily
	font.pointSize:	Theme.fontSizePrimary
	font.bold:	true
	topPadding:	Theme.barPadding

	text: Qt.formatDateTime(new Date(), "HH:mm")

	Timer {
		interval: 	1000
		running: 	true
		repeat: 	true
		onTriggered: {
			clock.text = Qt.formatDateTime(new Date(), "HH:mm")
			var date = new Date();
		}
	}
}
