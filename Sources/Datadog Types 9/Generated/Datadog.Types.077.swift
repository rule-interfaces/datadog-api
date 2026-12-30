public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CIAppResponseMetadata: Hashable, Sendable, JSON.Coded {
        public var elapsed: Int64?
        public var requestId: String?
        public var status: Datadog.CIAppResponseMetadata.Status?
        public var warnings: [Datadog.CIAppWarning]?

        public init(elapsed: Int64? = nil, requestId: String? = nil, status: Datadog.CIAppResponseMetadata.Status? = nil, warnings: [Datadog.CIAppWarning]? = nil) {
            self.elapsed = elapsed
            self.requestId = requestId
            self.status = status
            self.warnings = warnings
        }
    }
}

extension Datadog.CIAppResponseMetadata.Status {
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

extension Datadog.CIAppResponseMetadata {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case done
        case timeout
        case other(String)
    }
}
