import Quickshell
import QtQuick
import "../../theme"

Rectangle {
	id:	root

	height:		Theme.modContainerHeight
	width:		contentRow.width+4
	radius:		height/2

	color:		Theme.bgSecondaryA
	
	Row {
		id: 				contentRow
		anchors.left:			parent.left
		anchors.verticalCenter:		parent.verticalCenter
		spacing:			6
		leftPadding:			4
		
		AppLauncher {}
		Workspaces {}
	}
}
