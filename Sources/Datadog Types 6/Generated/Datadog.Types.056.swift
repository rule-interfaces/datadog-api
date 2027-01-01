public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMExclusionFilterUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var eventType: Datadog.RUMExclusionFilterUpdateAttributes.EventType?
        public var name: String?
        public var query: String?

        public init(enabled: Bool? = nil, eventType: Datadog.RUMExclusionFilterUpdateAttributes.EventType? = nil, name: String? = nil, query: String? = nil) {
            self.enabled = enabled
            self.eventType = eventType
            self.name = name
            self.query = query
        }
    }
}

extension Datadog.RUMExclusionFilterUpdateAttributes.EventType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "session": .session
            case "view": .view
            case "action": .action
            case "error": .error
            case "resource": .resource
            case "long_task": .longTask
            case "vital": .vital
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .session: "session"
        case .view: "view"
        case .action: "action"
        case .error: "error"
        case .resource: "resource"
        case .longTask: "long_task"
        case .vital: "vital"
        case .other(let value): value
        }
    }
}

extension Datadog.RUMExclusionFilterUpdateAttributes {
    public enum EventType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case session
        case view
        case action
        case error
        case resource
        case longTask
        case vital
        case other(String)
    }
}
