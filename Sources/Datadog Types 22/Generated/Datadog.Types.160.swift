import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeseriesResponse: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.TimeseriesResponse.TypeValue.timeseriesResponse)
        public let type: Datadog.TimeseriesResponse.TypeValue
        public var attributes: Datadog.TimeseriesResponseAttributes?

        public init(attributes: Datadog.TimeseriesResponseAttributes? = nil) {
            self.attributes = attributes
            self.type = .timeseriesResponse
        }

        private init(type: Datadog.TimeseriesResponse.TypeValue, attributes: Datadog.TimeseriesResponseAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.TimeseriesResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TimeseriesResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case timeseriesResponse = "timeseries_response"
    }
}
