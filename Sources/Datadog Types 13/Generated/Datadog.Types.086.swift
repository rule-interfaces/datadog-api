public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMRetentionFilterUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var crossProductSampling: Datadog.RUMCrossProductSamplingUpdate?
        public var enabled: Bool?
        public var eventType: Datadog.RUMRetentionFilterUpdateAttributes.EventType?
        public var name: String?
        public var query: String?
        public var sampleRate: Double?

        public init(
            crossProductSampling: Datadog.RUMCrossProductSamplingUpdate? = nil,
            enabled: Bool? = nil,
            eventType: Datadog.RUMRetentionFilterUpdateAttributes.EventType? = nil,
            name: String? = nil,
            query: String? = nil,
            sampleRate: Double? = nil
        ) {
            self.crossProductSampling = crossProductSampling
            self.enabled = enabled
            self.eventType = eventType
            self.name = name
            self.query = query
            self.sampleRate = sampleRate
        }
    }
}

extension Datadog.RUMRetentionFilterUpdateAttributes.EventType {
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
            case "operation": .operation
            case "execution_context": .executionContext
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
        case .operation: "operation"
        case .executionContext: "execution_context"
        case .other(let value): value
        }
    }
}

extension Datadog.RUMRetentionFilterUpdateAttributes {
    public enum EventType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case session
        case view
        case action
        case error
        case resource
        case longTask
        case vital
        case operation
        case executionContext
        case other(String)
    }
}
