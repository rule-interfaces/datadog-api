import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringBatchMigrationPublishedResourceAttributes: Hashable, Sendable, JSON.Coded {
        public var status: Datadog.SecurityMonitoringBatchMigrationPublishedResourceAttributes.Status
        public var error: Datadog.SecurityMonitoringBatchMigrationPublishError?
        @Named("ruleId")
        public var ruleId: String?

        public init(status: Datadog.SecurityMonitoringBatchMigrationPublishedResourceAttributes.Status, error: Datadog.SecurityMonitoringBatchMigrationPublishError? = nil, ruleId: String? = nil) {
            self.status = status
            self.error = error
            self.ruleId = ruleId
        }
    }
}

extension Datadog.SecurityMonitoringBatchMigrationPublishedResourceAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "published": .published
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .published: "published"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityMonitoringBatchMigrationPublishedResourceAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case published
        case failed
        case other(String)
    }
}
