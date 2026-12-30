public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsFormulaJourneyRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ProductAnalyticsFormulaJourneyRequestAttributes
        public let type: Datadog.ProductAnalyticsFormulaJourneyRequestData.TypeValue

        public init(attributes: Datadog.ProductAnalyticsFormulaJourneyRequestAttributes) {
            self.attributes = attributes
            self.type = .formulaJourneyRequest
        }

        private init(attributes: Datadog.ProductAnalyticsFormulaJourneyRequestAttributes, type: Datadog.ProductAnalyticsFormulaJourneyRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.ProductAnalyticsFormulaJourneyRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ProductAnalyticsFormulaJourneyRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case formulaJourneyRequest = "formula_journey_request"
    }
}
