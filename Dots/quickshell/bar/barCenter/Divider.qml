import QtQuick
import Quickshell
import "../../theme/"

Text {
	id: root
	color:		Theme.textPrimary
	font.bold:	true
	font.family:	Theme.fontFamily
	font.pointSize:	Theme.fontSizePrimary
	topPadding:	Theme.barPadding

	text:		"|"
}
