import QtQuick
import Quickshell
import "../"
import "../../theme/"

Rectangle {
	id:root


	height:		Theme.modContainerHeight
	width:		contentRow.width+4
	radius:		height/2

	color:		"#69282828"

	Row {
		id:			contentRow
		anchors.centerIn:	parent
		topPadding:		5
		leftPadding:		2

		//anchors.verticalCenter: parent.verticalCenter
		spacing: 		6
		
		
		Volume		{}
		Network		{}
		PerfMeters	{}
		//Clock 		{}
		Battery		{}
		PowerButton 	{}
	}	
}
