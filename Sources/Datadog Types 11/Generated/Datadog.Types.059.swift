public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsPatchExperimentV2MetaDTO: Hashable, Sendable, JSON.Coded {
        public var needsPipelineRefresh: Bool
        public var refreshEndpoint: String?
        public var warnings: [Datadog.ExperimentsPatchExperimentV2MetaDTOWarningsItems]?

        public init(needsPipelineRefresh: Bool, refreshEndpoint: String? = nil, warnings: [Datadog.ExperimentsPatchExperimentV2MetaDTOWarningsItems]? = nil) {
            self.needsPipelineRefresh = needsPipelineRefresh
            self.refreshEndpoint = refreshEndpoint
            self.warnings = warnings
        }
    }
}
