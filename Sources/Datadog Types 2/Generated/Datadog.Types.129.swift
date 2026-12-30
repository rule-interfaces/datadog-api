public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityIntegrationConfigAttributes: Hashable, Sendable, JSON.Coded {
        public var config: JSON
        public var integrationId: String
        public var orgId: Int64

        public init(config: JSON, integrationId: String, orgId: Int64) {
            self.config = config
            self.integrationId = integrationId
            self.orgId = orgId
        }
    }
}
