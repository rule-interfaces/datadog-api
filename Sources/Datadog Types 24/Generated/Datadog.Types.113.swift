public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeseriesFormulaRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TimeseriesFormulaRequestAttributes
        public let type: Datadog.TimeseriesFormulaRequest.TypeValue

        public init(attributes: Datadog.TimeseriesFormulaRequestAttributes) {
            self.attributes = attributes
            self.type = .timeseriesRequest
        }

        private init(attributes: Datadog.TimeseriesFormulaRequestAttributes, type: Datadog.TimeseriesFormulaRequest.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.TimeseriesFormulaRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TimeseriesFormulaRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case timeseriesRequest = "timeseries_request"
    }
}
