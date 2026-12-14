import Foundation
import AppKit
import ImageIO
let root=URL(fileURLWithPath:FileManager.default.currentDirectoryPath).appendingPathComponent("tmp/pdfs/blean-review")
for (name,width,height) in [("web-desktop",1440,1000),("web-mobile",390,900)] {
 let src=CGImageSourceCreateWithURL(root.appendingPathComponent(name+".png") as CFURL,nil)!
 let img=CGImageSourceCreateImageAtIndex(src,0,nil)!
 let cropped=img.cropping(to:CGRect(x:0,y:0,width:width,height:height))!
 let rep=NSBitmapImageRep(cgImage:cropped)
 try rep.representation(using:.png,properties:[:])!.write(to:root.appendingPathComponent(name+"-top.png"))
}
