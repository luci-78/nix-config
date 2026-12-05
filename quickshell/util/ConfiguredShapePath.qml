import QtQuick
import QtQuick.Shapes

ShapePath {
    strokeColor: Theme.text
    fillColor: "transparent"
    strokeWidth: 2
    capStyle: ShapePath.RoundCap
    joinStyle: ShapePath.RoundJoin
    property string svgPath: ""
    PathSvg { path: svgPath }
}
