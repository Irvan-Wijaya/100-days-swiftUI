import Foundation

// MARK: - Overview
/// **Control Flow**
/// Control Flow determines the order in which code executes. Almost every application—from banking apps to games—relies on control flow to make decisions, repeat tasks, and respond to user interactions.
/// From an engineering perspective, choosing the right control flow improves readability, maintainability, and reduces logical bugs.


// ============================================================================
// PART 1: CONDITIONAL STATEMENTS (`if`, `switch`, & Ternary Operator)
// ============================================================================

// MARK: 1.1 Decision Making with `if`
/// `if` executes a block of code only when a condition evaluates to `true`.
///
/// Why?
/// - Handles dynamic decisions.
/// - Keeps business logic simple.
/// - Best for evaluating one or a few conditions.

let isLoggedIn = true

if isLoggedIn {
    print("Navigate to Home")
}

/// Multiple conditions
let balance = 2_000
let minimumBalance = 1_000

if balance >= minimumBalance {
    print("Transfer Allowed")
} else {
    print("Insufficient Balance")
}

/// Multiple branches
let score = 88
if score >= 90 {
    print("Excellent")
} else if score >= 75 {
    print("Passed")
} else {
    print("Failed")
}

// MARK: Why not use many else-if?
/// Long else-if chains become difficult to read and harder to maintain.

/// ✖️ Avoid
/*
if state == .idle {

} else if state == .loading {

} else if state == .success {

} else if state == .failure {

}
*/

/// Switch to a better control flow when you hit these 3 signs:
/// - Evaluating enums or fixed discrete values → Use `switch` for compiler exhaustiveness checks.
/// - Validating prerequisites at the start of a function → Use `guard` for early exit and flat, readable code (avoid nested "pyramid of doom").
/// - Assigning a simple value based on a condition → Use the ternary operator (`? :`) or an `if` expression instead of a mutable `var`.
///
/// Consider using `switch` instead.


// MARK: 1.2 `switch` Statements
/// `switch` compares a value against multiple known possibilities.
///
/// Why?
/// - Cleaner than long if-else chains.
/// - Required for many enum-based state machines.
/// - Compiler ensures every case is handled.

enum LoginState {
    case idle
    case loading
    case success
    case failure
}

let state = LoginState.loading

switch state {
case .idle:
    print("Idle")
case .loading:
    print("Loading...")
case .success:
    print("Success")
case .failure:
    print("Failed")
}

/// Unlike many other languages, Swift's switch does NOT fall through automatically.

// MARK: Exhaustiveness Checking
/// Swift requires every enum case to be handled.
/// If a new enum case is added, every switch must be updated. This prevents forgotten business logic and makes refactoring safer.


// MARK: 1.3 Ternary Conditional Operator
/// A shorthand form of if-else.
///
/// Syntax:
/// condition ? valueIfTrue : valueIfFalse

let age = 20
let message = age >= 18
    ? "Adult"
    : "Minor"

/// Why?
/// - Concise.
/// - Great for simple value selection.

// MARK: When NOT to use Ternary
/// ✖️ Avoid nested ternary operators.
let title = isLoading ? "Loading..." : hasError ? "Retry" : "Continue"
/// Prefer if-else when the logic becomes difficult to read.


// MARK: 1.4 Choosing the Right Tool
/// Use `if`
/// • Two or three conditions.
/// • Complex boolean expressions.
/// • Range checking.
/// • Independent conditions.
///
/// Use `switch`
/// • Multiple known cases.
/// • Enum values.
/// • Pattern matching.
/// • State management.
///
/// Use ternary
/// • Simple value assignment.
/// • One-line conditional expressions.
///
/// Avoid using ternary for complex business logic.


// MARK: 1.5 Engineering Perspective
/// Real-world examples:

/// Authentication
if isLoggedIn {
    print("Home Screen")
} else {
    print("Login Screen")
}

/// Permission Handling
let hasCameraPermission = false
if hasCameraPermission {
    print("Open Camera")
} else {
    print("Request Permission")
}

/// Rule of Thumb: `if-else` vs Ternary (`? :`)
/// - Use `if-else` when executing actions / side effects (e.g., calling functions, navigation).
/// - Use ternary (`? :`) ONLY when assigning or returning a single value. Ex: `let buttonTitle = hasCameraPermission ? "Open" : "Allow"`

