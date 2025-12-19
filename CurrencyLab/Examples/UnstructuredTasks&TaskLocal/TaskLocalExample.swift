//
//  TaskLocalExample.swift
//  CurrencyLab
//
//  Created by Alex Ciprian lopez on 17/12/25.
//

import Foundation

enum TaskLocalExample {
    @TaskLocal static var orderID: Int?

    static func runDemo() async {
        print("=== Task-Local demo start ===")

        await TaskLocalExample.$orderID.withValue(123) {
            print("In outer scope, orderID =", TaskLocalExample.orderID ?? -1)
            await child()
        }

        print("=== Task-Local demo end ===\n")
    }

    static func child() async {
        print("child sees orderID =", TaskLocalExample.orderID ?? -1)

        // Aquí NO se usa await porque el closure NO contiene operaciones async
        TaskLocalExample.$orderID.withValue(999) {
            print("child inner sees shadowed orderID =", TaskLocalExample.orderID ?? -1)
        }

        print("after shadowing, child sees orderID =", TaskLocalExample.orderID ?? -1)
    }
}
