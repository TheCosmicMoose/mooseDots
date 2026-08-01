import QtQuick
import Quickshell
import Quickshell.Hyprland
import "../../theme"

Rectangle {
	id: root
	
	color: 			Theme.bgSecondary
	radius:			Theme.dotRadius
	width: 			workspaceRow.width
	height: 		Theme.modDotSize

	
	property string configProvider: "lua"
	property bool isSpecialToggle: false	
	// ── Workspace Dispatch Function ────────────────────────────────────
	function dispatchWorkspace(wsTarget, isSpecialToggle = false) {
        if (root.configProvider === "lua") {
            if (isSpecialToggle) {
                Hyprland.dispatch(`hl.dsp.workspace.toggle_special("${wsTarget}")`);
            } else {
                Hyprland.dispatch(`hl.dsp.focus({ workspace = "${wsTarget}" })`);
            }
    	} else {
            // Default to 'conf' (Hyprland IPC style)
            if (isSpecialToggle) {
                Hyprland.dispatch(`togglespecialworkspace ${wsTarget}`);
            } else {
                Hyprland.dispatch(`workspace ${wsTarget}`);
            }
        }
    }

	//Raw Event Handler
	
	property bool scrollBusy: false

	Timer {
		id: scrollCooldown
		interval: 400
		repeat: false
		onTriggered: root.scrollBusy = false
	}

	//Scroll Wheel Handler
	WheelHandler {
		acceptedDevices: PointerDevice.Mouse | PointerDevice.TouchPad
		onWheel: function(event) {
			if (root.scrollBusy) return;
			root.scrollBusy = true;
			scrollCooldown.restart();

			let occupied = Hyprland.workspaces.values.map(w=>w.id).sort((a, b) => a-b);
			if (occupied.length === 0) return;

			let currentID = Hyprland.focusedWorkspace?.id || occupied[0];
			let idx = occupied.indexOf(currentID)
			if (idx === -1) idx = 0;

			if (event.angleDelta.y <0) {
				idx = (idx + 1) % occupied.length;
			}
			else {
				idx = (idx - 1 + occupied.length) % occupied.length;
			}

			root.dispatchWorkspace(occupied[idx])
		}
	}
	
	// -- Hyprland Integration
	Connections {
        target: Hyprland
        
        	// Quickshell emits (name, data) for raw events
        	function onRawEvent(event) {
			//	console.log("RawEvent_name: "+ event.name)
			//	console.log("RawEvent_data: "+ event.data)
            	// 1. Handle Scratchpad Toggle
            		if (event.name === "activespecial" || event.name === "activespecialv2") {
                // Event data format: "workspaceName,monitorName"
                // Example: "special:magic,eDP-1" or ",eDP-1" (closed)
                	const wsName = event.data.split(',')[0];
                
         	// If name is not empty, scratchpad is open.
                	root.isScratchpad = (wsName !== "");
            		}
            
            	// 2. Reset when switching to a normal workspace
            		if (event.name === "destroyworkspace") {
                	root.isScratchpad = false;
            		}
        	}
    	}

	// Workspace Row and Dots Setup
	Row {
		id: 			workspaceRow
		anchors.centerIn: 	parent
		spacing: 		Theme.modSpacing
		visible:		opacity > 0


		Repeater {
			model: 5
			delegate: Rectangle {
				id: dot

				property var ws: Hyprland.workspaces.values.find(w => w.id === index +1)
				property bool isActive: Hyprland.focusedWorkspace?.id === (index + 1)
				property bool isOccupied: ws !== undefined
				property bool isUrgent: ws !== undefined && ws.urgent
				property bool hovered:	false

				height: Theme.modDotSize
				radius: Theme.dotRadius
				width: isActive ? Theme.wsActiveWidth : Theme.modDotSize

				color: {
					if (hovered && isActive) return Theme.highlightRed
					if (!hovered && isActive)	return Theme.accentRed
					if (hovered && isUrgent) return Theme.highlightYellow
					if (!hovered && isUrgent)	return Theme.accentYellow
					if (hovered && isOccupied) return Theme.accentGray
					if (!hovered && isOccupied) return Theme.bgModule
					else if (hovered) return Theme.bgModule
					else return Theme.bgSecondary
				}

				Behavior on width { NumberAnimation { duration: 200; } }
				Behavior on color { ColorAnimation { duration: 200; } }
				
				// -- Urgent Pulse -- 
				SequentialAnimation {
					running: dot.isUrgent && dot.isActive
					loops: Animation.Infinite

					NumberAnimation {
						target:		dot
						property:	"scale"
						to:		1.3
						duration:	400
						easing.type:	Easing.InOutSine
					}
					NumberAnimation {
						target:		dot
						property:	"scale"
						to:		1.0
						duration:	400
						easing.type:	Easing.InOutSine
					}
				}
				onIsUrgentChanged: {
					if (!isUrgent) scale = 1.0
				}

				// -- Add Text Label to Dots --
				Text {
					anchors.centerIn: parent
					text: {
						if (index + 1 == 1) return "󰖟"
						if (index + 1 == 2) return ""
						if (index + 1 == 3) return ""
						if (index + 1 == 4) return ""
						if (index + 1 == 5) return "󰟃"
					}	
					color: {
						if (isActive) return Theme.textPrimary
						if (isUrgent) return Theme.textSecondary
						return Theme.textSecondary
					}
					font {
						family:		Theme.fontFamily
						pointSize:	Theme.fontSizePrimary
					}
					topPadding: 4
				}
					
				// -- Make dots clickable to change workspace --
				MouseArea {
					anchors.fill:parent
					cursorShape: Qt.PointingHandCursor
					hoverEnabled:	true

					onContainsMouseChanged: {
						if(containsMouse) dot.hovered = true
						else dot.hovered = false
					}
					onClicked: root.dispatchWorkspace(index + 1)
				}
			}
		}
	}
}








