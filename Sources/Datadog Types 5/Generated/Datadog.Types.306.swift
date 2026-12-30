public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineQuotaProcessorLimit: Hashable, Sendable, JSON.Coded {
        public var enforce: Datadog.ObservabilityPipelineQuotaProcessorLimit.Enforce
        public var limit: Int64

        public init(enforce: Datadog.ObservabilityPipelineQuotaProcessorLimit.Enforce, limit: Int64) {
            self.enforce = enforce
            self.limit = limit
        }
    }
}

extension Datadog.ObservabilityPipelineQuotaProcessorLimit.Enforce {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bytes": .bytes
            case "events": .events
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bytes: "bytes"
        case .events: "events"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineQuotaProcessorLimit {
    public enum Enforce: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bytes
        case events
        case other(String)
    }
}
