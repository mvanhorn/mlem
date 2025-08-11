//
//  UpdateQueuable.swift
//  MlemMiddleware
//
//  Created by Eric Andrews on 2025-08-10.
//

public protocol UpdateQueueable {
    associatedtype BaseParent: AnyObject
    associatedtype UpgradeParent
    associatedtype Snapshot: SnapshotProviding
    
//    func updateParent(_ parent: BaseParent, with snapshot: AnySnapshot) async
}
