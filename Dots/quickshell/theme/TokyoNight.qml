pragma Singleton
import QtQuick

QtObject {
	id: theme

	property string themeName: "tokyo-night"

	// ==============================
	// ------ Tokyo Night Theme -----
	// ==============================
	property color bgPrimary: 	"#9aa5ce"
	property color bgSecondary: 	"#414868"
	property color bgModule: 	"#565f89"

	// -- Accent Colors --
	property color accentRed: 	"#f7768e"	
	property color accentRedA: 	"#33f7768e"	
	property color highlightRed:	"#8c4351"
	property color highlightRedA:	"#698c4351"
	property color accentGreen: 	"#385f0d"
	property color accentGreenA: 	"#33385f0d"
	property color highlightGreen:	"#9ece6a"
	property color highlightGreenA:	"#699ece6a"
	property color accentYellow: 	"#e0af68"
	property color accentYellowA: 	"#33e0af68"
	property color highlightYellow:	"#8f5e15"
	property color highlightYellowA:"#698f5e15"
	property color accentBlue: 	"#7aa2f7"
	property color accentBlueA: 	"#337aa2f7"
	property color highlightBlue:	"#bb9af7"
	property color highlightBlueA:	"#69bb9af7"
	property color accentPurple: 	"#5a3e8e"
	property color accentPurpleA: 	"#335a3e8e"
	property color highlightPurple:	"#d3869b"
	property color highlightPurpleA:"#69d3869b"
	property color accentAqua: 	"#73dacb"
	property color accentAquaA: 	"#3373dacb"
	property color highlightAqua:	"#b4f9f8"
	property color highlightAquaA:	"#69b4f9f8"
	property color accentGray: 	"#cfc9c2"
	property color accentGrayA: 	"#33cfc9c2"
	property color highlightGray:	"#6c6e75"
	property color highlightGrayA:	"#696c6e75"
	property color accentOrange:	"#ff9e64"
	property color accentOrangeA:	"#33ff9e64"
	property color highlightOrange:	"#965027"
	property color highlightOrangeA:"#69965027"

	// -- Text Colors --
	property color textPrimary:	"#ffffff"
	property color textSecondary:	"#ddddff"
	property color textContrast:	"#202020"
	property color textContrastAlt:	"#323232"

	// -- Font --
	property int fontSizePrimary:	12
	property int fontSizeLarge:	14
	property int fontSizeHuge:	16
	property int fontSizeSmall:	10
	property string fontFamily:	"iMWritingDuo Nerd Font Propo"
	property bool fontBold:		true

	// ------- METRICS --------
	// -- Bar Size --
	property int cornerRadius:	20
	property int barHeight:		48
	property int spacing:		8
	// -- Module Padding --
	property int barPadding:	2
	property int horizontalPadding:	10
	property int verticalPadding:	16
	property int sideMargin:	16
	// -- Bar Item Heights
	property int modContainerHeight:40
	property int modPadding:	12
	property int modDotSize:	32
	property int dotRadius:		16
	property int dotRadiusAlt:	8
	property int modSpacing:	4
	property int wsActiveWidth:	42
}
