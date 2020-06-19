//
//  File.swift
//  
//
//  Created by dejaWorks on 19/06/2020.
//

import UIKit

extension MidiAssetStyles {
    
    // MARK: - Add each image here 1/2
    public
    enum ImageSet{
        case none
        case wifi, usbCable, midiPlug, bluetooth
        case midiFile
        case midiLogo
        case noteQuarter, noteWhole, noteHalf
    }
    // MARK: - Add each image here 2/2
    private static func drawVector(_ imageSet:ImageSet, size:CGSize, resizing: MidiAssetStyles.ResizingBehavior){
        let rect = CGRect(origin: CGPoint.zero, size: size)
        
        switch imageSet {
       
        case .wifi: MidiAssetStyles.drawWiFiIcon(frame: rect, resizing: resizing)
        case .usbCable:MidiAssetStyles.drawCableIcon(frame: rect, resizing: resizing)
        case .midiPlug:MidiAssetStyles.drawMidiPlugIcon(frame: rect, resizing: resizing)
        case .bluetooth:MidiAssetStyles.drawBluetoothIcon(frame: rect, resizing: resizing)
        case .midiFile:MidiAssetStyles.drawMidiFileIcon(frame: rect, resizing: resizing)
        case .midiLogo:MidiAssetStyles.drawMIDILogo(frame: rect, resizing: resizing)
        case .noteQuarter:MidiAssetStyles.drawNoteQuarter(frame: rect, resizing: resizing)
        case .noteWhole: MidiAssetStyles.drawNoteWhole(frame: rect, resizing: resizing)
        case .noteHalf:MidiAssetStyles.drawNoteHalf(frame: rect, resizing: resizing)
            
        case .none: MidiAssetStyles.drawNoneImage(frame: rect, resizing: resizing)
        //default: MidiAssetStyles.drawNoneImage(frame: rect, resizing: resizing)
        }
    }
    
    /// draw vectoriel by ImageSet
    public class func image(_ imageSet:ImageSet, width:CGFloat = 44.0, height:CGFloat = 44.0, resizing: MidiAssetStyles.ResizingBehavior =  .aspectFit, rendering:UIImage.RenderingMode = .alwaysTemplate) -> UIImage {
        
        let imageWithSize = ImageWithSize(image: imageSet, width: width, height: height, rendering: rendering)
        
        // find and return from the cache
        if cache[imageWithSize] != nil {
            return cache[imageWithSize]!
        }
        
        let size = CGSize(width: width, height: height)
        UIGraphicsBeginImageContextWithOptions(size, false, 0)
        
        drawVector(imageSet, size:size, resizing: resizing)
        
        // set into the cache
        cache[imageWithSize] = UIGraphicsGetImageFromCurrentImageContext()!.withRenderingMode(rendering)
        UIGraphicsEndImageContext()
        
        //return from the cache
        return cache[imageWithSize]!
    }
    
    private static var cache:[ImageWithSize:UIImage] = [:]
    struct ImageWithSize:Hashable{
        let image:ImageSet
        let width:CGFloat
        let height:CGFloat
        let rendering:UIImage.RenderingMode
        
        // Hashable
        public static func == (lhs: ImageWithSize, rhs: ImageWithSize) -> Bool {
            return lhs.hashValue == rhs.hashValue
        }
        public func hash(into hasher: inout Hasher) {
            hasher.combine(image)
            hasher.combine(width)
            hasher.combine(height)
        }
    }
    
}
