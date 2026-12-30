public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMMetricResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var compute: Datadog.RUMMetricResponseCompute?
        public var eventType: Datadog.RUMMetricResponseAttributes.EventType?
        public var filter: Datadog.RUMMetricResponseFilter?
        public var groupBy: [Datadog.RUMMetricResponseGroupBy]?
        public var uniqueness: Datadog.RUMMetricResponseUniqueness?

        public init(
            compute: Datadog.RUMMetricResponseCompute? = nil,
            eventType: Datadog.RUMMetricResponseAttributes.EventType? = nil,
            filter: Datadog.RUMMetricResponseFilter? = nil,
            groupBy: [Datadog.RUMMetricResponseGroupBy]? = nil,
            uniqueness: Datadog.RUMMetricResponseUniqueness? = nil
        ) {
            self.compute = compute
            self.eventType = eventType
            self.filter = filter
            self.groupBy = groupBy
            self.uniqueness = uniqueness
        }
    }
}

extension Datadog.RUMMetricResponseAttributes.EventType {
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

extension Datadog.RUMMetricResponseAttributes {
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
