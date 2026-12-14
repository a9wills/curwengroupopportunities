import Foundation
import AppKit
import ImageIO
let root = URL(fileURLWithPath: FileManager.default.currentDirectoryPath)
let source = root.appendingPathComponent("tmp/pdfs/blean-review/plans-full.png")
let data = CGImageSourceCreateWithURL(source as CFURL, nil)!
let image = CGImageSourceCreateImageAtIndex(data, 0, nil)!
let crop = image.cropping(to: CGRect(x: 170, y: 35, width: 1975, height: 2300))!
let rep = NSBitmapImageRep(cgImage: crop)
try rep.representation(using: .png, properties: [:])!.write(to: root.appendingPathComponent("images/whitstableRoad/existing-ground-floor.png"))
print("Restored ground floor plan including separate garage: 1975 x 2300 pixels")
