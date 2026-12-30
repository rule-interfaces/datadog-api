public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsJourneyScalarRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ProductAnalyticsJourneyScalarRequestAttributes
        public let type: Datadog.ProductAnalyticsJourneyScalarRequestData.TypeValue

        public init(attributes: Datadog.ProductAnalyticsJourneyScalarRequestAttributes) {
            self.attributes = attributes
            self.type = .formulaJourneyRequest
        }

        private init(attributes: Datadog.ProductAnalyticsJourneyScalarRequestAttributes, type: Datadog.ProductAnalyticsJourneyScalarRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.ProductAnalyticsJourneyScalarRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ProductAnalyticsJourneyScalarRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case formulaJourneyRequest = "formula_journey_request"
    }
}
