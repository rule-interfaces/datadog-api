public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAppsResponseDataItemsRelationships: Hashable, Sendable, JSON.Coded {
        public var deployment: Datadog.DeploymentRelationship?

        public init(deployment: Datadog.DeploymentRelationship? = nil) {
            self.deployment = deployment
        }
    }
}
