//
//  UpdateQueueable.swift
//  MlemMiddleware
//
//  Created by Eric Andrews on 2025-08-11.
//

class PostUpdateQueueable {
    weak var parent: (any Post1Providing)?
    
    internal var lastVerifiedSnapshot: (any PostSnapshotProviding)?
}
