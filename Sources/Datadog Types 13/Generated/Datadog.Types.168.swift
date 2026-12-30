public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchDegradationRequestDataRelationshipsTemplate: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.PatchDegradationRequestDataRelationshipsTemplateData

        public init(data: Datadog.PatchDegradationRequestDataRelationshipsTemplateData) {
            self.data = data
        }
    }
}
