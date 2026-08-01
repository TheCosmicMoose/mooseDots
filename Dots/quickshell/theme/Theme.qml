pragma Singleton
import QtQuick
import "./"

QtObject {
	id: themeManager

	// Installed themes go here as a reference
	property var gruvBoxTheme: 	Gruvbox
	property var tokyoNightTheme:	TokyoNight
	property var rMSTheme:		RockyMountainSunset
	// Selects your current theme
	property var curTheme: rMSTheme

	// Applies the current theme to all fields throughout the UI

	// Background Colors (A indicates that the color includes the alpha channel)
	property color bgPrimary:	curTheme.bgPrimary
	property color bgPrimaryA:	curTheme.bgPrimaryA
	property color bgSecondary:	curTheme.bgSecondary
	property color bgSecondaryA:	curTheme.bgSecondaryA
	property color bgModule:	curTheme.bgModule
	property color bgModuleA:	curTheme.bgModuleA

	// Accent Colors
	property color accentRed:	curTheme.accentRed
	property color accentRedA:	curTheme.accentRedA
	property color highlightRed:	curTheme.highlightRed
	property color highlightRedA:	curTheme.highlightRedA
	property color accentGreen:	curTheme.accentGreen
	property color accentGreenA:	curTheme.accentGreenA
	property color highlightGreen:	curTheme.highlightGreen
	property color highlightGreenA:	curTheme.highlightGreenA
	property color accentYellow:	curTheme.accentYellow
	property color accentYellowA:	curTheme.accentYellowA
	property color highlightYellow:	curTheme.highlightYellow
	property color highlightYellowA:curTheme.highlightYellowA
	property color accentBlue:	curTheme.accentBlue
	property color accentBlueA:	curTheme.accentBlueA
	property color highlightBlue:	curTheme.highlightBlue
	property color highlightBlueA:	curTheme.highlightBlueA
	property color accentPurple:	curTheme.accentPurple
	property color accentPurpleA:	curTheme.accentPurpleA
	property color highlightPurple:	curTheme.highlightPurple
	property color highlightPurpleA:curTheme.highlightPurpleA
	property color accentAqua:	curTheme.accentAqua
	property color accentAquaA:	curTheme.accentAquaA
	property color highlightAqua:	curTheme.highlightAqua
	property color highlightAquaA:	curTheme.highlightAquaA
	property color accentGray:	curTheme.accentGray
	property color accentGrayA:	curTheme.accentGrayA
	property color highlightGray:	curTheme.highlightGray
	property color highlightGrayA:	curTheme.highlightGrayA
	property color accentOrange:	curTheme.accentOrange
	property color accentOrangeA:	curTheme.accentOrangeA
	property color highlightOrange:	curTheme.highlightOrange
	property color highlightOrangeA:curTheme.highlightOrangeA

	// Text Colors
	property color textPrimary:	curTheme.textPrimary
	property color textSecondary:	curTheme.textSecondary
	property color textContrast:	curTheme.textContrast
	property color textContrastAlt:	curTheme.textContrastAlt

	// Font
	property int fontSizePrimary:	curTheme.fontSizePrimary
	property int fontSizeLarge:	curTheme.fontSizeLarge
	property int fontSizeHuge:	curTheme.fontSizeHuge
	property int fontSizeSmall:	curTheme.fontSizeSmall
	property string fontFamily:	curTheme.fontFamily

	// METRICS ------------
	// Bar Size
	property int cornerRadius:	curTheme.cornerRadius
	property int barHeight:		curTheme.barHeight
	property int spacing:		curTheme.spacing
	// Module Padding
	property int barPadding:	curTheme.barPadding
	property int horizontalPadding:	curTheme.horizontalPadding
	property int verticalPadding:	curTheme.verticalPadding
	property int sideMargin:	curTheme.sideMargin
	// Bar Item Heights
	property int modContainerHeight:curTheme.modContainerHeight
	property int modPadding:	curTheme.modPadding
	property int modDotSize:	curTheme.modDotSize
	property int dotRadius:		curTheme.dotRadius
	property int dotRadiusAlt:	curTheme.dotRadiusAlt
	property int modSpacing:	curTheme.modSpacing
	property int wsActiveWidth:	curTheme.wsActiveWidth

	//AnimationDuration:
	property int animDuration:	100
	property int fastAnim:		50
	property int slowAnim:		200
}
