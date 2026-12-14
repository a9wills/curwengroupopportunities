import Foundation
import PDFKit
let root = URL(fileURLWithPath: "/Users/awills/Documents/SH Properties /5_Whitstable_Road,_Blean,_Canterbury")
for name in ["floor plans.png.pdf", "Blean - Monte Bre - Curwen Group Brief for Allerton Care.pdf"] {
 let doc = PDFDocument(url: root.appendingPathComponent(name))!
 print(name)
 for i in 0..<doc.pageCount {
  let p = doc.page(at: i)!
  print("PAGE", i+1, "MEDIA", p.bounds(for: .mediaBox), "CROP", p.bounds(for: .cropBox), "ROTATION",p.rotation)
  for a in p.annotations { print(a.url?.absoluteString ?? "", a.contents ?? "") }
 }
}
