pragma Singleton

import Quickshell
import Quickshell.Io
import QtQuick
import Quickshell.Services.Pipewire

Singleton {
	id: root
	property string cpuUsage:	"0"
	property string memoryUsage:	"0"
	property string temperature:	"0°C"

	//Create arrays to capture the past 5 cpu and memory usage values
	property var cpuCache: [0,0,0,0,0]
	property var memCache: [0,0,0,0,0]

	//Function that shifts values to the left and sets the terminal value to the current cpu Usage
	
	function updateCpu() {
		
		let updatedCpu = cpuCache

		for (var i = 0; i < cpuCache.length-1; i++) {
			updatedCpu[i] = cpuCache[i+1]
		}
		updatedCpu[cpuCache.length-1] = parseFloat(cpuUsage)
		cpuCache = updatedCpu
	}
	function updateMem() {
		
		let updatedMem = memCache

		for (var j = 0; j < memCache.length-1; j++) {
			updatedMem[j] = memCache[j+1]
		}
		updatedMem[memCache.length-1] = parseFloat(memoryUsage)
		memCache = updatedMem
	}


	//CPU Usage Info
	Process {
		id: cpuProc
		command: ["sh", "-c", "top -bn1 | grep 'Cpu(s)' | sed 's/.*, *\\([0-9.]*\\)%* id.*/\\1/' | awk '{print 100 - $1\"\"}'"]
		running: true

		stdout:StdioCollector {
			onStreamFinished: {
				root.cpuUsage = text.trim()
			}
		}
	}

	//Memory Usage Info
	Process {
		id: memProc
    		command: ["sh", "-c", "free | grep Mem | awk '{printf \"%.1f%%\", ($3/$2) * 100.0}'"]
		running: 	true

		stdout: StdioCollector {
			onStreamFinished: {
				root.memoryUsage = text.trim()
			}
		}
	}
	

	Timer {
		interval: 	1000
		running: 	true
		repeat:		true
		onTriggered: {
			cpuProc.running = true
			memProc.running = true
			root.updateCpu()
			root.updateMem()
		}
	}
}
