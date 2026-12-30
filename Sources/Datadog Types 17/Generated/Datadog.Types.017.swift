public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsRefreshExperimentResultsV2DTOArray: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.ExperimentsRefreshExperimentResultsV2DTOData]
        public var meta: Datadog.ExperimentsRefreshExperimentResultsBatchMetaV2DTO?

        public init(data: [Datadog.ExperimentsRefreshExperimentResultsV2DTOData], meta: Datadog.ExperimentsRefreshExperimentResultsBatchMetaV2DTO? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
