public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsExperimentMetricGroupV2DTOArray: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.ExperimentsExperimentMetricGroupMutationV2Data]

        public init(data: [Datadog.ExperimentsExperimentMetricGroupMutationV2Data]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsTrafficSummaryV2DTO: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsTrafficSummaryV2DTOData

        public init(data: Datadog.ExperimentsTrafficSummaryV2DTOData) {
            self.data = data
        }
    }
}
