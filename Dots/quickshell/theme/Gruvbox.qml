pragma Singleton
import QtQuick

QtObject {
	id: theme

	property string themeName: "gruvbox-dark"

	// ==========================
	// ------ Gruvbox Theme -----
	// ==========================
	property color bgPrimary: 	"#1d2021"
	property color bgPrimaryA:	"#aa1d2021"
	property color bgSecondary: 	"#282828"
	property color bgSecondaryA:	"#aa282828"
	property color bgModule: 	"#3c3836"
	property color bgModuleA:	"#aa3c3836"

	// -- Accent Colors --
	property color accentRed: 	"#cc241d"
	property color accentRedA:	"#33cc241d"
	property color highlightRed:	"#fb4934"
	property color highlightRedA:	"#69fb4934"
	property color accentGreen: 	"#98971a"
	property color accentGreenA:	"#3398971a"
	property color highlightGreen:	"#b8bb26"
	property color highlightGreenA:	"#69b8bb26"
	property color accentYellow: 	"#d79921"
	property color accentYellowA: 	"#33d79921"
	property color highlightYellow:	"#fabd2f"
	property color highlightYellowA:"#69fabd2f"
	property color accentBlue: 	"#458588"
	property color accentBlueA: 	"#33458588"
	property color highlightBlue:	"#83a598"
	property color highlightBlueA:	"#6983a598"
	property color accentPurple: 	"#b16286"
	property color accentPurpleA: 	"#33b16286"
	property color highlightPurple:	"#d3869b"
	property color highlightPurpleA:"#69d3869b"
	property color accentAqua: 	"#689d6a"
	property color accentAquaA: 	"#33689d6a"
	property color highlightAqua:	"#8ec07c"
	property color highlightAquaA:	"#698ec07c"
	property color accentGray: 	"#928374"
	property color accentGrayA: 	"#33928374"
	property color highlightGray:	"#a89984"
	property color highlightGrayA:	"#69a89984"
	property color accentOrange:	"#d65d0e"
	property color accentOrangeA:	"#33d65d0e"
	property color highlightOrange:	"#fe8019"
	property color highlightOrangeA:"#69fe8019"

	// -- Text Colors --
	property color textPrimary:	"#fbf1c7"
	property color textSecondary:	"#ebdbb2"
	property color textContrast:	"#1d2021"
	property color textContrastAlt:	"#282828"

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
