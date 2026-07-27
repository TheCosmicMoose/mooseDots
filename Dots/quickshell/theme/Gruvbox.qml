pragma Singleton
import QtQuick

QtObject {
	id: themeManager

	property string curTheme: "gruvbox-dark"

	// ==========================
	// ------ Gruvbox Theme -----
	// ==========================
	property color bgPrimary: 	"#1d2021"
	property color bgSecondary: 	"#282828"
	property color bgModule: 	"#3c3836"

	// -- Accent Colors --
	property color accentRed: 	"#cc241d"
	property color accentGreen: 	"#98971a"
	property color accentYellow: 	"#d79921"
	property color accentBlue: 	"#458588"
	property color accentPurple: 	"#b16286"
	property color accentAqua: 	"#689d6a"
	property color accentGray: 	"#a89984"
	property color accentOrange:	"#d65d0e"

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
}
