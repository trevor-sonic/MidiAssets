//
//  MidiAssetV.swift
//  
//
//  Created by dejaWorks on 15/06/2020.
//

import UIKit

public enum MidiIconType:String {
    case bluetooth = "BluetoothDeviceIcon"
    case wifi = "RTPDriverIcon"
    case cable = "USBInterface"
    case connection = "connection"
    case communication = "communication"
    case filters = "FilterGlasesMono"
    case other = ""
    
    public var icon:UIImage{
        switch self {
        case .bluetooth: return MidiAssetStyles.image(.bluetooth)
        case .wifi: return MidiAssetStyles.image(.wifi)
        case .cable: return MidiAssetStyles.image(.usbCable)
            
        default: return MidiAssetStyles.image(.none)
        }
    }
    public init?(name:String) {
        self.init(rawValue: name)
    }
}

public class MidiAssetV: UIView {
    
    public var isOnDark = false
    public var iconName:String = MidiIconType.other.rawValue {
        didSet{
            setNeedsDisplay()
        }
    }
    public override func draw(_ rect: CGRect) {
        switch iconName {
            
        case MidiIconType.bluetooth.rawValue:
            MidiAssetStyles.drawBluetoothIcon(frame: rect, resizing: .aspectFit)
        
        case MidiIconType.wifi.rawValue:
            MidiAssetStyles.drawWiFiIcon(frame: rect, resizing: .aspectFit)
        
        case MidiIconType.cable.rawValue:
            MidiAssetStyles.drawCableIcon(frame: rect, resizing: .aspectFit)
            
//        case MidiIconType.connection.rawValue:break
            //MidiAssetStyles.drawSearchDevice(frame: rect, resizing: .aspectFit)
        
//        case MidiIconType.communication.rawValue:
            //MidiAssetStyles.drawCommList(frame: rect, resizing: .aspectFit)
        
        default:
            MidiAssetStyles.drawMidiPlugIcon(frame: rect, resizing: .aspectFit)
        }
    }
}

