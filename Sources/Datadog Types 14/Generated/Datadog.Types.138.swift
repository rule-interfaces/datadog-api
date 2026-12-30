public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpansAggregateResponseMetadata: Hashable, Sendable, JSON.Coded {
        public var elapsed: Int64?
        public var requestId: String?
        public var status: Datadog.SpansAggregateResponseMetadata.Status?
        public var warnings: [Datadog.SpansWarning]?

        public init(elapsed: Int64? = nil, requestId: String? = nil, status: Datadog.SpansAggregateResponseMetadata.Status? = nil, warnings: [Datadog.SpansWarning]? = nil) {
            self.elapsed = elapsed
            self.requestId = requestId
            self.status = status
            self.warnings = warnings
        }
    }
}

extension Datadog.SpansAggregateResponseMetadata.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "done": .done
            case "timeout": .timeout
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .done: "done"
        case .timeout: "timeout"
        case .other(let value): value
        }
    }
}

extension Datadog.SpansAggregateResponseMetadata {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case done
        case timeout
        case other(String)
    }
}
