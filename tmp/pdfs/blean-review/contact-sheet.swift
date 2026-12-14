import Foundation
import AppKit
import PDFKit
let root=URL(fileURLWithPath:FileManager.default.currentDirectoryPath)
let doc=PDFDocument(url:root.appendingPathComponent("output/pdf/monte-bre-ssh-brochure.pdf"))!
let rep=NSBitmapImageRep(bitmapDataPlanes:nil,pixelsWide:1350,pixelsHigh:1911,bitsPerSample:8,samplesPerPixel:4,hasAlpha:true,isPlanar:false,colorSpaceName:.deviceRGB,bytesPerRow:0,bitsPerPixel:0)!
NSGraphicsContext.saveGraphicsState()
NSGraphicsContext.current=NSGraphicsContext(bitmapImageRep:rep)
NSColor.white.setFill()
NSRect(x:0,y:0,width:1350,height:1911).fill()
for i in 0..<doc.pageCount {
 let thumb=doc.page(at:i)!.thumbnail(of:NSSize(width:450,height:637),for:.mediaBox)
 thumb.draw(in:NSRect(x:(i%3)*450,y:(2-i/3)*637,width:450,height:637))
}
NSGraphicsContext.restoreGraphicsState()
try rep.representation(using:.png,properties:[:])!.write(to:root.appendingPathComponent("tmp/pdfs/blean-review/final-contact-sheet.png"))
