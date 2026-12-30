public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsJourneyFunnelResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ProductAnalyticsJourneyFunnelResponseAttributes
        public var id: String
        public let type: Datadog.ProductAnalyticsJourneyFunnelResponseData.TypeValue

        public init(attributes: Datadog.ProductAnalyticsJourneyFunnelResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .funnelResponse
        }

        private init(attributes: Datadog.ProductAnalyticsJourneyFunnelResponseAttributes, id: String, type: Datadog.ProductAnalyticsJourneyFunnelResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ProductAnalyticsJourneyFunnelResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ProductAnalyticsJourneyFunnelResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case funnelResponse = "funnel_response"
    }
}
