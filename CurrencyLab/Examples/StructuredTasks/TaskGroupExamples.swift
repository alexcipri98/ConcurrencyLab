//
//  TaskGroupExamples.swift
//  CurrencyLab
//
//  Created by Alex Ciprian lopez on 17/12/25.
//

import Foundation

enum TaskGroupExamples {
    nonisolated static func now() -> String {
        String(format: "%.3f", Date().timeIntervalSince1970)
    }

    static func run() async {
        print("=== TaskGroup fan-out/fan-in start ===")
        await fanOutIn()
        print("=== TaskGroup fan-out/fan-in end ===\n")
    }

    static func fanOutIn() async {
        await withThrowingTaskGroup(of: Int.self) { group in
            for i in 1...6 {
                group.addTask {
                    print("Fetch \(i) - before sleep - Thread:", String(cString: __dispatch_queue_get_label(nil)), now())
                    try await Task.sleep(nanoseconds: UInt64(100_000_000 * i))
                    return i * 10
                }
            }
            var results = [Int]()
            do {
                for try await value in group {
                    results.append(value)
                    print("Got child result:", value)
                }
                print("Aggregated results:", results.sorted())
            } catch {
                print("One of the child taks threw an error: ", error)
            }
        }
    }

    // Lanzar concurrencia pero de 4 en 4
    static func throttledExample() async {
        print("=== TaskGroup Throttling start ===")
        let items = Array(1...20)
        let maxConcurrent = 4
        // Solo 4 tasks concurrentes a la vez
        await withTaskGroup(of: (Int,Int).self) { group in
            var iterator = items.makeIterator()
            for _ in 0..<maxConcurrent {
                if let i = iterator.next() {
                    group.addTask { await work(i) }
                }
            }

            // Cuando finaliza una task comienza la siguiente
            while let pair = await group.next() {
                print("Completed \(pair.0) -> \(pair.1)")
                if let next = iterator.next() {
                    group.addTask { await work(next) }
                }
            }
        }

        print("=== TaskGroup Throttling end ===")
    }

    static func work(_ i: Int) async -> (Int, Int) {
        try? await Task.sleep(nanoseconds: UInt64(1000_000_000))
        return (i, i * 100)
    }
}
