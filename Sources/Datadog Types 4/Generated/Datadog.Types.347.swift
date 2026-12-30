public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsArchiveIntegrationS3Role: Hashable, Sendable, JSON.Coded {
        public var accountId: String
        public var roleName: String

        public init(accountId: String, roleName: String) {
            self.accountId = accountId
            self.roleName = roleName
        }
    }
}
