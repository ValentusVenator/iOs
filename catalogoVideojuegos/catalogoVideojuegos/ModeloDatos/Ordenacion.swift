//
//  Ordenacion.swift
//  catalogoVideojuegos
//
//  Created by Alumne 2 on 30/11/26.
//

import Foundation

enum TipoOrdenacion: CaseIterable{
    case año
    case precio
    case titulo
    case puntuacion
    
    var nombre: String{
        switch self{
        case .año:
            "Año"
        case .precio:
            "Precio"
        case .titulo:
            "Título"
        case .puntuacion:
            "Puntuacion"
        }
    }
}
