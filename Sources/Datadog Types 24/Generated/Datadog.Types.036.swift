public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsHoldoutV2DTO: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsHoldoutV2DTOData

        public init(data: Datadog.ExperimentsHoldoutV2DTOData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsHoldoutV2MutationResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsHoldoutV2DTOData
        public var meta: Datadog.ExperimentsPatchExperimentV2MetaDTO?

        public init(data: Datadog.ExperimentsHoldoutV2DTOData, meta: Datadog.ExperimentsPatchExperimentV2MetaDTO? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
