public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsBanditV2DTO: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsBanditV2DTOData
        public var meta: Datadog.ExperimentsBanditV2ReadMetaDTO?

        @inline(never)
        public init(data: Datadog.ExperimentsBanditV2DTOData, meta: Datadog.ExperimentsBanditV2ReadMetaDTO? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
