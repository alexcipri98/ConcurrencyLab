# 🧪 Swift Concurrency Lab

A complete **hands-on laboratory** to understand, test, visualize, and profile **Swift Concurrency**.

This project is designed to **observe how Swift concurrency actually behaves at runtime**, using real examples and Apple Instruments.

---

## 🚀 What This Lab Covers

This lab explores the behavior and mechanics of:

- `async let`
- **Task Groups**
- **Discarding Task Groups** (Swift 5.9+)
- **Unstructured Tasks**
- **Detached Tasks**
- `TaskPriority` & **priority escalation**
- **Cooperative cancellation**
- **Task-local values** (`@TaskLocal`)
- **SwiftLog**
- **Instruments profiling**
  - Swift Concurrency
  - Time Profiler
  - System Trace
  - Allocations

Each concept is **isolated in its own example**, so it can be executed, observed, and profiled independently.

---

## 🧱 Project Structure

```
Examples/
│
├─ AsyncLetExample.swift
├─ TaskGroupExamples.swift
├─ DiscardingGroupExample.swift
├─ UnstructuredTasksExample.swift
├─ DetachedTaskExample.swift
├─ CancellationExamples.swift
├─ PriorityExample.swift
├─ TaskLocalExample.swift
└─ LoggingExample.swift
```

The main view (`ContentView`) exposes **one button per example**, allowing you to trigger each demonstration on demand.

---

## 🎯 Purpose of This Lab

This project helps you:

- See how Swift tasks **actually execute**
- Understand **structured vs unstructured tasks**
- Visualize the **task tree** using Instruments
- Observe **priority inheritance & escalation**
- Confirm that `Task.detached` does **not inherit**:
  - Actor
  - Priority
  - Task-local values
- Understand how **TaskLocal values propagate**
- Compare memory usage between:
  - `TaskGroup`
  - `DiscardingTaskGroup`
- Study **cooperative cancellation**
- Observe executor / thread hopping
- Practice **SwiftLog** in a concurrent environment

> ⚠️ This project prioritizes **observability and understanding**, not performance optimization.

---

## 🧪 Included Examples

### 1️⃣ AsyncLetExample

Demonstrates:

- Parallelism using `async let`
- *Run-to-first-await* behavior
- Thread usage before and after suspension
- Independent task completion timing

📌 You’ll see tasks start on the **main thread** and later resume on **background QoS threads**.

---

### 2️⃣ TaskGroupExamples

Shows:

- Fan-out / fan-in parallel processing
- Result collection in completion order
- Bounded concurrency (worker throttling)
- Clear differences in Instruments

---

### 3️⃣ DiscardingGroupExample *(Swift 5.9+)*

Demonstrates `withDiscardingTaskGroup`:

- No result storage
- Immediate resource release
- Ideal for fire-and-forget workloads
- **Much lower memory usage** than `TaskGroup`

---

### 4️⃣ UnstructuredTasksExample

Key learnings:

- `Task {}` creates an **unstructured task**
- Not part of the parent task tree
- Does **not** inherit cancellation automatically
- Blocking APIs like `sleep()` freeze executor threads
- Only `Task.sleep` is cancellable

---

### 5️⃣ DetachedTaskExample

Shows:

- `Task.detached` does **not inherit**:
  - Actor
  - Priority
  - Task-local values
- Execution on non-main queues
- Manual cancellation
- OS QoS mapping of task priorities

---

### 6️⃣ CancellationExamples

Demonstrates:

- Cooperative cancellation
- Non-cooperative CPU-bound loops
- `Task.isCancelled`
- `Task.checkCancellation()`
- `withTaskCancellationHandler`

---

### 7️⃣ PriorityExample

Shows:

- Priority inheritance
- Automatic priority escalation
- A `.high` priority task elevating a `.low` priority child

Observable via:

- `Task.currentPriority`
- Instruments (resumption on higher-QoS threads)

---

### 8️⃣ TaskLocalExample

Demonstrates:

- `@TaskLocal` usage
- Propagation to structured child tasks
- Shadowing behavior
- No propagation to `Task.detached`
- Context & metadata propagation patterns

---

### 9️⃣ LoggingExample

Shows:

- SwiftLog integration
- Metadata usage
- Interaction between `TaskLocal` and structured logging
- Log visibility depending on level

---

## 🔬 Instruments Mini-Lab

This project is ideal for profiling **Swift Concurrency** using Instruments.

---

### A️⃣ Visualize Task Tree & Suspensions

**Instrument:** Swift Concurrency  
**Run:**
```swift
TaskGroupExamples.fanOutIn()
```

Observe:

- Task creation
- Suspensions (`await`)
- Continuations
- Parent / child hierarchy

---

### B️⃣ Memory Usage  
**TaskGroup vs DiscardingTaskGroup**

**Instrument:** Allocations  
**Run:**
```swift
DiscardingGroupExample.run()
TaskGroupExamples.fanOutIn()
```

Observe:

- Live bytes peak
- Persistent allocations
- Resource release timing

✅ *Discarding Task Groups use less memory and free earlier.*

---

### C️⃣ Real Task Priorities (QoS)

**Instrument:** System Trace  
**Run:**
```swift
PriorityExample.run()
```

Look for threads like:

```
com.apple.root.user-initiated-qos.cooperative   // high
com.apple.root.default-qos
com.apple.root.background-qos.cooperative      // low
```

Priority escalation becomes visible when tasks resume on higher-QoS threads.

---

### D️⃣ Cooperative vs Non-Cooperative Cancellation

**Instruments:** Time Profiler + Swift Concurrency  
**Run:**
```swift
CancellationExamples.run()
```

Observe:

- CPU usage after cancellation
- Task lifetime behavior

---

### E️⃣ Structured vs Unstructured Tasks

**Instruments:** System Trace + Swift Concurrency  
**Run:**
```swift
UnstructuredTasksExample.run()
DetachedTaskExample.run()
```

Compare:

- Actor inheritance
- Thread usage
- Cancellation behavior
- Task lifetime

---

## 🧠 Concepts Visualized

| Concept                     | Instruments Used                    |
|----------------------------|-------------------------------------|
| Parallelism                | Swift Concurrency, System Trace     |
| Suspension vs blocking     | Swift Concurrency, Time Profiler    |
| Actor inheritance          | System Trace                        |
| Task tree                  | Swift Concurrency                   |
| Priority escalation        | System Trace, logs                  |
| Cancellation               | Time Profiler                       |
| Task resumption            | Swift Concurrency                   |
| TaskLocal propagation      | Logs                                |
| Task creation overhead     | Time Profiler                       |
| Memory differences         | Allocations                         |

---

## 🛠 Requirements

- Xcode 15+
- iOS 17+ (Discarding Task Groups)
- macOS 14+ (if running on macOS)
- Basic knowledge of Swift Concurrency

---

## 🧩 Summary & Key Takeaways

This project demonstrates:

- How structured tasks form a **hierarchical task tree**
- How Task Groups implement fan-out / fan-in
- Why Discarding Task Groups reduce memory footprint
- Why unstructured tasks need manual cancellation
- How `Task.detached` creates true independence
- How priority escalation prevents priority inversion
- How TaskLocal values propagate contextual data
- How to **observe everything directly with Instruments**

> 🧠 The true value of this lab is **observability**:  
> you don’t just run concurrency examples — you *see exactly how Swift executes them*.

---

## 📄 License

Free for study and educational use.

# ConcurrencyLab
