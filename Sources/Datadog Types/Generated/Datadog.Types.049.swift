public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsJourneyFunnelRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ProductAnalyticsJourneyFunnelRequestAttributes
        public let type: Datadog.ProductAnalyticsJourneyFunnelRequestData.TypeValue

        public init(attributes: Datadog.ProductAnalyticsJourneyFunnelRequestAttributes) {
            self.attributes = attributes
            self.type = .journeyRequest
        }

        private init(attributes: Datadog.ProductAnalyticsJourneyFunnelRequestAttributes, type: Datadog.ProductAnalyticsJourneyFunnelRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.ProductAnalyticsJourneyFunnelRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ProductAnalyticsJourneyFunnelRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case journeyRequest = "journey_request"
    }
}
