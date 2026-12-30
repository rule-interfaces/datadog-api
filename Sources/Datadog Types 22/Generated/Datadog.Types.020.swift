public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitmentsUtilizationTimeseriesResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CommitmentsUtilizationTimeseriesResponseData

        public init(data: Datadog.CommitmentsUtilizationTimeseriesResponseData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnitCostsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.UnitCostDataResponse]

        public init(data: [Datadog.UnitCostDataResponse]) {
            self.data = data
        }
    }
}
