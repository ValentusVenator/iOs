//
//  ContentView.swift
//  catalogoVideojuegos
//
//  Created by Alumne 2 on 2/11/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        
        Button{
            mostrarVideojuegos()
            
        } label: {
            Label("Mostrar", systemImage: "eye")
        }
        
    }
    
    // MARK: - Métodos
    func mostrarVideojuegos(){
        for juego in DatosEjemplo.videojuegos {
            print("\(juego.titulo) · \(juego.precioFormateado)")
        }

    }
    
}




// MARK: -Preview
#Preview {
    ContentView()
}
