import Quickshell
import Quickshell.Io
import QtQuick

Item {
	id: root

	property int timeHour:		clock.hours
	property string timeOfDay: {
		if(timeHour >= 21 || timeHour < 7) return "night"
		if(timeHour > 7 && timeHour <= 10) return "morning"
		if(timeHour > 10 && timeHour <= 17) return "day"
		if(timeHour > 17 && timeHour < 21) return "evening"
	}

	Process {
		id: wallProc
		running: true
		command: {
			if(timeOfDay === "night") return ["hyprctl", "hyprpaper", "wallpaper", "' ,~/Pictures/Wallpapers/Night/, '"]
			if(timeOfDay === "morning" || timeOfDay === "evening") return ["hyprctl", "hyprpaper", "wallpaper", "' ,~/Pictures/Wallpapers/Morning/, '"]
			if(timeOfDay === "day") return ["hyprctl", "hyprpaper", "wallpaper", "' ,~/Pictures/Wallpapers/Day/, '"]
		}
	}

	onTimeOfDayChanged: {
		wallProc.running = true
		console.log(root.timeOfDay)
	}
	
	SystemClock {
		id: clock
		precision: SystemClock.Hours
	}
}
