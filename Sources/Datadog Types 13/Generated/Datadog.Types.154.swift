public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMRetentionFilterAttributes: Hashable, Sendable, JSON.Coded {
        public var crossProductSampling: Datadog.RUMCrossProductSampling?
        public var enabled: Bool?
        public var eventType: Datadog.RUMRetentionFilterAttributes.EventType?
        public var name: String?
        public var query: String?
        public var sampleRate: Double?
        public var track: Datadog.RUMRetentionFilterAttributes.Track?

        public init(
            crossProductSampling: Datadog.RUMCrossProductSampling? = nil,
            enabled: Bool? = nil,
            eventType: Datadog.RUMRetentionFilterAttributes.EventType? = nil,
            name: String? = nil,
            query: String? = nil,
            sampleRate: Double? = nil,
            track: Datadog.RUMRetentionFilterAttributes.Track? = nil
        ) {
            self.crossProductSampling = crossProductSampling
            self.enabled = enabled
            self.eventType = eventType
            self.name = name
            self.query = query
            self.sampleRate = sampleRate
            self.track = track
        }
    }
}

extension Datadog.RUMRetentionFilterAttributes.EventType {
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

extension Datadog.RUMRetentionFilterAttributes.Track {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "rum": .rum
            case "product_analytics": .productAnalytics
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rum: "rum"
        case .productAnalytics: "product_analytics"
        case .other(let value): value
        }
    }
}

extension Datadog.RUMRetentionFilterAttributes {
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

extension Datadog.RUMRetentionFilterAttributes {
    public enum Track: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rum
        case productAnalytics
        case other(String)
    }
}
