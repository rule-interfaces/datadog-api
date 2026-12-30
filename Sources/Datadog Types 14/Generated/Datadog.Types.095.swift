public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityFindingsMeta: Hashable, Sendable, JSON.Coded {
        public var elapsed: Int64?
        public var page: Datadog.SecurityFindingsPage?
        public var requestId: String?
        public var status: Datadog.SecurityFindingsMeta.Status?

        public init(elapsed: Int64? = nil, page: Datadog.SecurityFindingsPage? = nil, requestId: String? = nil, status: Datadog.SecurityFindingsMeta.Status? = nil) {
            self.elapsed = elapsed
            self.page = page
            self.requestId = requestId
            self.status = status
        }
    }
}

extension Datadog.SecurityFindingsMeta.Status {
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

extension Datadog.SecurityFindingsMeta {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case done
        case timeout
        case other(String)
    }
}
