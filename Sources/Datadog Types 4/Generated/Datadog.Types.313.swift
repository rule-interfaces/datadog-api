public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsArchiveIntegrationAzure: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var tenantId: String

        public init(clientId: String, tenantId: String) {
            self.clientId = clientId
            self.tenantId = tenantId
        }
    }
}
