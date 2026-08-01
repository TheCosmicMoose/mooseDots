pragma Singleton
import QtQuick

QtObject {

	// -- Bar Size --
	property int cornerRadius: 	20
	property int barHeight:		48
	property int spacing:		10

	// -- Module Padding --
	property int barPadding:	2
	property int horizontalPadding:	10
	property int verticalPadding:	16
	property int sideMargin:	16

	// -- Segment Width Constraints --
	property int lBarMinWidth:	180
	property int lBarMaxWidth:	500

	property int cBarMinWidth:	300
	property int cBarMaxWidth:	360

	property int rBarMinWidth:	180
	property int rBarMaxWidth:	360
	
	property int wsContainerHeight:	40
	property int wsPadding:		12
	property int wsDotSize:		32
	property int wsSpacing:		4
	property int wsActiveWidth:	42

}

