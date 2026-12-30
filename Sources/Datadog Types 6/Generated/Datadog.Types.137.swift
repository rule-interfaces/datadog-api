public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMRetentionFilterSuggestionAttributes: Hashable, Sendable, JSON.Coded {
        public var category: Datadog.RUMRetentionFilterSuggestionAttributes.Category
        public var eventType: Datadog.RUMRetentionFilterSuggestionAttributes.EventType
        public var name: String
        public var query: String
        public var sampleRate: Double
        public var source: Datadog.RUMRetentionFilterSuggestionAttributes.Source
        public var matchingRetentionFilterIds: [String]?
        public var retentionFilterToEditId: String?

        public init(
            category: Datadog.RUMRetentionFilterSuggestionAttributes.Category,
            eventType: Datadog.RUMRetentionFilterSuggestionAttributes.EventType,
            name: String,
            query: String,
            sampleRate: Double,
            source: Datadog.RUMRetentionFilterSuggestionAttributes.Source,
            matchingRetentionFilterIds: [String]? = nil,
            retentionFilterToEditId: String? = nil
        ) {
            self.category = category
            self.eventType = eventType
            self.name = name
            self.query = query
            self.sampleRate = sampleRate
            self.source = source
            self.matchingRetentionFilterIds = matchingRetentionFilterIds
            self.retentionFilterToEditId = retentionFilterToEditId
        }
    }
}

extension Datadog.RUMRetentionFilterSuggestionAttributes.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "dynamic-session-sampling": .dynamicSessionSampling
            case "errors": .errors
            case "slow-performance": .slowPerformance
            case "user-activity": .userActivity
            case "added-on-products": .addedOnProducts
            case "specific-versions": .specificVersions
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dynamicSessionSampling: "dynamic-session-sampling"
        case .errors: "errors"
        case .slowPerformance: "slow-performance"
        case .userActivity: "user-activity"
        case .addedOnProducts: "added-on-products"
        case .specificVersions: "specific-versions"
        case .other(let value): value
        }
    }
}

extension Datadog.RUMRetentionFilterSuggestionAttributes.EventType {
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
        case .other(let value): value
        }
    }
}

extension Datadog.RUMRetentionFilterSuggestionAttributes.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "static": .`static`
            case "dynamic": .dynamic
            case "edit": .edit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`static`: "static"
        case .dynamic: "dynamic"
        case .edit: "edit"
        case .other(let value): value
        }
    }
}

extension Datadog.RUMRetentionFilterSuggestionAttributes {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dynamicSessionSampling
        case errors
        case slowPerformance
        case userActivity
        case addedOnProducts
        case specificVersions
        case other(String)
    }
}

extension Datadog.RUMRetentionFilterSuggestionAttributes {
    public enum EventType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case session
        case view
        case action
        case error
        case resource
        case longTask
        case vital
        case operation
        case other(String)
    }
}

extension Datadog.RUMRetentionFilterSuggestionAttributes {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `static`
        case dynamic
        case edit
        case other(String)
    }
}
