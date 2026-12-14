import Foundation
import PDFKit
import AppKit

let source = URL(fileURLWithPath: "/Users/awills/Documents/SH Properties /5_Whitstable_Road,_Blean,_Canterbury")
let output = URL(fileURLWithPath: "/Users/awills/Doccuments/code/curwengrouplewesopp/tmp/pdfs/blean-review")
let files = [
    ("a7820d9a20bd3169c15450a4d44bfb8c.pdf", "particulars"),
    ("Blean - Monte Bre - Curwen Group Brief for Allerton Care.pdf", "brief"),
    ("floor plans.png.pdf", "plans")
]
for (name, prefix) in files {
    guard let doc = PDFDocument(url: source.appendingPathComponent(name)) else { continue }
    print("\nFILE: \(name) | PAGES: \(doc.pageCount)")
    var extracted = ""
    for index in 0..<doc.pageCount {
        guard let page = doc.page(at: index) else { continue }
        let pageText = "\n--- PAGE \(index + 1) ---\n" + (page.string ?? "[no text layer]") + "\n"
        extracted += pageText
        print(pageText)
        let bounds = page.bounds(for: .mediaBox)
        let scale = min(2.2, 1800.0 / max(bounds.width, bounds.height))
        let width = Int(bounds.width * scale)
        let height = Int(bounds.height * scale)
        let rep = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: width, pixelsHigh: height, bitsPerSample: 8, samplesPerPixel: 4, hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!
        NSGraphicsContext.saveGraphicsState()
        let context = NSGraphicsContext(bitmapImageRep: rep)!
        NSGraphicsContext.current = context
        context.cgContext.setFillColor(NSColor.white.cgColor)
        context.cgContext.fill(CGRect(x: 0, y: 0, width: width, height: height))
        context.cgContext.scaleBy(x: scale, y: scale)
        page.draw(with: .mediaBox, to: context.cgContext)
        NSGraphicsContext.restoreGraphicsState()
        if let png = rep.representation(using: .png, properties: [:]) {
            try png.write(to: output.appendingPathComponent("\(prefix)-\(index + 1).png"))
        }
    }
    try extracted.write(to: output.appendingPathComponent("\(prefix).txt"), atomically: true, encoding: .utf8)
}
