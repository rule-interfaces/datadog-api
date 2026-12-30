public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorTrackingSkippedErrors: Hashable, Sendable, JSON.Coded {
        public var category: String
        public var count: Int64
        public var query: String
        public var reason: String
        public var source: Datadog.ErrorTrackingSkippedErrors.Source
        public var top: Datadog.ErrorTrackingIngestionTop

        public init(category: String, count: Int64, query: String, reason: String, source: Datadog.ErrorTrackingSkippedErrors.Source, top: Datadog.ErrorTrackingIngestionTop) {
            self.category = category
            self.count = count
            self.query = query
            self.reason = reason
            self.source = source
            self.top = top
        }
    }
}

extension Datadog.ErrorTrackingSkippedErrors.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "apm": .apm
            case "logs": .logs
            case "rum": .rum
            case "llmobs": .llmobs
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .apm: "apm"
        case .logs: "logs"
        case .rum: "rum"
        case .llmobs: "llmobs"
        case .other(let value): value
        }
    }
}

extension Datadog.ErrorTrackingSkippedErrors {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case apm
        case logs
        case rum
        case llmobs
        case other(String)
    }
}
