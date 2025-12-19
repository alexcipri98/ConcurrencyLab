//
//  UnstructuredTasksExample.swift
//  CurrencyLab
//
//  Created by Alex Ciprian lopez on 17/12/25.
//

import Foundation

enum UnstructuredTasksExample {
    static func run() async {
        print("=== Unstructured Task start ===")

        let t = Task {
            print("Unstructured child: start")
            try? await Task.sleep(nanoseconds: 8000_000_000)
            try Task.checkCancellation()
            Task {
                try? await Task.sleep(nanoseconds: 4000_000_000)
                print("This is another scope and it is not canceled")
            }
            print("Unstructured child: finished")
        }

        try? await Task.sleep(nanoseconds: 100_000_000)
        print("Cancelling unstructured child")
        t.cancel()

        _ = await t.result
        print("=== Unstructured Task end ===\n")
    }
}







// La única gracia de este ejemplo es ver que está en el main thread y que no hace el sleep de un segundo por la cancelación.

/*
ORDEN COMPLETO FINAL

 A — === Unstructured Task start ===

 C — Unstructured child: start

 D — Thread: ...

 E — Task.sleep entra en suspensión

 K — Padre duerme 0.1s

 L — Cancelling unstructured child

 M — cancel() → cancela sleep de t

 → E termina inmediatamente por cancelación

 F — Se crea el Task interno

 I — Unstructured child: finished

 J — Thread: ...

 N — _ = await t.result retorna

 O — === Unstructured Task end ===

 G — (10 segundos más tarde) suspensión del Task interno termina

 H — This is another scope and it is not canceled
 */
