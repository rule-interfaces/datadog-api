public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitmentsSavingsTimeseriesResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CommitmentsSavingsTimeseriesResponseAttributes
        public var id: String
        public let type: Datadog.CommitmentsSavingsTimeseriesResponseData.TypeValue

        public init(attributes: Datadog.CommitmentsSavingsTimeseriesResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .savingsTimeseriesResponse
        }

        private init(attributes: Datadog.CommitmentsSavingsTimeseriesResponseAttributes, id: String, type: Datadog.CommitmentsSavingsTimeseriesResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CommitmentsSavingsTimeseriesResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CommitmentsSavingsTimeseriesResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case savingsTimeseriesResponse = "savings_timeseries_response"
    }
}
