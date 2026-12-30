public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsRetentionGridResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ProductAnalyticsRetentionGridResponseAttributes
        public var id: String
        public let type: Datadog.ProductAnalyticsRetentionGridResponseData.TypeValue

        public init(attributes: Datadog.ProductAnalyticsRetentionGridResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .retentionGridResponse
        }

        private init(attributes: Datadog.ProductAnalyticsRetentionGridResponseAttributes, id: String, type: Datadog.ProductAnalyticsRetentionGridResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ProductAnalyticsRetentionGridResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ProductAnalyticsRetentionGridResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case retentionGridResponse = "retention_grid_response"
    }
}
