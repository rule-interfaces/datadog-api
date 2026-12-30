public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatabricksIntegrationAccountSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var workspaceUrl: String
        public var systemTablesSqlWarehouseId: String?

        public init(workspaceUrl: String, systemTablesSqlWarehouseId: String? = nil) {
            self.workspaceUrl = workspaceUrl
            self.systemTablesSqlWarehouseId = systemTablesSqlWarehouseId
        }
    }
}
