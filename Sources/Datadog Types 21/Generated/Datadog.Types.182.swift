public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsJourneyTimeseriesResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ProductAnalyticsTimeseriesResponseAttributes
        public var id: String
        public let type: Datadog.ProductAnalyticsJourneyTimeseriesResponseData.TypeValue

        public init(attributes: Datadog.ProductAnalyticsTimeseriesResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .journeyTimeseriesResponse
        }

        private init(attributes: Datadog.ProductAnalyticsTimeseriesResponseAttributes, id: String, type: Datadog.ProductAnalyticsJourneyTimeseriesResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ProductAnalyticsJourneyTimeseriesResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ProductAnalyticsJourneyTimeseriesResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case journeyTimeseriesResponse = "journey_timeseries_response"
    }
}