/// Application State
switch state {
case .idle:
    break
case .loading:
    print("Show Spinner")
case .success:
    print("Display Data")
case .failure:
    print("Show Error")
}


// MARK: 1.6 Best Practices
/// 1. Prefer positive conditions (avoid double negatives with `!`).
/// ✖️ Harder to read:
// if !isGuest { ... } else { ... }

/// ✔️ Easier to read:
if isLoggedIn {
    print("Show Home")
} else {
    print("Show Login")
}

/// 2. Prefer early exits (`guard`) for complex functions to avoid nested "pyramid of doom".
/// (Covered in detail in Part 4.)

/// 3. Prefer `switch` when working with enums for compiler exhaustiveness checks.

/// 4. Keep conditions simple — extract complex boolean logic into a descriptive computed property.
/// ✖️ Hard to grasp the business intent at a glance:
// if age > 18 && hasPermission && !isSuspended && isVerified { ... }

/// ✔️ Self-documenting and reusable:
var canAccessFeature: Bool {
    age > 18 && hasPermission && !isSuspended && isVerified
}

if canAccessFeature {
    print("Open Feature")
}


// MARK: 1.7 Common Mistakes
/// ✖️ Comparing booleans with true/false.
// if isLoggedIn == true

/// ✔️
if isLoggedIn {

}

/// ✖️ Nested if statements that are too deep. Prefer early return (guard) or split logic into smaller functions.


// MARK: 1.8 Part 1 Summary
/*
if
────────────────────────────
- Best for simple decisions.
- Handles boolean expressions.
- Ideal for 2–3 conditions.

switch
────────────────────────────
- Best for multiple known cases.
- Perfect with enums.
- Compiler checks exhaustiveness.
- More maintainable than long else-if chains.

Ternary Operator
────────────────────────────
- Best for simple value assignment.
- Improves conciseness.
- Avoid nested ternary expressions.

Rule of Thumb
────────────────────────────
Need a simple decision?
→ if

Need to handle many known states?
→ switch

Need to assign one value based on one condition?
→ Ternary
*/


// ============================================================================
// PART 2: LOOP STATEMENTS (`for-in`, `.forEach`, `while`, `repeat-while`)
// ============================================================================
/// Loops repeatedly execute a block of code until a condition is met or every element in a collection has been processed.
///
/// Why?
/// - Eliminates repetitive code.
/// - Makes programs scalable.
/// - Essential for processing collections and API responses.
///
/// From an engineering perspective, loops are most commonly used for:
/// - Iterating Arrays, Dictionaries, and Sets.
/// - Processing JSON/API responses.
/// - Validating multiple inputs.
/// - Updating UI models.

// MARK: 2.1 `for-in` Loop
/// `for-in` iterates through every element in a collection.
///
/// Why?
/// - Safe.
/// - Readable.
/// - Preferred loop in modern Swift.
///
/// When?
/// - Processing Arrays.
/// - Processing Dictionaries.
/// - Processing Sets.
/// - Iterating ranges.

// MARK: Ranges
/// Closed Range (...)
for number in 1...5 {
    print(number)
}
/// Output: 1 2 3 4 5

/// Half-Open Range (..<)
for number in 1..<5 {
    print(number)
}
/// Output: 1 2 3 4

// MARK: Stride
/// 0, 5, 10 (`to`: excludes the end value; `through`: includes the end value)
for second in stride(from: 0, to: 10, by: 5) {
    print("Timer: \(second)s")
}
/// Output:
/// Timer: 0s
/// Timer: 5s

// MARK: Enumerated
/// Use `enumerated()` when both the index and element are required.
let fruits = ["Apple", "Banana", "Orange"]
for (index, fruit) in fruits.enumerated() {
    print("\(index): \(fruit)")
}

// MARK: Inline Filtering (`where`)
/// Filtering elements directly within the `for` line, without needing to write an `if` statement inside the block:
let scores = [60, 85, 92, 70]
for (index, score) in scores.enumerated() where score >= 80 {
    print("\(index): \(score)")
}
/// Output:
/// 1: 85
/// 2: 92

