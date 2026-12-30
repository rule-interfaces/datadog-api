public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsRefreshExperimentResultsBatchMetaV2DTO: Hashable, Sendable, JSON.Coded {
        public var experimentsUpdated: Int64?
        public var results: [Datadog.ExperimentsRefreshExperimentResultsBatchMetaV2DTOResultsItems?]?

        public init(experimentsUpdated: Int64? = nil, results: [Datadog.ExperimentsRefreshExperimentResultsBatchMetaV2DTOResultsItems?]? = nil) {
            self.experimentsUpdated = experimentsUpdated
            self.results = results
        }
    }
}
