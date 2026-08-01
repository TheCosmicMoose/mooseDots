import Quickshell
import QtQuick
import "../../theme/"

Rectangle {
	id: root

	height:		Theme.modDotSize+2
	width:		68
	radius:		Theme.dotRadius
	color:		Theme.bgModule
		
	Row {
		id: gauges

		anchors.centerIn:	parent
		spacing:		6

		CpuMeter {}
		MemMeter {}
	}
}

