public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DegradationTemplateDataRelationshipsLastModifiedByUser: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DegradationTemplateDataRelationshipsLastModifiedByUserData

        public init(data: Datadog.DegradationTemplateDataRelationshipsLastModifiedByUserData) {
            self.data = data
        }
    }
}
