public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMExclusionFilterCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var enabled: Bool?
        public var eventType: Datadog.RUMExclusionFilterCreateAttributes.EventType?
        public var query: String?

        public init(name: String, enabled: Bool? = nil, eventType: Datadog.RUMExclusionFilterCreateAttributes.EventType? = nil, query: String? = nil) {
            self.name = name
            self.enabled = enabled
            self.eventType = eventType
            self.query = query
        }
    }
}

extension Datadog.RUMExclusionFilterCreateAttributes.EventType {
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

extension Datadog.RUMExclusionFilterCreateAttributes {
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
