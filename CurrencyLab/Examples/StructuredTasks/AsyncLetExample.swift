//
//  AsyncLetExample.swift
//  CurrencyLab
//
//  Created by Alex Ciprian lopez on 17/12/25.
//

import Foundation

enum AsyncLetExample {
    static func now() -> String {
        String(format: "%.3f", Date().timeIntervalSince1970)
    }

    static func run() async {
        print("=== Async-let example start ===")
        await example()
        print("=== Async-let example end ===\n")
    }

    static func fetch(_ id: Int) async throws -> Int {
        print("Fetch \(id) - before sleep - Thread:", String(cString: __dispatch_queue_get_label(nil)), now())
        try await Task.sleep(nanoseconds: UInt64(1000_000_000 * id))
        print("Fetch \(id) - after sleep - Thread:", String(cString: __dispatch_queue_get_label(nil)), now())
        return id * 2
    }

    static func example() async {
        do {
            async let a = try fetch(1)
            async let b = try fetch(2)
            // No se para la ejecución hasta el await
            print("Doing other work while two fetches proceed...")
            let (va, vb) = try await (a, b)
            print("Results:", va, vb)
        } catch {
            print("Error:", error)
        }
    }
}

// La gracia de esto es que los sleeps se ejecutan simultaneamente, si primero fuera uno y luego el otro, tardaría 3 segundos. pero solo tarda 2. (ver logs)
