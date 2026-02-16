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

// MARK: - Logging methods with existential (any Error)? parameter passed to _log

extension Logger {
    /// Log a message at the 'trace' log level with an optional existential error passed to handler.
    @inlinable
    public func tracePassAnyError(
        _ message: @autoclosure () -> Logger.Message,
        error: (any Error)? = nil,
        metadata: @autoclosure () -> Logger.Metadata? = nil,
        source: @autoclosure () -> String? = nil,
        file: String = #fileID,
        function: String = #function,
        line: UInt = #line
    ) {
        #if !MaxLogLevelDebug && !MaxLogLevelInfo && !MaxLogLevelNotice && !MaxLogLevelWarning && !MaxLogLevelError && !MaxLogLevelCritical && !MaxLogLevelNone
        self._log(
            level: .trace,
            message(),
            metadata: metadata(),
            source: source(),
            error: error,
            file: file,
            function: function,
            line: line
        )
        #endif
    }

    /// Log a message at the 'debug' log level with an optional existential error passed to handler.
    @inlinable
    public func debugPassAnyError(
        _ message: @autoclosure () -> Logger.Message,
        error: (any Error)? = nil,
        metadata: @autoclosure () -> Logger.Metadata? = nil,
        source: @autoclosure () -> String? = nil,
        file: String = #fileID,
        function: String = #function,
        line: UInt = #line
    ) {
        #if !MaxLogLevelInfo && !MaxLogLevelNotice && !MaxLogLevelWarning && !MaxLogLevelError && !MaxLogLevelCritical && !MaxLogLevelNone
        self._log(
            level: .debug,
            message(),
            metadata: metadata(),
            source: source(),
            error: error,
            file: file,
            function: function,
            line: line
        )
        #endif
    }

    /// Log a message at the 'info' log level with an optional existential error passed to handler.
    @inlinable
    public func infoPassAnyError(
        _ message: @autoclosure () -> Logger.Message,
        error: (any Error)? = nil,
        metadata: @autoclosure () -> Logger.Metadata? = nil,
        source: @autoclosure () -> String? = nil,
        file: String = #fileID,
        function: String = #function,
        line: UInt = #line
    ) {
        #if !MaxLogLevelNotice && !MaxLogLevelWarning && !MaxLogLevelError && !MaxLogLevelCritical && !MaxLogLevelNone
        self._log(
            level: .info,
            message(),
            metadata: metadata(),
            source: source(),
            error: error,
            file: file,
            function: function,
            line: line
        )
        #endif
    }

    /// Log a message at the 'notice' log level with an optional existential error passed to handler.
    @inlinable
    public func noticePassAnyError(
        _ message: @autoclosure () -> Logger.Message,
        error: (any Error)? = nil,
        metadata: @autoclosure () -> Logger.Metadata? = nil,
        source: @autoclosure () -> String? = nil,
        file: String = #fileID,
        function: String = #function,
        line: UInt = #line
    ) {
        #if !MaxLogLevelWarning && !MaxLogLevelError && !MaxLogLevelCritical && !MaxLogLevelNone
        self._log(
            level: .notice,
            message(),
            metadata: metadata(),
            source: source(),
            error: error,
            file: file,
            function: function,
            line: line
        )
        #endif
    }

    /// Log a message at the 'warning' log level with an optional existential error passed to handler.
    @inlinable
    public func warningPassAnyError(
        _ message: @autoclosure () -> Logger.Message,
        error: (any Error)? = nil,
        metadata: @autoclosure () -> Logger.Metadata? = nil,
        source: @autoclosure () -> String? = nil,
        file: String = #fileID,
        function: String = #function,
        line: UInt = #line
    ) {
        #if !MaxLogLevelError && !MaxLogLevelCritical && !MaxLogLevelNone
        self._log(
            level: .warning,
            message(),
            metadata: metadata(),
            source: source(),
            error: error,
            file: file,
            function: function,
            line: line
        )
        #endif
    }

    /// Log a message at the 'error' log level with an optional existential error passed to handler.
    @inlinable
    public func errorPassAnyError(
        _ message: @autoclosure () -> Logger.Message,
        error: (any Error)? = nil,
        metadata: @autoclosure () -> Logger.Metadata? = nil,
        source: @autoclosure () -> String? = nil,
        file: String = #fileID,
        function: String = #function,
        line: UInt = #line
    ) {
        #if !MaxLogLevelCritical && !MaxLogLevelNone
        self._log(
            level: .error,
            message(),
            metadata: metadata(),
            source: source(),
            error: error,
            file: file,
            function: function,
            line: line
        )
        #endif
    }

    /// Log a message at the 'critical' log level with an optional existential error passed to handler.
    @inlinable
    public func criticalPassAnyError(
        _ message: @autoclosure () -> Logger.Message,
        error: (any Error)? = nil,
        metadata: @autoclosure () -> Logger.Metadata? = nil,
        source: @autoclosure () -> String? = nil,
        file: String = #fileID,
        function: String = #function,
        line: UInt = #line
    ) {
        #if !MaxLogLevelNone
        self._log(
            level: .critical,
            message(),
            metadata: metadata(),
            source: source(),
            error: error,
            file: file,
            function: function,
            line: line
        )
        #endif
    }
}
