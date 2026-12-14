import Foundation
import PDFKit
import AppKit
import Vision
let doc = PDFDocument(url: URL(fileURLWithPath: "/Users/awills/Documents/SH Properties /5_Whitstable_Road,_Blean,_Canterbury/floor plans.png.pdf"))!
let page = doc.page(at: 0)!
let thumb = page.thumbnail(of: NSSize(width: 3600, height: 2600), for: .mediaBox)
let data = thumb.tiffRepresentation!
let bitmap = NSBitmapImageRep(data: data)!
let png = bitmap.representation(using: .png, properties: [:])!
let target = URL(fileURLWithPath: "/Users/awills/Doccuments/code/curwengrouplewesopp/tmp/pdfs/blean-review/plans-full.png")
try png.write(to: target)
print("IMAGE",bitmap.pixelsWide,bitmap.pixelsHigh)
