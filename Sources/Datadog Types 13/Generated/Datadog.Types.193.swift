public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnCallPageAuthorRelationship: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OnCallPageAuthorRelationshipData?

        public init(data: Datadog.OnCallPageAuthorRelationshipData? = nil) {
            self.data = data
        }
    }
}