// MARK: Dictionary Iteration
let employee = [
    "Name": "Taylor",
    "Role": "iOS Engineer"
]
for (key, value) in employee {
    print("\(key): \(value)")
}

// MARK: Set Iteration
let languages: Set<String> = ["Swift", "Kotlin", "Java"]
for language in languages {
    print(language)
}
/// Note: Sets are unordered. The iteration order is not guaranteed.


// MARK: 2.2 `for-in` vs `.forEach`
/// Rule of Thumb: Always default to `for-in`. Use `.forEach` only at the end of functional chains.
///
/// 1. Use `for-in` when:
///    - You need `break` or `continue` to control loop execution.
///    - You need `return` to exit the enclosing function immediately.
///    - You want to filter directly using `where` (e.g., `for item in items where item.isValid`).
///
/// 2. Use `.forEach` when:
///    - Appending a side effect at the end of a chain (`.filter { ... }.map { ... }.forEach { ... }`).
///    - Passing an existing function directly as a closure (e.g., `emails.forEach(sendReceipt)`).
///    - Warning: `return` inside `.forEach` only skips the current iteration (like `continue`), NOT the outer function.

// MARK: Comparison: `for-in` vs `.forEach` (Skipping Items & `return` Behavior)
let rawScores = [80, -10, 95, -5, 100]

// 1. Using `for-in` (Recommended)
/// - `continue` skips the current item and moves to the next iteration.
/// - `return` exits the ENTIRE enclosing function immediately.
func processScoresWithForIn(_ scores: [Int]) {
    for score in scores {
        if score < 0 {
            continue // Skips -10 and -5, continues printing 95 and 100
        }
        print("Valid score: \(score)")
    }
    print("Finished processing all scores")
}

// 2. Using `.forEach`
/// - `continue` is a compile-time error.
/// - `return` ONLY exits the current closure call (behaves like `continue`), NOT the outer function.
func processScoresWithForEach(_ scores: [Int]) {
    scores.forEach { score in
        if score < 0 {
            return // Acts like `continue` — skips -10 and -5, still prints 95 and 100
        }
        print("Valid score: \(score)")
    }
    print("Finished processing all scores") // Still executes!
}


// MARK: 2.3 `while` Loop
/// `while` repeatedly executes a block while its condition remains true.
///
/// Why?
/// The number of iterations is unknown.
///
/// When?
/// Retry logic, Polling, Waiting for a condition.

var retryCount = 0
while retryCount < 3 {
    print("Retry API")
    retryCount += 1
}


// MARK: 2.4 `repeat-while` Loop
/// `repeat-while` executes the body first, then checks the condition. It always executes at least once.

var number = 5
repeat {
    print(number)
} while number < 3
/// Output: 5


// MARK: 2.5 Choosing the Right Loop
/// `for-in`
/// • Preferred loop in Swift.
/// • Iterating collections.
/// • Known number of iterations.
///
/// `while`
/// • Unknown number of iterations.
/// • Waiting for a condition.
/// • Retry logic.
///
/// `repeat-while`
/// • Execute at least once.
/// • Rarely used.


// MARK: 2.6 Engineering Perspective
/// Example 1: Displaying a transaction list.
let transactions = ["Transfer", "Top Up", "Payment"]

for transaction in transactions {
    print(transaction)
}

/// Example 2: Retry API request.
var attempts = 0
while attempts < 3 {
    print("Calling API...")
    attempts += 1
}

/// Example 3: Skip invalid records.
let recordScores = [
    80,
    -1,
    95,
    -1,
    100
]

for score in recordScores {
    if score < 0 {
        continue
    }
    print(score)
}


// MARK: 2.7 Best Practices
/// ✔️ Prefer `for-in` over index-based loops.
for fruit in fruits {
    print(fruit)
}

/// Better than:
/*
for i in 0..<fruits.count {
    print(fruits[i])
}
*/
/// unless the index is actually needed.

/// ✔️ Use `enumerated()` when both index and value are required.
/// ✔️ Prefer meaningful variable names.
for transaction in transactions {

}

/// Better than:
/*
for item in transactions {

}
*/

