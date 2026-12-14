//
//  Videojuego.swift
//  catalogoVideojuegos
//
//  Created by Alumne 2 on 2/11/26.
//

import Foundation

struct Videojuego: Identifiable {
    var id: UUID = UUID()
    
    var titulo:String
    var desarrolladora: String
    var anioLanzamiento: Int
    var precio: Double
    var plataforma: [Plataforma]
    var genero: [Genero]
    var completado: Bool
    var favorito: Bool
    var puntuacion: Int
    var nombreImagen: String
    
    var precioFormateado: String{
        precio.formatted(.currency(code: "EUR"))
    }
    
}


