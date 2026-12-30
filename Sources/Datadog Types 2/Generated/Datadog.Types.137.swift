public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatabricksIntegrationAccountSettingsUpdate: Hashable, Sendable, JSON.Coded {
        public var systemTablesSqlWarehouseId: String?
        public var workspaceUrl: String?

        public init(systemTablesSqlWarehouseId: String? = nil, workspaceUrl: String? = nil) {
            self.systemTablesSqlWarehouseId = systemTablesSqlWarehouseId
            self.workspaceUrl = workspaceUrl
        }
    }
}