/// ✔️ Keep loop bodies small.
/// If the loop becomes too complex, move the logic into a separate function.


// MARK: 2.8 Common Mistakes
/// ✖️ Infinite Loop
/*
while true {

}
*/
/// Always ensure the condition eventually becomes false.

/// ✖️ Off-by-one Error -> Index out of range
/*
for i in 0...fruits.count {

}
*/
/// This crashes because the last valid index is `count - 1`.
/// Prefer iterating directly over the collection.


// ============================================================================
// PART 3: LOOP CONTROL STATEMENTS (`break`, `continue`, vs `return`)
// ============================================================================
/// Loop control statements alter the normal execution flow of loops.

// MARK: 3.1 `break`
/// `break` immediately exits the current loop.
///
/// When?
/// - Stop searching once the target is found.
/// - Exit early to improve performance.

for number in 1...10 {
    if number == 5 {
        break
    }
    print(number)
}
/// Output: 1, 2, 3, 4


// MARK: 3.2 `continue`
/// `continue` skips the current iteration and moves directly to the next one.
///
/// When?
/// - Skip invalid data while continuing to process the remaining elements.

for number in 1...5 {
    if number == 3 {
        continue
    }
    print(number)
}
/// Output: 1, 2, 4, 5


// MARK: 3.3 Comparison: `continue`, `break`, vs `return`
/// - `continue`: Skips the CURRENT iteration and moves to the next item.
/// - `break`: Terminates the ENTIRE loop and continues executing code AFTER the loop.
/// - `return`: Exits the ENTIRE enclosing function immediately (code after the loop will NOT run).

let numbers = [1, 2, 3, 4, 5]

// 1. `continue` — Skip a specific item
func demoContinue() {
    for number in numbers {
        if number == 3 {
            continue // Skips 3, continues with 4 and 5
        }
        print(number) // Prints: 1, 2, 4, 5
    }
    print("Done") // Runs
}

// 2. `break` — Stop the loop early
func demoBreak() {
    for number in numbers {
        if number == 3 {
            break // Exits the loop at 3
        }
        print(number) // Prints: 1, 2
    }
    print("Done") // Runs (loop stopped, but function continues)
}

// 3. `return` — Exit the entire function early
func demoReturn() {
    for number in numbers {
        if number == 3 {
            return // Exits `demoReturn()` immediately at 3
        }
        print(number) // Prints: 1, 2
    }
    print("Done") // NEVER runs
}


// MARK: 3.4 Part 2 & 3 Summary (Loops & Control Statements)
/*
for-in - Preferred loop in Swift, best for collections, and safe and readable.

while - Unknown number of iterations (Retry and polling).

repeat-while - Executes at least once (rarely used).

break - Immediately exits the loop.

continue - Skips the current iteration.

return - Exits the entire enclosing function immediately.

Rule of Thumb
────────────────────────────
Processing a collection?
→ for-in

Waiting until a condition changes?
→ while

Need to execute once before checking?
→ repeat-while

Need to stop the loop immediately?
→ break

Need to skip one iteration?
→ continue
*/


// ============================================================================
// PART 4: OPTIONAL BINDING & PATTERN MATCHING
// ============================================================================
/// Optional Binding safely unwraps an Optional value. It combines two operations:
/// 1. Check whether the Optional contains a value.
/// 2. Bind the unwrapped value to a new constant.
///
/// Common forms:
/// - `if let`
/// - `guard let`
///
/// Why?
/// Optionals may contain a value or `nil`. Swift prevents direct access to an Optional's underlying value until the possibility of `nil` has been handled.

// MARK: 4.1 `if let`
/// Use `if let` when the logic should execute only when the Optional contains a value.

let username: String? = "John"
if let username {
    print("Welcome \(username)")
}
/// Inside the block, `username` is a `String`, not a `String?`.

/// Handle both possibilities:
if let username {
    print("Welcome \(username)")
} else {
    print("Username is unavailable")
}

// MARK: Multiple Optional Bindings
let token: String? = "abc123"
let userID: String? = "USER-001"

if let token, let userID {
    print("Token:", token)
    print("User ID:", userID)
}

// MARK: Optional Binding with Conditions
let optionalAge: Int? = 24
if let optionalAge, optionalAge >= 18 {
    print("User is an adult")
}


