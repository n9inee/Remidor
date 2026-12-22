//
//  RowSurface.swift
//  Remidor
//
//  Created by n9ine on 21.12.2026.
//

import SwiftUI

extension View {
    /// The rounded hover and keyboard highlight shared by reminder rows in the dropdown and the quick-add list.
    func rowSurface(highlighted: Bool, hovering: Bool) -> some View {
        background(RoundedRectangle(cornerRadius: 7).fill(highlighted ? Color.accentColor.opacity(0.18) : Color.primary.opacity(hovering ? 0.08 : 0)))
    }
}
