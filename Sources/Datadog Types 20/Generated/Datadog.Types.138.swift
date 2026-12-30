public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppRelationship: Hashable, Sendable, JSON.Coded {
        public var connections: [Datadog.CustomConnection]?
        public var deployment: Datadog.DeploymentRelationship?

        public init(connections: [Datadog.CustomConnection]? = nil, deployment: Datadog.DeploymentRelationship? = nil) {
            self.connections = connections
            self.deployment = deployment
        }
    }
}
