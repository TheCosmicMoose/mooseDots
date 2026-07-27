import Quickshell
import QtQuick
import "../"

Item {
	id: root

	Row {
		id:		contentRow
		anchors.centerIn:	parent
		spacing:		6

		Title {}
		Divider {}
		Clock {}
	}
}
