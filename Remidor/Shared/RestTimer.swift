//
//  RestTimer.swift
//  Remidor
//
//  Created by n9ine on 21.12.2026.
//

import Foundation

/// The rest a row waits out before its details open, whether the pointer is resting on it or the arrow keys
/// are. One timing for the dropdown and the quick-add list.
@MainActor
enum RestTimer {
    /// True once the row has rested long enough: not right after scrolling, and not while a menu is open.
    /// Keeps waiting through either, and returns false if the task is cancelled.
    static func waitUntilRested() async -> Bool {
        while !Task.isCancelled {
            try? await Task.sleep(for: .milliseconds(750))
            if Task.isCancelled { return false }
            if ScrollActivity.shared.isIdle(for: 0.4), !MenuActivity.shared.isTracking { return true }
        }
        return false
    }
}
