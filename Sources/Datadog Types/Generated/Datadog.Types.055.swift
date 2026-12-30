public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsFormulaRetentionRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ProductAnalyticsFormulaRetentionRequestAttributes
        public let type: Datadog.ProductAnalyticsFormulaRetentionRequestData.TypeValue

        public init(attributes: Datadog.ProductAnalyticsFormulaRetentionRequestAttributes) {
            self.attributes = attributes
            self.type = .formulaRetentionRequest
        }

        private init(attributes: Datadog.ProductAnalyticsFormulaRetentionRequestAttributes, type: Datadog.ProductAnalyticsFormulaRetentionRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.ProductAnalyticsFormulaRetentionRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ProductAnalyticsFormulaRetentionRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case formulaRetentionRequest = "formula_retention_request"
    }
}
