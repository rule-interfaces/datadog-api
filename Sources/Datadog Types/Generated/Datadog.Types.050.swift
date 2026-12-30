public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsJourneyListRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ProductAnalyticsJourneyListRequestAttributes
        public let type: Datadog.ProductAnalyticsJourneyListRequestData.TypeValue

        public init(attributes: Datadog.ProductAnalyticsJourneyListRequestAttributes) {
            self.attributes = attributes
            self.type = .journeyListRequest
        }

        private init(attributes: Datadog.ProductAnalyticsJourneyListRequestAttributes, type: Datadog.ProductAnalyticsJourneyListRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.ProductAnalyticsJourneyListRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ProductAnalyticsJourneyListRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case journeyListRequest = "journey_list_request"
    }
}
