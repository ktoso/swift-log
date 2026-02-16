//===----------------------------------------------------------------------===//
//
// This source file is part of the Swift Logging API open source project
//
// Copyright (c) 2025 Apple Inc. and the Swift Logging API project authors
// Licensed under Apache License v2.0
//
// See LICENSE.txt for license information
// See CONTRIBUTORS.txt for the list of Swift Logging API project authors
//
// SPDX-License-Identifier: Apache-2.0
//
//===----------------------------------------------------------------------===//

import Benchmark
import BenchmarksFactory
import Foundation
import Logging

// Define a concrete error type for testing
struct TestError: Error {
    let code: Int
    let message: String
}

// A throwing function that always throws
@inline(never)
func throwingFunction() throws {
    throw TestError(code: 42, message: "Test error message")
}

public let benchmarks: @Sendable () -> Void = {
    let iterations = 1_000_000
    let metrics: [BenchmarkMetric] = [.instructions, .objectAllocCount]

    var loggerAny = Logger(label: "BenchmarkRunner_AnyError")
    loggerAny.handler = NoOpLogHandler(label: "NoOpLogHandler")
    loggerAny.logLevel = .error

    var loggerSome = Logger(label: "BenchmarkRunner_SomeError")
    loggerSome.handler = NoOpLogHandler(label: "NoOpLogHandler")
    loggerSome.logLevel = .error

    // Benchmark: Log with errorAnyError after catching an error
    Benchmark(
        "errorAnyError_with_caught_error",
        configuration: .init(
            metrics: metrics,
            maxIterations: iterations,
            thresholds: [
                .instructions: BenchmarkThresholds(
                    relative: [
                        .p90: 1.0
                    ]
                ),
                .objectAllocCount: BenchmarkThresholds(
                    absolute: [
                        .p90: 0
                    ]
                ),
            ]
        )
    ) { _ in
        do {
            try throwingFunction()
        } catch {
            loggerAny.errorAnyError("Operation failed", error: error)
        }
    }

    // Benchmark: Log with errorSomeError after catching an error
    Benchmark(
        "errorSomeError_with_caught_error",
        configuration: .init(
            metrics: metrics,
            maxIterations: iterations,
            thresholds: [
                .instructions: BenchmarkThresholds(
                    relative: [
                        .p90: 1.0
                    ]
                ),
                .objectAllocCount: BenchmarkThresholds(
                    absolute: [
                        .p90: 0
                    ]
                ),
            ]
        )
    ) { _ in
        do {
            try throwingFunction()
        } catch {
            loggerSome.errorSomeError("Operation failed", error: error)
        }
    }

    // Benchmark: Log with errorSomeError after catching an error
    Benchmark(
        "describe_error",
        configuration: .init(
            metrics: metrics,
            maxIterations: iterations,
            thresholds: [
                .instructions: BenchmarkThresholds(
                    relative: [
                        .p90: 1.0
                    ]
                ),
                .objectAllocCount: BenchmarkThresholds(
                    absolute: [
                        .p90: 0
                    ]
                ),
            ]
        )
    ) { _ in
        do {
            try throwingFunction()
        } catch {
            var combinedMetadata: Logger.Metadata = [:]
            combinedMetadata["error"] = "\(error)"
            combinedMetadata["error.type"] = "\(String(reflecting: type(of: error)))"
        }
    }

    Benchmark(
        "errorAnyError_with_nil",
        configuration: .init(
            metrics: metrics,
            maxIterations: iterations,
            thresholds: [
                .instructions: BenchmarkThresholds(
                    relative: [
                        .p90: 1.0
                    ]
                ),
                .objectAllocCount: BenchmarkThresholds(
                    absolute: [
                        .p90: 0
                    ]
                ),
            ]
        )
    ) { _ in
        loggerAny.errorAnyError("Operation completed")
    }

    // Note: errorSomeError with nil cannot be called without a concrete error type
    // because the generic parameter cannot be inferred. This is actually an important
    // API design difference between (any Error)? and (some Error)?

    // Benchmark: Log with errorAnyError with concrete error type directly
    Benchmark(
        "errorAnyError_with_concrete_error",
        configuration: .init(
            metrics: metrics,
            maxIterations: iterations,
            thresholds: [
                .instructions: BenchmarkThresholds(
                    relative: [
                        .p90: 1.0
                    ]
                ),
                .objectAllocCount: BenchmarkThresholds(
                    absolute: [
                        .p90: 0
                    ]
                ),
            ]
        )
    ) { _ in
        let error = TestError(code: 42, message: "Test error message")
        loggerAny.errorAnyError("Operation failed", error: error)
    }

    // Benchmark: Log with errorSomeError with concrete error type directly
    Benchmark(
        "errorSomeError_with_concrete_error",
        configuration: .init(
            metrics: metrics,
            maxIterations: iterations,
            thresholds: [
                .instructions: BenchmarkThresholds(
                    relative: [
                        .p90: 1.0
                    ]
                ),
                .objectAllocCount: BenchmarkThresholds(
                    absolute: [
                        .p90: 0
                    ]
                ),
            ]
        )
    ) { _ in
        let error = TestError(code: 42, message: "Test error message")
        loggerSome.errorSomeError("Operation failed", error: error)
    }
}
