import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import QtQuick
import "./barLeft"
import "./barCenter"
import "./barRight"
import "../theme"
import "../widgets"

PanelWindow {
	id: 			root
	color: 			"transparent"
	implicitHeight:		40
	anchors {
		top: 		true
		left: 		true
		right:		true
	}

	Item {
		id:			leftBar
		height:			Metrics.barHeight
		anchors.left:		parent.left
		anchors.leftMargin: 	12

		LeftModule {
			id: 			leftModule
			anchors.verticalCenter:	parent.verticalCenter
			anchors.verticalCenterOffset:	-4
			anchors.left:		parent.left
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
			anchors.right:		parent.right
			anchors.verticalCenter:	parent.verticalCenter
			anchors.verticalCenterOffset:	-4
		}
	}
}
