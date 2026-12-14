//
//  Genero.swift
//  catalogoVideojuegos
//
//  Created by Alumne 2 on 2/11/26.
//

enum Genero: CaseIterable{
    case accion
    case aventura
    case rol
    case deportes
    case estrategia
    case simulacion
    case tactico

    var nombre: String{
        switch self{
        case .accion:
            "Acción"
        case .aventura:
            "Aventura"
        case .rol:
            "Rol"
        case .deportes:
            "Deportes"
        case .estrategia:
            "Estrategia"
        case .simulacion:
            "Simulación"
        case .tactico:
            "tactico"
        }
    }
    
    var icono: String{
        switch self{
        case .accion:
            "figure.boxing"
        case .aventura:
            "figure.hiking"
        case .rol:
            "tablecells"
        case .deportes:
            "figure.run"
        case .estrategia:
            "chart.xyaxis.line"
        case .simulacion:
            "gauge.open.with.lines.needle.67percent.and.arrowtriangle"
        case .tactico:
            "brain.fill"
            }
        }
    }
