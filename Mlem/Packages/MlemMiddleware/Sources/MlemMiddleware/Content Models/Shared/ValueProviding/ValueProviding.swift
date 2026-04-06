//
//  Untitled.swift
//  MlemMiddleware
//
//  Created by Eric Andrews on 2026-02-25.
//

/// Represents any member of the value providing family
public protocol ValueProviding<T> {
    associatedtype T
    
    var value: T? { get }
}

/// Represents a value that is guaranteed to be realized, but may need to be treated interchangeably with
/// other `ValueProviding`s
public protocol RealizedValueProviding<T>: ValueProviding {
    var realizedValue: T { get }
}

public enum AnyRealizedValueProviding<T: MergeableValue>: RealizedValueProviding {
    case simple(RealizedValue<T>)
    case synthetic(SyntheticRealizedValue<T>)
    
    public var value: T? {
        switch self {
        case let .simple(value): value.value
        case let .synthetic(value): value.value
        }
    }
    
    public var realizedValue: T {
        switch self {
        case let .simple(value): value.realizedValue
        case let .synthetic(value): value.realizedValue
        }
    }
}
