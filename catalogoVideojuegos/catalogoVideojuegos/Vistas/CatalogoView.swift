//
//  CatalogoView.swift
//  catalogoVideojuegos
//
//  Created by Alumne 2 on 16/11/26.
//

import SwiftUI



struct CatalogoView: View {
    
    @State private var plataformaSeleccionada: Plataforma? = nil
    @State private var textoBusqueda: String = ""
    @State private var generoSeleccionado: Genero? = nil
    @State private var favoritoSeleccionado: Bool? = nil
    @State private var completadoSeleccionado: Bool? = nil
    @State private var tipoOrden: TipoOrdenacion = .titulo
    
    @State private var mostrarSoloFavoritos: Bool = false
    
    
    
    var videojuegos: [Videojuego]{
        DatosEjemplo.videojuegos
            .filter{
                !mostrarSoloFavoritos || $0.favorito == true
            }
            .filter {
                guard let plataformaSeleccionada else { return true }
                
                return $0.plataforma.contains(plataformaSeleccionada)
                
            }
            .filter { juego in
                textoBusqueda.isEmpty ||
                juego.titulo.localizedStandardContains(textoBusqueda)
            }
            .sorted {
                switch tipoOrden{
                case .año:
                    return $0.anioLanzamiento <
                        $1.anioLanzamiento
                case .precio:
                    return $0.precio < $1.precio
                case .titulo:
                    return $0.titulo < $1.titulo
                case .puntuacion:
                    return $0.puntuacion < $1.puntuacion
                }
                
                
            }
        //            .filter{
        //                guard let generoSeleccionado else {return true}
        //
        //                return $0.genero.contains(generoSeleccionado)
        //            }
            .filter {
                guard let favoritoSeleccionado else { return true }
                
                return $0.favorito == favoritoSeleccionado
                
            }.filter {
                guard let completadoSeleccionado else { return true }
                
                return $0.completado == completadoSeleccionado
                
            }
            .filter {
                guard let generoSeleccionado else { return true }
                
                return $0.genero.contains(generoSeleccionado)
                
            }
    }
    var body: some View {
        
        VStack{
            
            //Busqueda
            textoBusquedaView
            
            //Ordenacion
            ordenacionView
            
            //Picker
            pickerView
            
            //Genero
            generoView
            
            //Favorito
            favoritoView
            
            //Favoritos toggle
            soloFavoritosView
            
            //Completado
            completadoView
            
            //Lista
            listaView
            
            
        }
        
    }
    
    
    
    
    // MARK: - Vistas
    @ViewBuilder
    private var ordenacionView: some View{
        Picker("", selection: $tipoOrden) {
            
            ForEach(TipoOrdenacion.allCases, id:\.self) {
                tipo in
                Text("\(TipoOrdenacion.titulo)")
            }
        }.pickerStyle(.segmented)
            .padding(.horizontal)
    }
    
    @ViewBuilder
    private var soloFavoritosView: some View{
        
        HStack{
            Text("Solo favoritos")
            
            Spacer()
            
            Toggle("", isOn: $mostrarSoloFavoritos)
        }.padding(.horizontal)
        
    }
    
    
    @ViewBuilder
    private var completadoView: some View{
        Picker("", selection: $completadoSeleccionado) {
            Text("Todos")
                .tag(nil as Bool?)
            Image(systemName: "checkmark.circle")
                .tag(false)
            Image(systemName: "nosign")
                .tag(true)
            
        }.pickerStyle(.segmented)
            .padding(.horizontal)
    }
    
    
    @ViewBuilder
    private var generoView:some View{
        Picker("", selection: $generoSeleccionado) {
            Text("Todos")
                .tag(nil as Genero?)
            
            ForEach(Genero.allCases, id:\.self) {
                genero in
                Image(systemName: genero.icono)
                    .tag(genero)
            }
        }.pickerStyle(.segmented)
            .padding(.horizontal)
    }
        
        
        @ViewBuilder
        private var favoritoView: some View{
            Picker("", selection: $favoritoSeleccionado) {
                Text("Todos")
                    .tag(nil as Bool?)
                Image(systemName: "star")
                    .tag(false)
                Image(systemName: "star.fill")
                    .tag(true)
                
            }.pickerStyle(.segmented)
                .padding(.horizontal)
        }
        
        
        @ViewBuilder
        private var textoBusquedaView: some View{
            
            TextField("Buscar", text: $textoBusqueda)
                .padding(.horizontal)
        }
        
        
        @ViewBuilder
        private var pickerView: some View{
            
            Picker("", selection: $plataformaSeleccionada) {
                Text("Todas")
                    .tag(nil as Plataforma?)
                
                ForEach(Plataforma.allCases, id:\.self) {
                    plataforma in
                    Image(systemName: plataforma.icono)
                        .tag(plataforma)
                }
                //            Image(systemName: Plataforma.ios.icono)
                //                .tag(Plataforma.ios)
                //            Text("Equisbocs")
                //                .tag(Plataforma.xbox)
                //            Image(systemName: Plataforma.playStation.icono)
                //                .tag(Plataforma.playStation)
            }
            .pickerStyle(.segmented)
            .padding(.horizontal)
        }
        
        //    @ViewBuilder
        //    private var generoPickerView: some View{
        //
        //        Picker("", selection: generoSeleccionado) {
        //            Text("Todas")
        //                .tag(nil as Genero?)
        //
        //            ForEach(Genero.allCases, id:\.self) {
        //                genero in
        //                Image(systemName: genero.icono)
        //                    .tag(genero)
        //            }
        //        }
        //        .pickerStyle(.segmented)
        //        .padding(.horizontal)
        //    }
        
        
        @ViewBuilder
        private var listaView: some View{
            Section{
                List{
                    
                    ForEach(videojuegos){ videojuego in
                        VideojuegoRowView(videojuego: videojuego)
                        
                    }
                }
            } header: {
                if videojuegos.count > 0 {
                    Text("Videojuegos  \(videojuegos.count)")
                } else{
                    Text("No hay juegos")
                }
            }
            .listStyle(.inset)
            
        }
    }


    
    
    #Preview {
        CatalogoView()
    }

