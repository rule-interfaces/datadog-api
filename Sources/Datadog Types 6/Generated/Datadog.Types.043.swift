public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsSankeyResponseMeta: Hashable, Sendable, JSON.Coded {
        public var autoSampled: Bool?
        public var requestId: String?
        public var status: Datadog.ProductAnalyticsSankeyResponseMeta.Status?

        public init(autoSampled: Bool? = nil, requestId: String? = nil, status: Datadog.ProductAnalyticsSankeyResponseMeta.Status? = nil) {
            self.autoSampled = autoSampled
            self.requestId = requestId
            self.status = status
        }
    }
}

extension Datadog.ProductAnalyticsSankeyResponseMeta.Status {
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

extension Datadog.ProductAnalyticsSankeyResponseMeta {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case done
        case running
        case timeout
        case other(String)
    }
}
