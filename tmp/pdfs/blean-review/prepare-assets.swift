import Foundation
import AppKit
import ImageIO
let root = URL(fileURLWithPath: FileManager.default.currentDirectoryPath)
let temp = root.appendingPathComponent("tmp/pdfs/blean-review")
let dest = root.appendingPathComponent("images/whitstableRoad")
func crop(_ input: String, _ output: String, _ rect: CGRect) throws {
 let src = CGImageSourceCreateWithURL(temp.appendingPathComponent(input) as CFURL, nil)!
 let image = CGImageSourceCreateImageAtIndex(src, 0, nil)!
 let cropped = image.cropping(to: rect)!
 let rep = NSBitmapImageRep(cgImage: cropped)
 try rep.representation(using: .png, properties: [:])!.write(to: dest.appendingPathComponent(output))
}
func photo(_ input: String, _ output: String) throws {
 let src = CGImageSourceCreateWithURL(temp.appendingPathComponent(input) as CFURL, nil)!
 let options: [CFString: Any] = [kCGImageSourceCreateThumbnailFromImageAlways: true, kCGImageSourceThumbnailMaxPixelSize: 2600, kCGImageSourceCreateThumbnailWithTransform: true]
 let image = CGImageSourceCreateThumbnailAtIndex(src, 0, options as CFDictionary)!
 let rep = NSBitmapImageRep(cgImage: image)
 try rep.representation(using: .jpeg, properties: [.compressionFactor: 0.88])!.write(to: dest.appendingPathComponent(output))
}
try photo("2470497-1.jpg", "driveway.jpg")
try photo("2470497-2.jpg", "front-elevation.jpg")
try crop("brief-2.png", "site-context.png", CGRect(x: 76, y: 280, width: 1120, height: 704))
try crop("brief-2.png", "aerial-context-1.png", CGRect(x: 76, y: 1056, width: 364, height: 226))
try crop("brief-2.png", "aerial-context-2.png", CGRect(x: 454, y: 1056, width: 364, height: 226))
try crop("brief-2.png", "street-context.png", CGRect(x: 832, y: 1068, width: 364, height: 213))
try crop("plans-full.png", "existing-ground-floor.png", CGRect(x: 170, y: 35, width: 1975, height: 2300))
try crop("plans-full.png", "existing-first-floor.png", CGRect(x: 2250, y: 35, width: 1120, height: 2300))
print("Prepared 8 brochure assets")
