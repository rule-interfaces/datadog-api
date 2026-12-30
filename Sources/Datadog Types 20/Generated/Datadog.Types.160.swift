public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitmentsUtilizationTimeseriesResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CommitmentsUtilizationTimeseriesResponseAttributes
        public var id: String
        public let type: Datadog.CommitmentsUtilizationTimeseriesResponseData.TypeValue

        public init(attributes: Datadog.CommitmentsUtilizationTimeseriesResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .utilizationTimeseriesResponse
        }

        private init(attributes: Datadog.CommitmentsUtilizationTimeseriesResponseAttributes, id: String, type: Datadog.CommitmentsUtilizationTimeseriesResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CommitmentsUtilizationTimeseriesResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CommitmentsUtilizationTimeseriesResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case utilizationTimeseriesResponse = "utilization_timeseries_response"
    }
}
