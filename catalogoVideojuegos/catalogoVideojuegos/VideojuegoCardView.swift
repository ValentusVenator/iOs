//
//  VideojuegoCardView.swift
//  catalogoVideojuegos
//
//  Created by Alumne 2 on 2/11/26.
//

import SwiftUI

struct VideojuegoCardView: View {
    
    let videojuego: Videojuego
    let backgroundGradient = LinearGradient(colors: [Color.red, Color.blue], startPoint: .top, endPoint: .bottom)
    
    var body: some View{
        
            VStack{
                ZStack{
                    
                    if videojuego.favorito{
                        backgroundGradient
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                            .clipShape(Circle())
                    } else{
                        backgroundGradient
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                            .clipShape(Capsule())
                    }
                        
                    VStack{
                        Image(videojuego.nombreImagen)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 150, height: 150)
                        
                        HStack{
                            Text(videojuego.titulo)
                                .padding(12)
                                .font(.largeTitle)
                            if videojuego.completado{
                                Image(systemName: "checkmark.seal.fill")
                                    .foregroundStyle(.green)
                                    .font(Font.system(size: 29))
                            }
                        }
                        
                        
                        Text("Made by \(videojuego.desarrolladora)")
                            .foregroundStyle(.secondary)
                        Text("Year of release: \(videojuego.anioLanzamiento)")
                        Text("Price: \(videojuego.precio)")
                    }
                    
                }
                
                
                HStack{
                    Text("Plataforma:")
                    ForEach(videojuego.plataforma, id: \.self) { plataforma in
                        Text(plataforma.nombre)
                    }
                }
                
                HStack{
                    Text("Género:")
                    ForEach(videojuego.genero, id: \.self) { genero in
                        Text(genero.nombre)
                    }
                }
                
                HStack{
                    Text("Puntuación:")
                    ForEach(1..<videojuego.puntuacion){ i in
                        Image(systemName: "star.fill")
                    }
                    
                }
            }
        }
    }


#Preview {
    VideojuegoCardView(videojuego: DatosEjemplo.videojuegos[3])
}
