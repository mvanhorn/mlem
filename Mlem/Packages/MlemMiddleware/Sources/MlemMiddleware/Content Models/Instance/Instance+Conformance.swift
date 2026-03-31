//
//  Instance+Conformance.swift
//  MlemMiddleware
//
//  Created by Eric Andrews on 2026-03-13.
//

import Foundation
import os

// MARK: CacheIdentifiable

public extension Instance {
    var cacheId: Int { id }
}

// MARK: ContentModel

// TODO: NOW remove this requirement from ContentModel
public extension Instance {
    static var tierNumber: Int = 4
}

// MARK: ContentIdentifiable

public extension Instance {
    static var modelTypeId: ContentType { .instance }
}

// MARK: Blockable

public extension Instance {
    var blockedValue: Bool { blocked } // TODO: NOW replace with RealizedValueProviding, maybe tighten this logic
    
    func updateBlocked(_ newValue: Bool, using foreignApi: ApiClient?, callback: ((Bool) -> Void)? = nil) {
        guard let api = foreignApi else {
            assertionFailure("Cannot update instance block without foreign API")
            callback?(false)
            return
        }
        
        Logger.dev.info("Using api \(String(describing: api.baseUrl))")
        
        let oldValue = blocked
        blocked = newValue
        
        Task {
            await updateQueue.addItem { properties in
                do {
                    try await api.repository.blockInstance(instanceId: self.instanceId, block: newValue)
                    Logger.dev.info("Blocked instance")
                    callback?(true)
                    if newValue {
                        api.blocks?.instances[self.actorId] = self.id
                    } else {
                        api.blocks?.instances.removeValue(forKey: self.actorId)
                    }
                    return properties
                } catch {
                    Logger.dev.info("Failed! \(error.localizedDescription)")
                    self.blocked = oldValue
                    callback?(false)
                    throw error
                }
            }
        }
    }
}

// MARK: Sharable

public extension Instance {
    var allResolvableUrls: [URL] { [url()] }
    
    func url() -> URL {
        actorId.url
    }
}
