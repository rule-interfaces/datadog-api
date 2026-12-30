public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorTrackingTrackedErrors: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var query: String
        public var source: Datadog.ErrorTrackingTrackedErrors.Source
        public var top: Datadog.ErrorTrackingIngestionTop

        public init(count: Int64, query: String, source: Datadog.ErrorTrackingTrackedErrors.Source, top: Datadog.ErrorTrackingIngestionTop) {
            self.count = count
            self.query = query
            self.source = source
            self.top = top
        }
    }
}

extension Datadog.ErrorTrackingTrackedErrors.Source {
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

extension Datadog.ErrorTrackingTrackedErrors {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case apm
        case logs
        case rum
        case llmobs
        case other(String)
    }
}
