import QtQuick
import QtQuick.Shapes
import qs

Item {
    transform: [ Scale { xScale: width / 24; yScale: height / 24 } ]

    required property real capacity
    required property bool charging

    component ConfiguredShapePath: ShapePath {
        strokeColor: Theme.text
        fillColor: "transparent"
        strokeWidth: 2
        capStyle: ShapePath.RoundCap
        joinStyle: ShapePath.RoundJoin
        property string svgPath: ""
        PathSvg { path: svgPath }
    }
    Shape {
        preferredRendererType: Shape.CurveRenderer
        ConfiguredShapePath { svgPath: "M23,13 L23,11" }
    }
    Shape {
        preferredRendererType: Shape.CurveRenderer
        ConfiguredShapePath { svgPath: `M1,6 ${charging?'H5 M15,6':''} H19 V18 ${charging?'H15 M5,18':''} H1 V6` }
    }
    Shape {
        visible: charging
        preferredRendererType: Shape.CurveRenderer
        ConfiguredShapePath { svgPath: "M11,6 L7,12 13,12 9,18" }
    }
    Shape {
        visible: !charging
        preferredRendererType: Shape.CurveRenderer
        ConfiguredShapePath {
            fillColor: Theme.text
            svgPath: `M4,9 H${12 * capacity/100 + 4} V15 H4 V9`
        }
    }
}