// MARK: 4.2 `guard let`
/// Use `guard let` when a value is required for the current scope to continue.
/// If the condition fails, the `else` block must exit the current scope.

func submitTransfer(token: String?) {
    guard let token else {
        return
    }
    print("Submitting transfer with token:", token)
}
/// After the guard succeeds, `token` remains available throughout the rest of the function.

// 1. `guard let` STYLE -> The block inside `else` handles the FAILURE CASE (what we do NOT want)
guard let token, !token.isEmpty else {
    // ✖️ FAILURE CASE (enters here if token is nil or empty)
    return
}
// ✔️ SUCCESS CASE (continues downward if valid)
processTransfer(token)


// 2. `if let` STYLE -> The block inside `if` handles the SUCCESS CASE (what we WANT)
if let token, !token.isEmpty {
    // ✔️ SUCCESS CASE (enters here if token exists and is not empty)
    processTransfer(token)
} else {
    // ✖️ FAILURE CASE (optional, enters here if token is nil or empty)
}

// MARK: Why `guard`?
/// `guard` is especially useful for validating prerequisites at the beginning of a function. It prevents deeply nested `if` statements.
func processPayment(token: String?, amount: Decimal?, accountID: String?) {
    guard let token else {
        return
    }

    guard let amount,
          amount > 0 else {
        return
    }

    guard let accountID else {
        return
    }

    // Main business logic remains flat
    print("Payment:", token, amount, accountID)
}

// MARK: Industry Example - Networking
func handleResponse(data: Data?, response: URLResponse?, error: Error?) {
    guard error == nil else {
        print("Network error")
        return
    }

    guard let response = response as? HTTPURLResponse else {
        print("Invalid response")
        return
    }

    guard response.statusCode == 200 else {
        print("Server returned:", response.statusCode)
        return
    }

    guard let data else {
        print("Empty response")
        return
    }

    decode(data)
}

// MARK: `if let` vs `guard let`
/// `if let`: "If the value exists, execute this logic."
if let imageURL {
    imageView.load(imageURL)
}

/// `guard let`: "This value is required. If it is unavailable, stop."
guard let imageURL else {
    return
}
imageView.load(imageURL)


// MARK: 4.3 Nil-Coalescing (`??`)
/// Use `??` when a simple fallback value is sufficient.

let displayName = username ?? "Guest"
/// Rule: Need a block of logic?
/// → `if let` / `guard let`
///
/// Need a simple fallback value?
/// → `??`

/*
Example:
if let username {
    showWelcomeScreen(username)
} else {
    showLoginScreen()
}

The two paths have different behavior, so `if let` is appropriate.

But:
let displayName = username ?? "Guest"
Only a fallback value is needed, so nil-coalescing is simpler.
*/


// MARK: 4.4 `if case`
/// `if case` is useful for matching a specific enum case and extracting its associated value.
enum AuthState {
    case idle
    case loading
    case success(String)
    case failure(Error)
}

// Scenario 1: `authState` is `.loading`
let state1 = AuthState.loading
if case let .success(username) = state1 {
    // ✖️ not running (because the case `.loading`, not `.success`)
    print(username)
}

// Scenario 2: `authState` is `.success("John")`
let state2 = AuthState.success("John")
if case let .success(username) = state2 {
    // ✔️ run! Case match with `.success`, and `"John"` automatic store into `username`
    print("Logged in as:", username)
}


// MARK: 4.5 `guard case`
/// `guard case` works similarly, but exits early if the pattern doesn't match.
/// Validation: is the state `.success`? Continue : return.
func handleLogin(state: AuthState) {
    guard case let .success(username) = state else {
        return // << FALSE condition, if status is .idle, .loading, or .failure (not .success)
    }
    print("Continue with:", username)
}

// MARK: 4.6 `guard` Exit Control Statements: `continue`, `break`, `return`, & `throw`
/// Every `guard` statement MUST exit its current scope in the `else` block using one of these 4 keywords:
///
/// 1. `continue` (Inside a loop)
///    - Skips the CURRENT iteration and jumps directly to the next item in the loop.
/// 2. `break` (Inside a loop or switch)
///    - Terminates the ENTIRE loop immediately, then continues executing code AFTER the loop.
/// 3. `return` (Inside a function or closure)
///    - Exits the ENTIRE enclosing function normally (code after the loop will NOT run).
/// 4. `throw` (Inside a `throws` function)
///    - Exits the ENTIRE enclosing function immediately and reports a specific `Error` to the caller.


