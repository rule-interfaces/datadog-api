public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsSankeyRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ProductAnalyticsSankeyRequestAttributes
        public let type: Datadog.ProductAnalyticsSankeyRequestData.TypeValue

        public init(attributes: Datadog.ProductAnalyticsSankeyRequestAttributes) {
            self.attributes = attributes
            self.type = .sankeyRequest
        }

        private init(attributes: Datadog.ProductAnalyticsSankeyRequestAttributes, type: Datadog.ProductAnalyticsSankeyRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.ProductAnalyticsSankeyRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ProductAnalyticsSankeyRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sankeyRequest = "sankey_request"
    }
}
