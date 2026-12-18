import QtQuick
import QtQuick.Shapes
import qs.util

Item {
    transform: [ Scale { xScale: width / 24; yScale: height / 24 } ]

    required property real capacity
    required property bool charging

    Shape {
        preferredRendererType: Shape.CurveRenderer
        ConfiguredShapePath { svgPath: "M23,13 L23,11" }
        ConfiguredShapePath { svgPath: "M1,6 H19 V18 H1 V6" }
        ConfiguredShapePath {
            strokeColor: {
                if (capacity <= 10) return Theme.red
                if (capacity <= 30) return Theme.yellow
                return Theme.text
            }
            fillColor: strokeColor
            svgPath: `M4,9 H${12 * capacity/100 + 4} V15 H4 V9`
        }
    }
    Shape {
        visible: charging
        preferredRendererType: Shape.CurveRenderer
        ConfiguredShapePath {
            svgPath: "M11,6 L7,12 13,12 9,18"
            strokeWidth: 6
            strokeColor: Theme.crust
        }
        ConfiguredShapePath { svgPath: "M11,6 L7,12 13,12 9,18" }
    }
}
