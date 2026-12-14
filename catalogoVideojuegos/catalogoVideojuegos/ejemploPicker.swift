//
//  ejemploPicker.swift
//  catalogoVideojuegos
//
//  Created by Alumne 2 on 16/11/26.
//

import SwiftUI

enum DiaSemana: String, CaseIterable{
    case lunes
    case martes
    case miercoles
    case jueves
    case viernes
    case sabado
    case domingo
}

struct ejemploPicker: View {
    
//    @State private var num: Int = 0
    @State private var diaSeleccionado: DiaSemana = .lunes
    
    var body: some View {
        
//    Text("\(num)")
//            .font(.largeTitle)
//            .bold()
//        
//        Button{
//            num += 1
//        } label: {
//            Label("Incrementar", systemImage: "plus.circle")
//        }
        
        Text(diaSeleccionado.rawValue)
        
        Picker("", selection: $diaSeleccionado){
            ForEach(DiaSemana.allCases, id:\.self) { dia in
                Text(dia.rawValue)
            }
        }
        .pickerStyle(.segmented)
        
        
    }
}

#Preview {
    ejemploPicker()
}
