public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsHoldoutVariantResultsV2DTOArray: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.ExperimentsHoldoutVariantResultsV2DTOData]
        public var meta: Datadog.ExperimentsExperimentResultsV2MetaDTO?

        public init(data: [Datadog.ExperimentsHoldoutVariantResultsV2DTOData], meta: Datadog.ExperimentsExperimentResultsV2MetaDTO? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
