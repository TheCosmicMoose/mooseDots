import Quickshell
import QtQuick
import "../../theme/"

Rectangle {
	id: root

	height:		Metrics.wsDotSize+2
	width:		68
	radius:		height/2
	//gradient: Gradient {
	//	orientation: Gradient.Horizontal
	//	GradientStop {position: 0.0; color: Gruvbox.accentAqua}
	//	GradientStop {position: 1.0; color: Gruvbox.accentPurple}
	//}
	color:	Gruvbox.bgModule
		
	Row {
		id: gauges

		anchors.centerIn:	parent
		spacing:		6

		CpuMeter {}
		MemMeter {}
	}
}

