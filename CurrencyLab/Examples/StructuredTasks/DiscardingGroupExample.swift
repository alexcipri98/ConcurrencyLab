//
//  DiscardingGroupExample.swift
//  CurrencyLab
//
//  Created by Alex Ciprian lopez on 17/12/25.
//

import Foundation

// Esto está guay verlo con los instruments de allocations y así ver que este ocupa muchas menos posiciones que el TaskGroupExample
enum DiscardingGroupExample {
    static func run() async {
        print("=== Discarding Group start ===")
        if #available(iOS 17.0, *) {
            // Se usa withDiscardingTaskGroup
            await withDiscardingTaskGroup { group in
                for i in 1...6 {
                    group.addTask {
                        try? await Task.sleep(nanoseconds: UInt64(100_000_000 * i))
                        print("Discarding child \(i) done")
                    }
                }
                // No se recogen ni almacenan resultados: son descartados inmediatamente al terminar.
            }
        } else {
            print("Discarding groups require Swift 5.9 / iOS 17+ — fallback example runs a normal group")
            await TaskGroupExamples.run()
        }
        print("=== Discarding Group end ===\n")
    }
}

// La gracia de usar withDiscardingTaskGroup es que las operaciones no devuelven un valor
// Por eso no ocupa espacio de memoria. Son simplemente operaciones que harán algo pero sin retornar nada.
