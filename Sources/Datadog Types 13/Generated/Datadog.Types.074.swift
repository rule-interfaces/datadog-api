public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsRetentionListResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ProductAnalyticsRetentionListResponseAttributes
        public var id: String
        public let type: Datadog.ProductAnalyticsRetentionListResponseData.TypeValue

        public init(attributes: Datadog.ProductAnalyticsRetentionListResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .retentionListResponse
        }

        private init(attributes: Datadog.ProductAnalyticsRetentionListResponseAttributes, id: String, type: Datadog.ProductAnalyticsRetentionListResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ProductAnalyticsRetentionListResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ProductAnalyticsRetentionListResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case retentionListResponse = "retention_list_response"
    }
}
