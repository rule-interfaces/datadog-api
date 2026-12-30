public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsBanditRefreshV2DTO: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsBanditRefreshV2DTOData

        public init(data: Datadog.ExperimentsBanditRefreshV2DTOData) {
            self.data = data
        }
    }
}
