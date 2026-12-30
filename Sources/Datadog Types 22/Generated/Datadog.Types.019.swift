public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitmentsCoverageTimeseriesResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CommitmentsCoverageTimeseriesResponseData

        public init(data: Datadog.CommitmentsCoverageTimeseriesResponseData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitmentsSavingsTimeseriesResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CommitmentsSavingsTimeseriesResponseData

        public init(data: Datadog.CommitmentsSavingsTimeseriesResponseData) {
            self.data = data
        }
    }
}
