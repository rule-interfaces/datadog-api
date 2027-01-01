public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentRelationship: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DeploymentRelationshipData?
        public var meta: Datadog.DeploymentMetadata?

        public init(data: Datadog.DeploymentRelationshipData? = nil, meta: Datadog.DeploymentMetadata? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
