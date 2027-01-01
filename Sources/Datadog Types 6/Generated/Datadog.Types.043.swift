public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsResponseMeta: Hashable, Sendable, JSON.Coded {
        public var requestId: String?
        public var status: Datadog.ProductAnalyticsResponseMeta.Status?

        public init(requestId: String? = nil, status: Datadog.ProductAnalyticsResponseMeta.Status? = nil) {
            self.requestId = requestId
            self.status = status
        }
    }
}

extension Datadog.ProductAnalyticsResponseMeta.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "done": .done
            case "running": .running
            case "timeout": .timeout
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .done: "done"
        case .running: "running"
        case .timeout: "timeout"
        case .other(let value): value
        }
    }
}

extension Datadog.ProductAnalyticsResponseMeta {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case done
        case running
        case timeout
        case other(String)
    }
}
