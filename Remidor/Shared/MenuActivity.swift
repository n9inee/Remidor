//
//  MenuActivity.swift
//  Remidor
//
//  Created by n9ine on 21.12.2026.
//

import AppKit

/// Knows when a menu is open, so rows don't change size under it while it is being shown or used.
@MainActor
final class MenuActivity {
    static let shared = MenuActivity()

    private var openMenus = Set<ObjectIdentifier>()
    private var observers: [NSObjectProtocol] = []

    /// Whether any menu is open or tracking the mouse.
    var isTracking: Bool { !openMenus.isEmpty }

    private init() {
        let center = NotificationCenter.default
        observers.append(center.addObserver(forName: NSMenu.didBeginTrackingNotification, object: nil, queue: .main) { [weak self] notification in
            MainActor.assumeIsolated {
                guard let menu = notification.object as AnyObject? else { return }
                self?.openMenus.insert(ObjectIdentifier(menu))
            }
        })
        observers.append(center.addObserver(forName: NSMenu.didEndTrackingNotification, object: nil, queue: .main) { [weak self] notification in
            MainActor.assumeIsolated {
                guard let menu = notification.object as AnyObject? else { return }
                self?.openMenus.remove(ObjectIdentifier(menu))
            }
        })
    }
}
