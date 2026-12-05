import QtQuick
import QtQuick.Shapes
import qs

Item {
    transform: [ Scale { xScale: width / 24; yScale: height / 24 } ]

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
        ConfiguredShapePath { svgPath: "M12,21 V16 M5,9 A1,1 0,00 19,9 H5 M8,9 V3 M16,9 V3" }
    }
}
