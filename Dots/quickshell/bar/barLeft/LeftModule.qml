import Quickshell
import QtQuick
import "../../theme"

Item {
	id:	root
	
	Row {
		id: 				contentRow
		anchors.left:			parent.left
		anchors.verticalCenter:		parent.verticalCenter
		spacing:			6
		
		AppLauncher {}
		Workspaces {}
	}
}
