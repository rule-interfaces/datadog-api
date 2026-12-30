public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsRefreshExperimentResultsV2DTO: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsRefreshExperimentResultsV2DTOData

        public init(data: Datadog.ExperimentsRefreshExperimentResultsV2DTOData) {
            self.data = data
        }
    }
}
