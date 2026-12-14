//
//  DatosEjemplo.swift
//  catalogoVideojuegos
//
//  Created by Alumne 2 on 2/11/26.
//

 struct DatosEjemplo {
    static let videojuegos: [Videojuego] = [
        Videojuego(titulo: "Zenless Zone Zero", desarrolladora: "Mihoyo", anioLanzamiento: 2024, precio: 0.0, plataforma: [Plataforma.pc, Plataforma.ios, Plataforma.playStation], genero: [Genero.accion, Genero.rol], completado: false, favorito: false, puntuacion: 3, nombreImagen: "FotoZZZ"),
        
        Videojuego(titulo: "Street Fighter 6", desarrolladora: "Capcom", anioLanzamiento: 2023, precio: 39.99, plataforma: [Plataforma.pc, Plataforma.playStation], genero: [Genero.accion], completado: true, favorito: true, puntuacion: 4, nombreImagen: "FotoSF6"),
        
        Videojuego(titulo: "Dark Souls", desarrolladora: "From Software", anioLanzamiento: 2011, precio: 29.99, plataforma: [Plataforma.pc, Plataforma.playStation, Plataforma.nintendoSwitch, Plataforma.xbox], genero: [Genero.accion, Genero.rol, Genero.aventura], completado: true, favorito: true, puntuacion: 5, nombreImagen: "FotoDarkSouls"),
        
        Videojuego(titulo: "Fire Emblem: Three Houses", desarrolladora: "Koei Tecmo", anioLanzamiento: 2019, precio: 59.99, plataforma: [Plataforma.nintendoSwitch], genero: [Genero.rol, Genero.tactico], completado: false, favorito: false, puntuacion: 4, nombreImagen: "Foto3Houses")
        
    ]
 }
