public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsFunnelRequest: Hashable, Sendable, JSON.Coded {
        public var query: Datadog.ProductAnalyticsFunnelQuery
        public let requestType: Datadog.ProductAnalyticsFunnelRequest.RequestType
        public var comparisonSegments: [String]?
        public var comparisonTime: Datadog.FunnelComparisonDuration?

        public init(query: Datadog.ProductAnalyticsFunnelQuery, comparisonSegments: [String]? = nil, comparisonTime: Datadog.FunnelComparisonDuration? = nil) {
            self.query = query
            self.comparisonSegments = comparisonSegments
            self.comparisonTime = comparisonTime
            self.requestType = .userJourneyFunnel
        }

        private init(
            query: Datadog.ProductAnalyticsFunnelQuery,
            requestType: Datadog.ProductAnalyticsFunnelRequest.RequestType,
            comparisonSegments: [String]?,
            comparisonTime: Datadog.FunnelComparisonDuration?
        ) {
            self.query = query
            self.requestType = requestType
            self.comparisonSegments = comparisonSegments
            self.comparisonTime = comparisonTime
        }
    }
}

extension Datadog.ProductAnalyticsFunnelRequest.RequestType {
    public var description: String { rawValue }
}

extension Datadog.ProductAnalyticsFunnelRequest {
    public enum RequestType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userJourneyFunnel = "user_journey_funnel"
    }
}
