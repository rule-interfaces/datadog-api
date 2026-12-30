public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsRetentionListRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ProductAnalyticsRetentionListRequestAttributes
        public let type: Datadog.ProductAnalyticsRetentionListRequestData.TypeValue

        public init(attributes: Datadog.ProductAnalyticsRetentionListRequestAttributes) {
            self.attributes = attributes
            self.type = .retentionListRequest
        }

        private init(attributes: Datadog.ProductAnalyticsRetentionListRequestAttributes, type: Datadog.ProductAnalyticsRetentionListRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.ProductAnalyticsRetentionListRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ProductAnalyticsRetentionListRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case retentionListRequest = "retention_list_request"
    }
}
