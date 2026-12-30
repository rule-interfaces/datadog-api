public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsPatchExperimentV2Response: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsExperimentV2DTOData
        public var meta: Datadog.ExperimentsPatchExperimentV2MetaDTO?

        @inline(never)
        public init(data: Datadog.ExperimentsExperimentV2DTOData, meta: Datadog.ExperimentsPatchExperimentV2MetaDTO? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
