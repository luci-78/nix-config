import QtQuick
import QtQuick.Shapes
import qs.util

Item {
    transform: [ Scale { xScale: width / 24; yScale: height / 24 } ]

    required property real brightness

    Shape {
        preferredRendererType: Shape.CurveRenderer
        ConfiguredShapePath { svgPath: "M8.5,12 a3.5,3.5 0,11 0,0.00001" } // worlds worst way to draw a circle I know
    }

    Repeater {
        model: 6
        Shape {
            preferredRendererType: Shape.CurveRenderer
            width: 24; height: 24
            rotation: index * 60
            ConfiguredShapePath {
                svgPath: "M12,6 L12,2"
                trim.end: brightness
            }
        }
    }
}
