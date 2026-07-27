import QtQuick
import Quickshell
import "../../theme/"

Text {
	id: root
	color:		Gruvbox.textPrimary
	font.bold:	true
	font.family:	Gruvbox.fontFamily
	font.pointSize:	Gruvbox.fontSizePrimary
	topPadding:	Metrics.barPadding

	text:		"|"
}
