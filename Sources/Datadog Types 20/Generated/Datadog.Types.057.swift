public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsExperimentMetricGroupMutationV2: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsExperimentMetricGroupMutationV2Data
        public var meta: Datadog.ExperimentsPatchExperimentV2MetaDTO?

        public init(data: Datadog.ExperimentsExperimentMetricGroupMutationV2Data, meta: Datadog.ExperimentsPatchExperimentV2MetaDTO? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
