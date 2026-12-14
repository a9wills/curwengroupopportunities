import Foundation
import PDFKit
import AppKit
let base = URL(fileURLWithPath: FileManager.default.currentDirectoryPath)
let doc = PDFDocument(url: base.appendingPathComponent("output/pdf/monte-bre-ssh-brochure.pdf"))!
print("PAGE COUNT", doc.pageCount)
var allText = ""
for i in 0..<doc.pageCount {
 let p = doc.page(at:i)!
 let text = p.string ?? ""
 print("PAGE", i+1, "TEXT CHARS",text.count,"START",text.prefix(95).replacingOccurrences(of:"\n",with:" | "),"END",text.suffix(95).replacingOccurrences(of:"\n",with:" | "))
 allText += text + "\n"
 let image = p.thumbnail(of:NSSize(width:1272,height:1800),for:.mediaBox)
 let rep = NSBitmapImageRep(data:image.tiffRepresentation!)!
 try rep.representation(using:.png,properties:[:])!.write(to:base.appendingPathComponent("tmp/pdfs/blean-review/output-page-\(i+1).png"))
}
try allText.write(to:base.appendingPathComponent("tmp/pdfs/blean-review/output-text.txt"),atomically:true,encoding:.utf8)
for term in ["Christie","leasehold","planning route","refurbishment","delivery proposition","budget","programme"] {
 print("EXCLUDED",term,!allText.localizedCaseInsensitiveContains(term))
}
