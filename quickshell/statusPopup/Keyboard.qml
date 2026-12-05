import QtQuick
import QtQuick.Shapes
import qs.util

Item {
    transform: [ Scale { xScale: width / 24; yScale: height / 24 } ]

    required property real kbdBrightness

    Shape {
        preferredRendererType: Shape.CurveRenderer
        ConfiguredShapePath { svgPath: "M8.5,17 L15.5,17" }
    }
    Repeater {
        model: 5
        Shape {
            preferredRendererType: Shape.CurveRenderer
            transform: Rotation {
                origin.x: 12; origin.y: 17
                angle: index * 45
            }
            ConfiguredShapePath {
                svgPath: "M6,17 L1,17"
                trim.end: kbdBrightness
            }
        }
    }
}
