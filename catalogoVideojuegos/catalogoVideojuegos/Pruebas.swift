//
//  Pruebas.swift
//  catalogoVideojuegos
//
//  Created by Alumne 2 on 9/11/26.
//

import SwiftUI

struct Pruebas: View {
    var body: some View {
        Section{
            List{
                // For videojuego in videojuegos
                ForEach(DatosEjemplo.videojuegos){ videojuego in
                    Text(videojuego.titulo)
                }
            }
        } header: {
            Text("Videojuegos")
        }
        .listStyle(.inset)
        
        Section{
            List{
                // For videojuego in videojuegos
                ForEach(DatosEjemplo.videojuegos){ videojuego in
                    Text(videojuego.titulo)
                }
            }
        }
        .listStyle(.inset)
    }
}

#Preview {
    Pruebas()
}
