import Quickshell
import QtQuick
import "../"
import "../../theme/"

Rectangle {
	id: root

	height:		Metrics.wsDotSize
	width:		contentRow.width + height
	radius:		height/2

	color:		"#aa282828"
	
	Row {
		id:		contentRow
		anchors.centerIn:	parent
		spacing:		6

		Title {}
		Divider {}
		Clock {}
	}
}
