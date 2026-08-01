import QtQuick
import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import "./bar"
import "./widgets"

ShellRoot{

	Variants {
		model:Quickshell.screens

		delegate: Component {
			Scope {
				required property var modelData

				TopBar{ 
					id: topBar;
					screen:modelData
					anchors.top: true
					anchors.left: true
					anchors.right: true
					implicitHeight: 40
				}
				//AudioOSD {}
			}
		}
	}
}

