import AppKit
import CoreGraphics

let side = 1024
let colorSpace = CGColorSpaceCreateDeviceRGB()
guard let context = CGContext(data: nil, width: side, height: side, bitsPerComponent: 8, bytesPerRow: 0, space: colorSpace, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue) else {
    fatalError("Could not create icon drawing context")
}
context.translateBy(x: 0, y: CGFloat(side))
context.scaleBy(x: 1, y: -1)
context.setFillColor(CGColor(red: 0.055, green: 0.063, blue: 0.055, alpha: 1))
context.fill(CGRect(x: 0, y: 0, width: side, height: side))

let cx = 512.0, cy = 505.0, radius = 350.0
let dough = CGColor(red: 0.91, green: 0.78, blue: 0.57, alpha: 1)
let tomato = CGColor(red: 0.88, green: 0.39, blue: 0.27, alpha: 1)
let basil = CGColor(red: 0.68, green: 0.74, blue: 0.52, alpha: 1)
let pencil = CGColor(red: 0.25, green: 0.24, blue: 0.19, alpha: 0.8)
let pale = CGColor(red: 0.97, green: 0.88, blue: 0.71, alpha: 0.85)

func wobblyCircle(_ centerX: Double, _ centerY: Double, _ radius: Double, seed: Double) -> CGPath {
    let path = CGMutablePath()
    for step in 0...240 {
        let angle = Double(step) / 240 * Double.pi * 2
        let wobble = 1 + sin(Double(step) * 0.31 + seed) * 0.012 + cos(Double(step) * 0.13 + seed * 2) * 0.008
        let point = CGPoint(x: centerX + cos(angle) * radius * wobble, y: centerY + sin(angle) * radius * wobble)
        if step == 0 { path.move(to: point) } else { path.addLine(to: point) }
    }
    path.closeSubpath()
    return path
}

context.setFillColor(CGColor(red: 0.01, green: 0.014, blue: 0.01, alpha: 0.5))
context.addPath(wobblyCircle(cx + 13, cy + 24, radius + 5, seed: 1))
context.fillPath()
let crust = wobblyCircle(cx, cy, radius, seed: 4)
let cheese = wobblyCircle(cx - 2, cy - 3, radius * 0.77, seed: 9)
let colors = [
    CGColor(red: 0.95, green: 0.84, blue: 0.66, alpha: 1),
    CGColor(red: 0.84, green: 0.62, blue: 0.39, alpha: 1),
    CGColor(red: 0.55, green: 0.30, blue: 0.21, alpha: 1)
] as CFArray
let gradient = CGGradient(colorsSpace: colorSpace, colors: colors, locations: [0, 0.78, 1])!
context.saveGState()
context.addPath(crust)
context.clip()
context.drawRadialGradient(gradient, startCenter: CGPoint(x: 408, y: 367), startRadius: 18, endCenter: CGPoint(x: 500, y: 510), endRadius: 570, options: [.drawsAfterEndLocation])
context.restoreGState()
context.setStrokeColor(pale)
context.setLineWidth(9)
context.addPath(crust)
context.strokePath()
context.setFillColor(CGColor(red: 0.94, green: 0.85, blue: 0.67, alpha: 1))
context.addPath(cheese)
context.fillPath()
context.setStrokeColor(pencil)
context.setLineWidth(5)
context.addPath(cheese)
context.strokePath()

for i in 0..<900 {
    let angle = Double(i) * 2.399963
    let distance = sqrt(Double(i) / 900) * radius * 0.96
    let x = cx + cos(angle) * distance
    let y = cy + sin(angle) * distance
    let length = 4 + Double((i * 13) % 13)
    context.setStrokeColor(i.isMultiple(of: 4) ? pale : pencil)
    context.setAlpha(i.isMultiple(of: 4) ? 0.18 : 0.13)
    context.setLineWidth(i.isMultiple(of: 7) ? 3 : 1.7)
    context.move(to: CGPoint(x: x, y: y))
    context.addLine(to: CGPoint(x: x + cos(angle + 0.9) * length, y: y + sin(angle + 0.9) * length * 0.55))
    context.strokePath()
}
context.setAlpha(1)

let toppings: [(Double, Double, Double)] = [
    (-0.43,-0.23,44),(-0.02,-0.48,43),(0.43,-0.20,47),(0.25,0.34,43),(-0.33,0.38,41),(0.02,0.03,45)
]
for (i, topping) in toppings.enumerated() {
    let x = cx + radius * topping.0
    let y = cy + radius * topping.1
    let r = topping.2
    let spot = wobblyCircle(x, y, r, seed: Double(i + 11))
    context.setFillColor(tomato)
    context.addPath(spot)
    context.fillPath()
    context.setStrokeColor(CGColor(red: 0.96, green: 0.61, blue: 0.43, alpha: 0.9))
    context.setLineWidth(3)
    context.addPath(spot)
    context.strokePath()
    context.setStrokeColor(pale)
    context.setLineWidth(3)
    context.move(to: CGPoint(x: x - r * 0.35, y: y + r * 0.26))
    context.addQuadCurve(to: CGPoint(x: x + r * 0.25, y: y + r * 0.20), control: CGPoint(x: x - 1, y: y + r * 0.47))
    context.strokePath()
}

let leaves: [(Double, Double, Double)] = [(-0.17,-0.26,-0.6),(0.38,0.17,0.5),(-0.04,0.47,-0.2),(0.11,-0.04,0.8)]
for leaf in leaves {
    let x = cx + radius * leaf.0
    let y = cy + radius * leaf.1
    let angle = leaf.2
    let length = 83.0
    let path = CGMutablePath()
    path.move(to: CGPoint(x: x, y: y))
    path.addQuadCurve(to: CGPoint(x: x + cos(angle) * length, y: y + sin(angle) * length), control: CGPoint(x: x + cos(angle - 1) * length * 0.58, y: y + sin(angle - 1) * length * 0.58))
    path.addQuadCurve(to: CGPoint(x: x, y: y), control: CGPoint(x: x + cos(angle + 1) * length * 0.6, y: y + sin(angle + 1) * length * 0.6))
    context.setFillColor(basil)
    context.addPath(path)
    context.fillPath()
    context.setStrokeColor(pencil)
    context.setLineWidth(4)
    context.addPath(path)
    context.strokePath()
    context.move(to: CGPoint(x: x + 5, y: y - 2))
    context.addLine(to: CGPoint(x: x + cos(angle) * length * 0.9, y: y + sin(angle) * length * 0.9))
    context.setStrokeColor(pale)
    context.setLineWidth(2)
    context.strokePath()
}

for i in 0..<90 {
    let angle = Double(i) * 2.399963
    let distance = sqrt(Double(i) / 90) * radius * 0.66
    let x = cx + cos(angle) * distance
    let y = cy + sin(angle) * distance
    let r = 2.5 + Double(i % 4)
    context.setFillColor(i.isMultiple(of: 3) ? pale : pencil)
    context.setAlpha(0.26)
    context.fillEllipse(in: CGRect(x: x, y: y, width: r, height: r * 0.72))
}
context.setAlpha(1)

guard let image = context.makeImage() else { fatalError("Could not render icon") }
let bitmap = NSBitmapImageRep(cgImage: image)
guard let png = bitmap.representation(using: .png, properties: [:]) else { fatalError("Could not encode icon") }
let output = URL(fileURLWithPath: CommandLine.arguments[1])
try FileManager.default.createDirectory(at: output.deletingLastPathComponent(), withIntermediateDirectories: true)
try png.write(to: output, options: .atomic)
print("Wrote \(output.path)")

