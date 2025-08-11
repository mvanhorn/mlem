//
//  SnapshotProviding.swift
//  MlemMiddleware
//
//  Created by Eric Andrews on 2025-08-11.
//

public protocol SnapshotProviding {
    associatedtype Upgraded
    
    /// Combines this snapshot with the given snapshot, returning the highest possible tier snapshot. Prefers this snapshot's values.
    func merge(with snapshot: Self) -> Self
}
