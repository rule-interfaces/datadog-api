public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsJourneyListResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ProductAnalyticsJourneyListResponseAttributes
        public var id: String
        public let type: Datadog.ProductAnalyticsJourneyListResponseData.TypeValue

        public init(attributes: Datadog.ProductAnalyticsJourneyListResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .journeyListResponse
        }

        private init(attributes: Datadog.ProductAnalyticsJourneyListResponseAttributes, id: String, type: Datadog.ProductAnalyticsJourneyListResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ProductAnalyticsJourneyListResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ProductAnalyticsJourneyListResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case journeyListResponse = "journey_list_response"
    }
}
