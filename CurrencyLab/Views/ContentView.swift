//
//  ContentView.swift
//  CurrencyLab
//
//  Created by Alex Ciprian lopez on 17/12/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationView {
            List {
                Section("Structured tasks") {
                    DemoButton(title: "Async-let example") { await AsyncLetExample.run() }
                    DemoButton(title: "Task group (fan-out/fan-in)") { await TaskGroupExamples.run() }
                    DemoButton(title: "Throttled Task Group") { await TaskGroupExamples.throttledExample() }
                    DemoButton(title: "Discarding task group") { await DiscardingGroupExample.run() }
                }

                Section("Unstructured / Detached & TaskLocal") {
                    DemoButton(title: "Unstructured Task example") { await UnstructuredTasksExample.run() }
                    DemoButton(title: "Detached Task example") { await DetachedTaskExample.run() }
                    DemoButton(title: "Task-local values example") { await TaskLocalExample.runDemo() }
                }

                Section("Cancellation & Priority") {
                    DemoButton(title: "Cancellation examples") { await CancellationExamples.run() }
                    DemoButton(title: "Priority escalation example") { await PriorityExample.run() }
                }

                Section("Logging & Tracing") {
                    DemoButton(title: "Logging example (SwiftLog)") { LoggingExample.runDemo() }
                    DemoButton(title: "Logging example with trace and debug") { LoggingExampleWithTraceAndDebug.run() }
                }
            }
            .navigationTitle("ConcurrencyLab")
            .listStyle(.insetGrouped)
        }
    }
}

struct DemoButton: View {
    let title: String
    let action: () async -> Void

    var body: some View {
        Button(title) {
            Task {
                await action()
            }
        }
    }
}
