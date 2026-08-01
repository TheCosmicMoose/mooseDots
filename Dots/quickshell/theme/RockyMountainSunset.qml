pragma Singleton
import QtQuick

QtObject {
	id: theme

	property string themeName: "rocky-mountain-sunset"

	// ==========================
	// -------- RMS Theme -------
	// ==========================
	property color bgPrimary: 	"#322828"
	property color bgPrimaryA:	"#aa322828"
	property color bgSecondary: 	"#383228"
	property color bgSecondaryA:	"#aa383228"
	property color bgModule: 	"#484236"
	property color bgModuleA:	"#aa484236"

	// -- Accent Colors --
	property color accentRed: 	"#cc241d"
	property color accentRedA:	"#33cc241d"
	property color highlightRed:	"#fb4934"
	property color highlightRedA:	"#69fb4934"
	property color accentGreen: 	"#88981a"
	property color accentGreenA:	"#3388981a"
	property color highlightGreen:	"#aeba30"
	property color highlightGreenA:	"#69aeba30"
	property color accentYellow: 	"#ffd30d"
	property color accentYellowA: 	"#33ffd30d"
	property color highlightYellow:	"#ffdf4f"
	property color highlightYellowA:"#69ffdf4f"
	property color accentBlue: 	"#40968e"
	property color accentBlueA: 	"#3340968e"
	property color highlightBlue:	"#4cb0a2"
	property color highlightBlueA:	"#694cb0a2"
	property color accentPurple: 	"#b16286"
	property color accentPurpleA: 	"#33b16286"
	property color highlightPurple:	"#d3869b"
	property color highlightPurpleA:"#69d3869b"
	property color accentAqua: 	"#4f9d5c"
	property color accentAquaA: 	"#334f9d5c"
	property color highlightAqua:	"#5fba64"
	property color highlightAquaA:	"#695fba64"
	property color accentGray: 	"#868288"
	property color accentGrayA: 	"#33868288"
	property color highlightGray:	"#a29692"
	property color highlightGrayA:	"#69a29692"
	property color accentOrange:	"#fe6e19"
	property color accentOrangeA:	"#33fe6e19"
	property color highlightOrange:	"#fa8846"
	property color highlightOrangeA:"#69fa8846"

	// -- Text Colors --
	property color textPrimary:	"#fbf1d0"
	property color textSecondary:	"#ede4c5"
	property color textContrast:	"#59564a"
	property color textContrastAlt:	"#3b3b33"

	// -- Font --
	property int fontSizePrimary:	12
	property int fontSizeLarge:	14
	property int fontSizeHuge:	16
	property int fontSizeSmall:	10
	property string fontFamily:	"DepartureMono Nerd Font Propo"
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
