public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsHoldoutResultsRefreshV2DTO: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsHoldoutResultsRefreshV2DTOData

        public init(data: Datadog.ExperimentsHoldoutResultsRefreshV2DTOData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsExperimentHoldoutV2DTOArray: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.ExperimentsExperimentHoldoutV2DTOData]

        public init(data: [Datadog.ExperimentsExperimentHoldoutV2DTOData]) {
            self.data = data
        }
    }
}
