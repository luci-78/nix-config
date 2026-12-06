import QtQuick
import QtQuick.Shapes
import qs.util

Item {
    required property string symbol
    required property bool noInternet

    // globe I made that I didnt use
    Shape { // slashed globe (no internet)
        visible: parent.symbol === "offline"
        preferredRendererType: Shape.CurveRenderer
        ConfiguredShapePath {
            svgPath: "M12,2 A16,15 0,0,1 12,22 A16,15 0,0,1 12,2 a10,10 0,1,1 -0.001,0 M2,12 L22,12"
            strokeColor: Theme.subtext0
        }
        ConfiguredShapePath {
            svgPath: "M2,2 L22,22"
            strokeWidth: 4
            strokeColor: Theme.crust
        }
        ConfiguredShapePath {
            svgPath: "M2,2 L22,22"
            strokeColor: Theme.red
        }
    }


    transform: [ Scale { xScale: width / 24; yScale: height / 24 } ]
    Shape {
        visible: parent.symbol === "wired"
        preferredRendererType: Shape.CurveRenderer
        ConfiguredShapePath { svgPath: "M 17 7 L 22 12 L 17 17" }
        ConfiguredShapePath { svgPath: "M 7 7 L 2 12 L 7 17" }
        ConfiguredShapePath { svgPath: "M 8 12 h 0.01 M 12 12 h 0.01 M 16 12 h 0.01" }
    }

    Shape {
        visible: parent.symbol === "wifi"
        preferredRendererType: Shape.CurveRenderer
        ConfiguredShapePath { svgPath: "M12,20 v0.001" }
        ConfiguredShapePath { svgPath: "M8.5,16 A6,6 0,0,1 15.5,16" }
        ConfiguredShapePath { svgPath: "M5,12 A11,11 0,0,1 19,12" }
        ConfiguredShapePath { svgPath: "M1.5,8 A16,16 0,0,1 22.5,8" }
    }

    Shape { // ""masked"" red !
        visible: parent.noInternet && parent.symbol !== "offline"

        preferredRendererType: Shape.CurveRenderer
        ConfiguredShapePath {
            svgPath: "M21,21 V8"
            strokeWidth: 4
            strokeColor: Theme.crust
        }
        ConfiguredShapePath {
            svgPath: "M21,21 v0.01 M21,18 V8"
            strokeColor: Theme.red
        }
    }
}
