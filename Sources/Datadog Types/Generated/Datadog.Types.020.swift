public import Datadog_Types_1
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsExperimentV2DTO: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsExperimentV2DTOData

        @inline(never)
        public init(data: Datadog.ExperimentsExperimentV2DTOData) {
            self.data = data
        }
    }
}
