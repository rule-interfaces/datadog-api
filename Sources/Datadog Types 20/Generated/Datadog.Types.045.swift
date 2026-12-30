public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsHoldoutAnalysisPlanV2MutationResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsHoldoutAnalysisPlanV2Data
        public var meta: Datadog.ExperimentsPatchExperimentV2MetaDTO?

        public init(data: Datadog.ExperimentsHoldoutAnalysisPlanV2Data, meta: Datadog.ExperimentsPatchExperimentV2MetaDTO? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
