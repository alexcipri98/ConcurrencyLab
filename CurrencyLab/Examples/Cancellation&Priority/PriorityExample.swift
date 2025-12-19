//
//  PriorityExample.swift
//  CurrencyLab
//
//  Created by Alex Ciprian lopez on 17/12/25.
//

import Foundation

enum PriorityExample {
    static func run() async {
        print("=== Priority example start ===")
        let parent = Task.detached(priority: .low) {
            await inner()
        }
        _ = await parent.result
        print("=== Priority example end ===\n")
    }

    static func inner() async {
        let child = Task {
            print("Child start - initial priority:", Task.currentPriority)
            for i in 0..<10 {
                print("Child loop \(i) - priority:", Task.currentPriority)
                try? await Task.sleep(nanoseconds: 200_000_000) // total ~2s
            }
            print("Child finished - final priority:", Task.currentPriority)
            return 42
        }

        let high = Task(priority: .high) {
            print("High-priority waiting for child (will escalate)...")
            let _ = await child.value
            print("High resumed (after child).")
        }

        _ = await high.result
        _ = await child.result
    }
}

/*
 En este ejemplo se empieza e ejecutar el código con prioridad low, primero entra al primer task y mientras se está ejecutando, en paralelo se ejecuta el segundo task.
 El primer task ha empezado con Low pero como el segundo, que es high, necesita el child.value, automaticamente el primero se convierte en high.
 */

/*
 Prioridades de mayor a menor:
    .high
    .userInitiated
    .medium
    .utility
    .low
    .background
 */
