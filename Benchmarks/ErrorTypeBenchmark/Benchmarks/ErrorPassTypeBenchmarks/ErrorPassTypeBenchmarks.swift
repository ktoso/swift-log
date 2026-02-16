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

    var loggerPassAny = Logger(label: "BenchmarkRunner_PassAnyError")
    loggerPassAny.handler = NoOpLogHandler(label: "NoOpLogHandler")
    loggerPassAny.logLevel = .error

    var loggerPassSome = Logger(label: "BenchmarkRunner_PassSomeError")
    loggerPassSome.handler = NoOpLogHandler(label: "NoOpLogHandler")
    loggerPassSome.logLevel = .error

    // Benchmark: Log with errorPassAnyError after catching an error
    Benchmark(
        "errorPassAnyError_with_caught_error",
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
            loggerPassAny.errorPassAnyError("Operation failed", error: error)
        }
    }

    // Benchmark: Log with errorPassSomeError after catching an error
    Benchmark(
        "errorPassSomeError_with_caught_error",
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
            loggerPassSome.errorPassSomeError("Operation failed", error: error)
        }
    }

    // Benchmark: Baseline - just describe the error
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
        "errorPassAnyError_with_nil",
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
        loggerPassAny.errorPassAnyError("Operation completed")
    }

    // Note: errorPassSomeError with nil cannot be called without a concrete error type
    // because the generic parameter cannot be inferred. This is actually an important
    // API design difference between (any Error)? and (some Error)?

    // Benchmark: Log with errorPassAnyError with concrete error type directly
    Benchmark(
        "errorPassAnyError_with_concrete_error",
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
        loggerPassAny.errorPassAnyError("Operation failed", error: error)
    }

    // Benchmark: Log with errorPassSomeError with concrete error type directly
    Benchmark(
        "errorPassSomeError_with_concrete_error",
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
        loggerPassSome.errorPassSomeError("Operation failed", error: error)
    }
}
