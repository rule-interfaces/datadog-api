public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsAnalysisPlanV2DTO: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsAnalysisPlanV2DTOData

        public init(data: Datadog.ExperimentsAnalysisPlanV2DTOData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsAnalysisPlanV2MutationResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsAnalysisPlanV2DTOData
        public var meta: Datadog.ExperimentsPatchExperimentV2MetaDTO?

        public init(data: Datadog.ExperimentsAnalysisPlanV2DTOData, meta: Datadog.ExperimentsPatchExperimentV2MetaDTO? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
