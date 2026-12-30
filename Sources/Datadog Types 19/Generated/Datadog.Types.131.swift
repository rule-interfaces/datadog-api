public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SAMLConfigurationRelationships: Hashable, Sendable, JSON.Coded {
        public var defaultRoles: Datadog.RelationshipToRoles?

        public init(defaultRoles: Datadog.RelationshipToRoles? = nil) {
            self.defaultRoles = defaultRoles
        }
    }
}
