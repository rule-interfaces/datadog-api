public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitmentsCoverageTimeseriesResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CommitmentsCoverageTimeseriesResponseAttributes
        public var id: String
        public let type: Datadog.CommitmentsCoverageTimeseriesResponseData.TypeValue

        public init(attributes: Datadog.CommitmentsCoverageTimeseriesResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .coverageTimeseriesResponse
        }

        private init(attributes: Datadog.CommitmentsCoverageTimeseriesResponseAttributes, id: String, type: Datadog.CommitmentsCoverageTimeseriesResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CommitmentsCoverageTimeseriesResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CommitmentsCoverageTimeseriesResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case coverageTimeseriesResponse = "coverage_timeseries_response"
    }
}
