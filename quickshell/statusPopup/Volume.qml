import QtQuick
import QtQuick.Shapes
import qs

Item {
    transform: [ Scale { xScale: width / 24; yScale: height / 24 } ]

    required property real volume
    required property bool muted
    readonly property real innerTrim: Math.max(0.5, Math.min(1, volume + 0.5))
    readonly property real outerTrim: Math.max(0.5, Math.min(1, volume))

    component ConfiguredShapePath: ShapePath {
        strokeColor: Theme.text
        fillColor: "transparent"
        strokeWidth: 1.5
        capStyle: ShapePath.RoundCap
        joinStyle: ShapePath.RoundJoin
        property string svgPath: ""
        PathSvg { path: svgPath }
    }
    Shape {
        preferredRendererType: Shape.CurveRenderer
        ConfiguredShapePath { svgPath: "M11,5 6,9 2,9 2,15 6,15 11,19 11,5" }
    }
    Shape {
        preferredRendererType: Shape.CurveRenderer
        visible: !muted
        ConfiguredShapePath {
            svgPath: "M16,8.5 A5,5 0,01 16,15.5"
            trim.start: 1 - innerTrim
            trim.end: innerTrim
        }
        ConfiguredShapePath {
            svgPath: "M19,5 A10,10 0,01 19,19"
            trim.start: 1 - outerTrim
            trim.end: outerTrim
        }
    }
    Shape {
        preferredRendererType: Shape.CurveRenderer
        visible: muted
        ConfiguredShapePath { svgPath: "M15,9 L21,15 M21,9 L15,15" }
    }
}
