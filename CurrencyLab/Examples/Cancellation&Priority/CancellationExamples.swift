//
//  CancellationExamples.swift
//  CurrencyLab
//
//  Created by Alex Ciprian lopez on 17/12/25.
//

import Foundation

enum CancellationExamples {
    static func run() async {
        print("=== Cancellation examples start ===")
        await demoCheckCancellation()
        await demoCancellationHandler()
        print("=== Cancellation examples end ===\n")
    }

    static func demoCheckCancellation() async {
        let t = Task {
            do {
                for i in 0..<10 {
                    try Task.checkCancellation()
                    print("Working step", (i+1))
                    try await Task.sleep(nanoseconds: 100_000_000)
                }
            } catch {
                print("Task thrown due to cancellation:", error)
            }
        }

        try? await Task.sleep(nanoseconds: 250_000_000)
        print("Canceling task now")
        t.cancel()
        _ = await t.result
    }

    static func demoCancellationHandler() async {
        let t = Task {
            await withTaskCancellationHandler(
                operation: {
                    print("Operation waiting (suspended)...")
                    // Como la operación se suspende nunca se esperarán estos segundos
                    try? await Task.sleep(nanoseconds: 3000_000_000)
                    print("Operation resumed normally")
                },
                onCancel: {
                    print("Cancellation handler fired — close state machine")
                }
            )
        }

        try? await Task.sleep(nanoseconds: 100_000_000)
        print("Canceling the waiting task")
        t.cancel()
        _ = await t.result
    }
}
