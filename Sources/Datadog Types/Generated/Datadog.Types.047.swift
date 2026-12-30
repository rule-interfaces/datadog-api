public import Datadog_Types_1
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsAnalyticsListRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ProductAnalyticsAnalyticsListRequestAttributes
        public let type: Datadog.ProductAnalyticsAnalyticsListRequestData.TypeValue

        public init(attributes: Datadog.ProductAnalyticsAnalyticsListRequestAttributes) {
            self.attributes = attributes
            self.type = .formulaAnalyticsExtendedListRequest
        }

        private init(attributes: Datadog.ProductAnalyticsAnalyticsListRequestAttributes, type: Datadog.ProductAnalyticsAnalyticsListRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.ProductAnalyticsAnalyticsListRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ProductAnalyticsAnalyticsListRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case formulaAnalyticsExtendedListRequest = "formula_analytics_extended_list_request"
    }
}
