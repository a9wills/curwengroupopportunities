import Foundation
import CoreGraphics
var fontNames = Set<String>()
let file = URL(fileURLWithPath: FileManager.default.currentDirectoryPath).appendingPathComponent("output/pdf/monte-bre-ssh-brochure.pdf")
let pdf = CGPDFDocument(file as CFURL)!
for index in 1...pdf.numberOfPages {
 let page = pdf.page(at: index)!
 var resources: CGPDFDictionaryRef?
 var fonts: CGPDFDictionaryRef?
 if let dictionary = page.dictionary, CGPDFDictionaryGetDictionary(dictionary, "Resources", &resources), let resources,
    CGPDFDictionaryGetDictionary(resources, "Font", &fonts), let fonts {
  CGPDFDictionaryApplyFunction(fonts, { key, object, context in
   var font: CGPDFDictionaryRef?
   if CGPDFObjectGetValue(object, .dictionary, &font), let font {
    var name: UnsafePointer<CChar>?
    if CGPDFDictionaryGetName(font, "BaseFont", &name), let name {
     fontNames.insert(String(cString: name))
    }
   }
  }, nil)
 }
}
print("Fonts embedded in current Monte Bre PDF:")
for name in fontNames.sorted() { print(name) }
