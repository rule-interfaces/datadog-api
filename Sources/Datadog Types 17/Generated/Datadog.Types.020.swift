public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsSubjectTypeV2DTO: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsSubjectTypeV2DTOData

        public init(data: Datadog.ExperimentsSubjectTypeV2DTOData) {
            self.data = data
        }
    }
}
