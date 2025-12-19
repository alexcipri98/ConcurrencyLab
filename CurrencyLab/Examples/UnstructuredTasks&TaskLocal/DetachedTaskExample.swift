//
//  DetachedTaskExample.swift
//  CurrencyLab
//
//  Created by Alex Ciprian lopez on 17/12/25.
//

import Foundation

enum DetachedTaskExample {
    static func run() async {
        nonisolated func now() -> String {
            String(format: "%.3f", Date().timeIntervalSince1970)
        }

        print("=== Detached Task start ===", now())
        print("MainThread label:", String(cString: __dispatch_queue_get_label(nil)))

        let dt = Task.detached(priority: .background) {
            print("[dt] start - priority:", Task.currentPriority, "isCancelled:", Task.isCancelled, now())
            print("[dt] Thread:", String(cString: __dispatch_queue_get_label(nil)))
            try? await Task.sleep(nanoseconds: 10000_000_000)
            print("[dt] end   - priority:", Task.currentPriority, "isCancelled:", Task.isCancelled, now())
        }

        let dtm = Task.detached(priority: .high) {
            print("[dtm] start - priority:", Task.currentPriority, "isCancelled:", Task.isCancelled, now())
            print("[dtm] Thread:", String(cString: __dispatch_queue_get_label(nil)))
            try? await Task.sleep(nanoseconds: 10000_000_000)
            print("[dtm] end   - priority:", Task.currentPriority, "isCancelled:", Task.isCancelled, now())
        }

        // se cancela solo dt
        print("Main cancels dt", now())
        dt.cancel()

        _ = await dt.result
        _ = await dtm.result

        print("=== Detached Task end ===", now())
    }
}

// La gracia de este ejemplo es que el dtm empieza antes por su prioridad high.
// Pero el dt acaba antes, porque al cancelarse la operación, no espera 1s para acabar.
// Recomendación: Ver los tiempos en los logs