// Unified Example Combining All Four
enum BatchError: Error {
    case unauthorized
}

func processTransactions(token: String?, rawAmounts: [Double?]) throws {
    // 1. `throw` — Missing required auth token -> stops function & throws an error
    guard let token, !token.isEmpty else {
        throw BatchError.unauthorized
    }

    for amount in rawAmounts {
        // 2. `continue` — Nil item -> skips ONLY this item, moves to the next item
        guard let amount else {
            print("Skipped nil entry")
            continue
        }

        // 3. `return` — Critical fraud trigger (0) -> exits the ENTIRE function immediately
        guard amount != 0 else {
            print("Zero-amount fraud detected. Aborting entire function.")
            return
        }

        // 4. `break` — Negative number -> stops the LOOP, then runs code after the loop
        guard amount > 0 else {
            print("Corrupt negative data (\(amount)). Stopping loop.")
            break
        }

        print("Processed: \(amount)")
    }

    // Runs after loop finishes naturally or via `break` (NEVER runs if `return` or `throw` triggered)
    print("Batch finished.")
}


// Case-by-Case Output Simulation

// Case A: `throw` triggered (token is nil)
try? processTransactions(token: nil, rawAmounts: [100, 200])
// Output: (Nothing printed; throws `BatchError.unauthorized` immediately)

// Case B: `continue` and `break` triggered
try? processTransactions(token: "VALID_TOKEN", rawAmounts: [100, nil, 250, -50, 500])
// Output:
// Processed: 100.0
// Skipped nil entry
// Processed: 250.0
// Corrupt negative data (-50.0). Stopping loop.
// Batch finished.        <-- Runs because `break` only exited the loop, not the function! (500 is skipped)

// Case C: `return` triggered (amount is 0)
try? processTransactions(token: "VALID_TOKEN", rawAmounts: [100, 0, 250])
// Output:
// Processed: 100.0
// Zero-amount fraud detected. Aborting entire function.
// ("Batch finished." is NOT printed because `return` exited the entire function!)


// MARK: 4.7 Engineering Perspective
/// Prefer `if let` when:
/// - Both success and failure paths are meaningful.
/// - The value is only needed inside a specific block.
///
/// Prefer `guard let` when:
/// - The value is required for the rest of the scope.
/// - Failure means the current operation cannot continue.
/// - Multiple prerequisites need validation.
/// - You want to avoid nested control flow.
///
/// Prefer `??` when:
/// - A simple fallback value is enough.
///
/// Prefer `if case` / `guard case` when:
/// - Working with enums and pattern matching.


// MARK: 4.8 Common Mistakes
/// Avoid unnecessary force unwrapping:
// let name = username!

/// Prefer:
if let username {
    print(username)
}

/// Avoid deeply nested Optional Binding:
/*
if let user {
    if let account {
        if let token {
            performTransfer()
        }
    }
}
*/

/// Prefer early exits:
guard let user else {
    return
}

guard let account else {
    return
}

guard let token else {
    return
}

performTransfer()


// MARK: 4.9 Part 4 Summary
/*
Optional Binding
────────────────────────────
Safely extracts a value from an Optional.

if let
────────────────────────────
Use when:
• The value may or may not exist.
• Different success/failure behavior is required.
• The value is only needed inside a block.

guard let
────────────────────────────
Use when:
• The value is required to continue.
• Failure should exit early.
• Multiple prerequisites need validation.

?? (Nil Coalescing)
────────────────────────────
Use when:
• A simple fallback value is enough.

if case / guard case
────────────────────────────
Use when:
• Matching specific enum cases.
• Extracting associated values.

Rule of Thumb
────────────────────────────
Need the value only inside a branch?
→ if let

Need the value for the rest of the scope?
→ guard let

Need a fallback value?
→ ??

Need to match an enum case?
→ if case / guard case
*/
