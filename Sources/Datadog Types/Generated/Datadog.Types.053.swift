public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsRetentionGridRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ProductAnalyticsRetentionGridRequestAttributes
        public let type: Datadog.ProductAnalyticsRetentionGridRequestData.TypeValue

        public init(attributes: Datadog.ProductAnalyticsRetentionGridRequestAttributes) {
            self.attributes = attributes
            self.type = .retentionGridRequest
        }

        private init(attributes: Datadog.ProductAnalyticsRetentionGridRequestAttributes, type: Datadog.ProductAnalyticsRetentionGridRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.ProductAnalyticsRetentionGridRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ProductAnalyticsRetentionGridRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case retentionGridRequest = "retention_grid_request"
    }
}
