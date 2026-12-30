public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlertEventCustomAttributes: Hashable, Sendable, JSON.Coded {
        public var status: Datadog.AlertEventCustomAttributes.Status
        public var custom: JSON?
        public var links: [Datadog.AlertEventCustomAttributesLinksItems]?
        public var priority: Datadog.AlertEventCustomAttributes.Priority?

        public init(
            status: Datadog.AlertEventCustomAttributes.Status,
            custom: JSON? = nil,
            links: [Datadog.AlertEventCustomAttributesLinksItems]? = nil,
            priority: Datadog.AlertEventCustomAttributes.Priority? = nil
        ) {
            self.status = status
            self.custom = custom
            self.links = links
            self.priority = priority
        }
    }
}

extension Datadog.AlertEventCustomAttributes.Priority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "1": ._1
            case "2": ._2
            case "3": ._3
            case "4": ._4
            case "5": ._5
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._1: "1"
        case ._2: "2"
        case ._3: "3"
        case ._4: "4"
        case ._5: "5"
        case .other(let value): value
        }
    }
}

extension Datadog.AlertEventCustomAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "warn": .warn
            case "error": .error
            case "ok": .ok
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .warn: "warn"
        case .error: "error"
        case .ok: "ok"
        case .other(let value): value
        }
    }
}

extension Datadog.AlertEventCustomAttributes {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1
        case _2
        case _3
        case _4
        case _5
        case other(String)
    }
}

extension Datadog.AlertEventCustomAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case warn
        case error
        case ok
        case other(String)
    }
}
