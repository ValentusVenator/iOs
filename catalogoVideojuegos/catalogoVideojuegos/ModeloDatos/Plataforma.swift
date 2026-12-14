//
//  Plataforma.swift
//  catalogoVideojuegos
//
//  Created by Alumne 2 on 2/11/26.
//

enum Plataforma: CaseIterable{
    
    case playStation
    case xbox
    case nintendoSwitch
    case pc
    case ios
    
    var nombre: String{
        
        switch self{
        case .playStation:
            "PlayStation"
        case .xbox:
            "Xbox"
        case .nintendoSwitch:
            "Nintendo Switch"
        case .pc:
            "PC"
        case .ios:
            "iOs"
        }
    }
    
    var icono: String{
        switch self{
        case .playStation:
            "logo.playstation"
        case .xbox:
            "logo.xbox"
        case .nintendoSwitch:
            "lightswitch.on"
        case .pc:
            "desktopcomputer"
        case .ios:
            "iphone.gen1"
        }
    }
}
