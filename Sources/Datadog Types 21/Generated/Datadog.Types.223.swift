public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_17
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsExperimentationSearchResults: Hashable, Sendable, JSON.Coded {
        public var datasetRecords: [Datadog.LLMObsDatasetRecordDataResponse]?
        public var datasets: [Datadog.LLMObsDatasetDataResponse]?
        public var experimentRuns: [Datadog.LLMObsExperimentRunDataResponse]?
        public var experiments: [Datadog.LLMObsExperimentDataAttributesResponse]?
        public var projects: [Datadog.LLMObsProjectDataResponse]?

        public init(
            datasetRecords: [Datadog.LLMObsDatasetRecordDataResponse]? = nil,
            datasets: [Datadog.LLMObsDatasetDataResponse]? = nil,
            experimentRuns: [Datadog.LLMObsExperimentRunDataResponse]? = nil,
            experiments: [Datadog.LLMObsExperimentDataAttributesResponse]? = nil,
            projects: [Datadog.LLMObsProjectDataResponse]? = nil
        ) {
            self.datasetRecords = datasetRecords
            self.datasets = datasets
            self.experimentRuns = experimentRuns
            self.experiments = experiments
            self.projects = projects
        }
    }
}
