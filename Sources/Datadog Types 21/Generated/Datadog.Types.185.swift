public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsSankeyResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ProductAnalyticsSankeyResponseAttributes
        public var id: String
        public let type: Datadog.ProductAnalyticsSankeyResponseData.TypeValue

        public init(attributes: Datadog.ProductAnalyticsSankeyResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .sankeyResponse
        }

        private init(attributes: Datadog.ProductAnalyticsSankeyResponseAttributes, id: String, type: Datadog.ProductAnalyticsSankeyResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ProductAnalyticsSankeyResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ProductAnalyticsSankeyResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sankeyResponse = "sankey_response"
    }
}
