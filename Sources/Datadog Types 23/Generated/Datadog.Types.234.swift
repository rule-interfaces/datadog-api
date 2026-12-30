public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsJourneyScalarResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ProductAnalyticsScalarResponseAttributes
        public var id: String
        public let type: Datadog.ProductAnalyticsJourneyScalarResponseData.TypeValue

        public init(attributes: Datadog.ProductAnalyticsScalarResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .journeyScalarResponse
        }

        private init(attributes: Datadog.ProductAnalyticsScalarResponseAttributes, id: String, type: Datadog.ProductAnalyticsJourneyScalarResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ProductAnalyticsJourneyScalarResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ProductAnalyticsJourneyScalarResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case journeyScalarResponse = "journey_scalar_response"
    }
}
