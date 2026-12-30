public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsBanditResultsV2DTO: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsBanditResultsV2DTOData

        public init(data: Datadog.ExperimentsBanditResultsV2DTOData) {
            self.data = data
        }
    }
}
