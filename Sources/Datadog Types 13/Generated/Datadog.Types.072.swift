public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsAnalyticsListResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ProductAnalyticsAnalyticsListResponseAttributes
        public var id: String
        public let type: Datadog.ProductAnalyticsAnalyticsListResponseData.TypeValue

        public init(attributes: Datadog.ProductAnalyticsAnalyticsListResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .listResponse
        }

        private init(attributes: Datadog.ProductAnalyticsAnalyticsListResponseAttributes, id: String, type: Datadog.ProductAnalyticsAnalyticsListResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ProductAnalyticsAnalyticsListResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ProductAnalyticsAnalyticsListResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case listResponse = "list_response"
    }
}
