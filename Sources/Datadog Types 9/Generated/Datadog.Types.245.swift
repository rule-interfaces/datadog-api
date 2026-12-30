public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlertEventAttributes: Hashable, Sendable, JSON.Coded {
        public var aggregationKey: String?
        public var custom: JSON?
        public var evt: Datadog.EventSystemAttributes?
        public var links: [Datadog.AlertEventAttributesLinksItem]?
        public var priority: Datadog.AlertEventAttributes.Priority?
        public var service: String?
        public var status: Datadog.AlertEventAttributes.Status?
        public var timestamp: Int64?
        public var title: String?

        public init(
            aggregationKey: String? = nil,
            custom: JSON? = nil,
            evt: Datadog.EventSystemAttributes? = nil,
            links: [Datadog.AlertEventAttributesLinksItem]? = nil,
            priority: Datadog.AlertEventAttributes.Priority? = nil,
            service: String? = nil,
            status: Datadog.AlertEventAttributes.Status? = nil,
            timestamp: Int64? = nil,
            title: String? = nil
        ) {
            self.aggregationKey = aggregationKey
            self.custom = custom
            self.evt = evt
            self.links = links
            self.priority = priority
            self.service = service
            self.status = status
            self.timestamp = timestamp
            self.title = title
        }
    }
}

extension Datadog.AlertEventAttributes.Priority {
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

extension Datadog.AlertEventAttributes.Status {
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

extension Datadog.AlertEventAttributes {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1
        case _2
        case _3
        case _4
        case _5
        case other(String)
    }
}

extension Datadog.AlertEventAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case warn
        case error
        case ok
        case other(String)
    }
}
