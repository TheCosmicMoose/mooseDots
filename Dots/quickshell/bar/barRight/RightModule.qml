import QtQuick
import Quickshell
import "../"

Item {
	id:root

	Row {
		id:			contentRow
		anchors.right:	 	parent.right
		anchors.verticalCenter: parent.verticalCenter
		spacing: 		6
		
		
		Volume		{}
		Network		{}
		PerfMeters	{}
		//Clock 		{}
		Battery		{}
		PowerButton 	{}
	}	
}
