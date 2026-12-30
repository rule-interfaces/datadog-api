public import Datadog_Types_1
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsAnalyticsRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ProductAnalyticsAnalyticsRequestAttributes
        public let type: Datadog.ProductAnalyticsAnalyticsRequestData.TypeValue

        public init(attributes: Datadog.ProductAnalyticsAnalyticsRequestAttributes) {
            self.attributes = attributes
            self.type = .formulaAnalyticsExtendedRequest
        }

        private init(attributes: Datadog.ProductAnalyticsAnalyticsRequestAttributes, type: Datadog.ProductAnalyticsAnalyticsRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.ProductAnalyticsAnalyticsRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ProductAnalyticsAnalyticsRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case formulaAnalyticsExtendedRequest = "formula_analytics_extended_request"
    }
}
