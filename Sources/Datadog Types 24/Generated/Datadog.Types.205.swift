public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsAnalyticsRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var from: Int64
        public var query: Datadog.ProductAnalyticsAnalyticsQuery
        public var to: Int64
        public var enforcedExecutionType: Datadog.ProductAnalyticsAnalyticsRequestAttributes.EnforcedExecutionType?
        public var requestId: String?

        public init(
            from: Int64,
            query: Datadog.ProductAnalyticsAnalyticsQuery,
            to: Int64,
            enforcedExecutionType: Datadog.ProductAnalyticsAnalyticsRequestAttributes.EnforcedExecutionType? = nil,
            requestId: String? = nil
        ) {
            self.from = from
            self.query = query
            self.to = to
            self.enforcedExecutionType = enforcedExecutionType
            self.requestId = requestId
        }
    }
}

extension Datadog.ProductAnalyticsAnalyticsRequestAttributes.EnforcedExecutionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "simple": .simple
            case "background": .background
            case "trino-multistep": .trinoMultistep
            case "materialized-view": .materializedView
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .simple: "simple"
        case .background: "background"
        case .trinoMultistep: "trino-multistep"
        case .materializedView: "materialized-view"
        case .other(let value): value
        }
    }
}

extension Datadog.ProductAnalyticsAnalyticsRequestAttributes {
    public enum EnforcedExecutionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case simple
        case background
        case trinoMultistep
        case materializedView
        case other(String)
    }
}
