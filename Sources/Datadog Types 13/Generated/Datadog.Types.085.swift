public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMRetentionFilterCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var eventType: Datadog.RUMRetentionFilterCreateAttributes.EventType
        public var name: String
        public var sampleRate: Double
        public var crossProductSampling: Datadog.RUMCrossProductSamplingCreate?
        public var enabled: Bool?
        public var query: String?

        public init(
            eventType: Datadog.RUMRetentionFilterCreateAttributes.EventType,
            name: String,
            sampleRate: Double,
            crossProductSampling: Datadog.RUMCrossProductSamplingCreate? = nil,
            enabled: Bool? = nil,
            query: String? = nil
        ) {
            self.eventType = eventType
            self.name = name
            self.sampleRate = sampleRate
            self.crossProductSampling = crossProductSampling
            self.enabled = enabled
            self.query = query
        }
    }
}

extension Datadog.RUMRetentionFilterCreateAttributes.EventType {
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

extension Datadog.RUMRetentionFilterCreateAttributes {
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
