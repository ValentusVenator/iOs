//
//  Pruebas.swift
//  catalogoVideojuegos
//
//  Created by Alumne 2 on 9/11/26.
//

import SwiftUI

struct VideojuegoRowView: View {
    
    let videojuego: Videojuego
    
    var body: some View {
        
        HStack(spacing: 10){
            //Imagen
            portadaView
                
            VStack(alignment: .leading, spacing: 5){
                HStack{
                    //Titulo
                   tituloView
                    
                    //Precio
                    precioView
                    
                    //Genero
                    generoView
                    
                    //Favorito 2
                    iconoView(
                        systemImage: "star",
                        activo: videojuego.favorito,
                        color: .yellow
                    )
                    
                    //Completado 2
                    iconoView(
                        systemImage: "checkmark.circle",
                        activo: videojuego.completado,
                        color: .green
                    )
                    
                    //Completado
                    completadoView
                    
                    //Favorito
                    favoritoView
                }
                
                HStack{
                    //Plataforma
                    plataformaView
                    
                    
                    //Puntuacion
                    puntuacionView
                }
            }
        }
        
        
    }
    
    // MARK: - Preview
    @ViewBuilder
    private var favoritoView: some View{
        if videojuego.favorito == true{
            Image(systemName: "medal.star").foregroundStyle(.yellow)
        }
    }
    
    
    @ViewBuilder
    private var completadoView: some View{
        if videojuego.completado == true{
            Image(systemName: "checkmark.circle").foregroundStyle(.green)
        }
    }
    
    
    @ViewBuilder
    private var generoView: some View{
        ForEach(videojuego.genero, id: \.self) { genero in
            Image(systemName: genero.icono)
        }

    }
    
    
    @ViewBuilder
    private var plataformaView: some View{
            ForEach(videojuego.plataforma, id: \.self) { plataforma in
            Image(systemName: plataforma.icono)
        }
    }
    
    
    @ViewBuilder
    private var puntuacionView: some View{
        
        HStack(spacing: 0){
            
            ForEach(1...5, id: \.self) { i in
                Image(systemName: i <= videojuego.puntuacion ? "star.fill" : "star")
//                if i <= videojuego.puntuacion{
//                    Image(systemName: "star.fill")
//                }else{
//                    Image(systemName: "star")
//                }
            }
        }
        .foregroundStyle(.yellow)
        .font(.footnote)
    }
    
    @ViewBuilder
    private var portadaView: some View{
        Image(videojuego.nombreImagen)
            .resizable()
            .scaledToFill()
            .frame(width: 40, height: 40)
            .cornerRadius(20)
    }
    
    @ViewBuilder
    private var tituloView: some View{
        Text(videojuego.titulo)
            .fontWidth(.condensed)
            .bold()
    }
    
    @ViewBuilder
    private var precioView: some View{
        Text(videojuego.precioFormateado)
            .font(.footnote)
    }
    
    @ViewBuilder
    private func iconoView(systemImage: String, activo: Bool, color: Color) -> some View{
        
        Image(systemName: systemImage)
            .foregroundStyle(activo ? color : .secondary.opacity(0.5))
            .symbolVariant(activo ? .fill : .none)
            .font(.footnote)
    }
    
}
    
    
    #Preview {
        List{
            VideojuegoRowView(videojuego: DatosEjemplo.videojuegos[3])
            VideojuegoRowView(videojuego: DatosEjemplo.videojuegos[2])
            
        }
    }
