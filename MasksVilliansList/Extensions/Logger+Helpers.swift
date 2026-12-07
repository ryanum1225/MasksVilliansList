//
//  Logger+Helpers.swift
//  GameDex
//
//  Created by Felipe Laso Marsetti on 2/4/26.
//

import OSLog

// Solution taken from:
// https://www.avanderlee.com/debugging/oslog-unified-logging/
//
// Lesson 24 — Marked `nonisolated` so loggers can be referenced from
// nonisolated networking code (HTTPClient, services). Without this, the
// project-wide MainActor default would pin the loggers to the main actor
// and off-main callers would fail strict-concurrency checks.

extension Logger {
    nonisolated private static let subsystem =
    Bundle.main.bundleIdentifier ?? ProcessInfo.processInfo.processName

    /// Logs at the application/general level.
    nonisolated static let application = Logger(subsystem: subsystem, category: "application")

    /// Logs inside SwiftUI views.
    nonisolated static let view = Logger(subsystem: subsystem, category: "view")

    /// Logs inside view models.
    nonisolated static let viewModel = Logger(subsystem: subsystem, category: "viewModel")
}
