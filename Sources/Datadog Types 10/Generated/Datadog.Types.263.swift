public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DegradationTemplateDataRelationshipsCreatedByUser: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DegradationTemplateDataRelationshipsCreatedByUserData

        public init(data: Datadog.DegradationTemplateDataRelationshipsCreatedByUserData) {
            self.data = data
        }
    }
}
