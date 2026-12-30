public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostmortemTemplateUserRelationship: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.PostmortemTemplateUserRelationshipData

        public init(data: Datadog.PostmortemTemplateUserRelationshipData) {
            self.data = data
        }
    }
}
