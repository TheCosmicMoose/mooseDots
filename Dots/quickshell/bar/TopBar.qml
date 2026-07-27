import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import QtQuick
import "./barLeft"
import "./barCenter"
import "./barRight"
import "../theme"

PanelWindow {
	id: 			root
	color: 			"transparent"
	implicitHeight: 	40
	anchors {
		top: 		true
		left: 		true
		right:		true
	}

	Item {
		id:			leftBar
		height:			Metrics.barHeight
		anchors.left:		parent.left
		anchors.margins: 	12

		LeftModule {
			id: 			leftModule
			anchors.centerIn:	parent
		}
	}
	Item {
		id:			centerBar
		height:			Metrics.barHeight
		anchors.centerIn:	parent

		CenterModule {
			id: 			centerModule
			anchors.centerIn: 	parent
		}
	}
	Item {
		id:			rightBar
		height:			Metrics.barHeight
		anchors.right:		parent.right
		anchors.margins:	12

		RightModule {
			id:			rightModule
			anchors.centerIn:	parent
		}
	}
}
