import Foundation
import CoreGraphics
let pdf = CGPDFDocument(URL(fileURLWithPath:"/Users/awills/Documents/SH Properties /5_Whitstable_Road,_Blean,_Canterbury/Blean - Monte Bre - Curwen Group Brief for Allerton Care.pdf") as CFURL)!
let output = URL(fileURLWithPath:FileManager.default.currentDirectoryPath).appendingPathComponent("tmp/pdfs/blean-review")
let page = pdf.page(at:2)!
var resources: CGPDFDictionaryRef?
var objects: CGPDFDictionaryRef?
if let dictionary = page.dictionary, CGPDFDictionaryGetDictionary(dictionary,"Resources",&resources),let resources,CGPDFDictionaryGetDictionary(resources,"XObject",&objects),let objects {
 CGPDFDictionaryApplyFunction(objects,{key,object,_ in
  var stream:CGPDFStreamRef?
  if CGPDFObjectGetValue(object,.stream,&stream),let stream {
   let dictionary=CGPDFStreamGetDictionary(stream)!
   var width:CGPDFInteger=0;var height:CGPDFInteger=0
   CGPDFDictionaryGetInteger(dictionary,"Width",&width)
   CGPDFDictionaryGetInteger(dictionary,"Height",&height)
   var format=CGPDFDataFormat.raw
   let data=CGPDFStreamCopyData(stream,&format) as Data?
   let name=String(cString:key)
   print(name,"pixels",width,height,"format",format.rawValue,"bytes",data?.count ?? 0)
   if format == .jpegEncoded,let data {try! data.write(to:output.appendingPathComponent("source-context-\(name).jpg"))}
  }
 },nil)
}
