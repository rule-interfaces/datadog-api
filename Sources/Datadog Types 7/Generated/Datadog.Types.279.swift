public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringBatchMigrationPublishErrorDetail: Hashable, Sendable, JSON.Coded {
        public var code: String?
        public var message: String?
        public var target: String?

        public init(code: String? = nil, message: String? = nil, target: String? = nil) {
            self.code = code
            self.message = message
            self.target = target
        }
    }
}
