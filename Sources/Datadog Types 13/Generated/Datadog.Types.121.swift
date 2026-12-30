public import Datadog_Types_1
public import Datadog_Types_5
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct NullableUserRelationship: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.NullableUserRelationshipData?

        public init(data: Datadog.NullableUserRelationshipData? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectRelationship: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ProjectRelationshipData

        public init(data: Datadog.ProjectRelationshipData) {
            self.data = data
        }
    }
}
