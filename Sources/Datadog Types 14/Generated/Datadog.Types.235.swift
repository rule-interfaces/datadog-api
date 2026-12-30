public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringBatchMigrationPublishError: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var code: String?
        public var details: [Datadog.SecurityMonitoringBatchMigrationPublishErrorDetail]?

        public init(message: String, code: String? = nil, details: [Datadog.SecurityMonitoringBatchMigrationPublishErrorDetail]? = nil) {
            self.message = message
            self.code = code
            self.details = details
        }
    }
}
