public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CIAppResponseMetadataWithPagination: Hashable, Sendable, JSON.Coded {
        public var elapsed: Int64?
        public var page: Datadog.CIAppResponsePage?
        public var requestId: String?
        public var status: Datadog.CIAppResponseMetadataWithPagination.Status?
        public var warnings: [Datadog.CIAppWarning]?

        public init(
            elapsed: Int64? = nil,
            page: Datadog.CIAppResponsePage? = nil,
            requestId: String? = nil,
            status: Datadog.CIAppResponseMetadataWithPagination.Status? = nil,
            warnings: [Datadog.CIAppWarning]? = nil
        ) {
            self.elapsed = elapsed
            self.page = page
            self.requestId = requestId
            self.status = status
            self.warnings = warnings
        }
    }
}

extension Datadog.CIAppResponseMetadataWithPagination.Status {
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

extension Datadog.CIAppResponseMetadataWithPagination {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case done
        case timeout
        case other(String)
    }
}
