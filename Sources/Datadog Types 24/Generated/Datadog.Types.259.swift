public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JourneyMapWidgetRequest: Hashable, Sendable, JSON.Coded {
        public var query: Datadog.JourneyMapQuery
        public let requestType: Datadog.JourneyMapWidgetRequest.RequestType

        public init(query: Datadog.JourneyMapQuery) {
            self.query = query
            self.requestType = .journeyMap
        }

        private init(query: Datadog.JourneyMapQuery, requestType: Datadog.JourneyMapWidgetRequest.RequestType) {
            self.query = query
            self.requestType = requestType
        }
    }
}

extension Datadog.JourneyMapWidgetRequest.RequestType {
    public var description: String { rawValue }
}

extension Datadog.JourneyMapWidgetRequest {
    public enum RequestType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case journeyMap = "journey_map"
    }
}
