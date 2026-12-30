public import Coder
import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_7
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringBatchMigrationAttributes: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("inputSource")
        public var inputSource: Datadog.SecurityMonitoringBatchMigrationAttributes.InputSource
        @Named("lastUpdatedAt")
        public var lastUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        @Named("orgId")
        public var orgId: Int64
        @Named("resourceStatusCounts")
        public var resourceStatusCounts: Datadog.SecurityMonitoringBatchMigrationResourceStatusCounts
        public var status: Datadog.SecurityMonitoringBatchMigrationAttributes.Status
        public var tags: [String]
        @Named("createdBy")
        public var createdBy: String?
        public var description: String?
        @Named("lastUpdatedBy")
        public var lastUpdatedBy: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            inputSource: Datadog.SecurityMonitoringBatchMigrationAttributes.InputSource,
            lastUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            orgId: Int64,
            resourceStatusCounts: Datadog.SecurityMonitoringBatchMigrationResourceStatusCounts,
            status: Datadog.SecurityMonitoringBatchMigrationAttributes.Status,
            tags: [String],
            createdBy: String? = nil,
            description: String? = nil,
            lastUpdatedBy: String? = nil
        ) {
            self.createdAt = createdAt
            self.inputSource = inputSource
            self.lastUpdatedAt = lastUpdatedAt
            self.name = name
            self.orgId = orgId
            self.resourceStatusCounts = resourceStatusCounts
            self.status = status
            self.tags = tags
            self.createdBy = createdBy
            self.description = description
            self.lastUpdatedBy = lastUpdatedBy
        }
    }
}

extension Datadog.SecurityMonitoringBatchMigrationAttributes.InputSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "batch_migration": .batchMigration
            case "threat_hunting": .threatHunting
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .batchMigration: "batch_migration"
        case .threatHunting: "threat_hunting"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityMonitoringBatchMigrationAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "in_progress": .inProgress
            case "canceled": .canceled
            case "completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .inProgress: "in_progress"
        case .canceled: "canceled"
        case .completed: "completed"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityMonitoringBatchMigrationAttributes {
    public enum InputSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case batchMigration
        case threatHunting
        case user
        case other(String)
    }
}

extension Datadog.SecurityMonitoringBatchMigrationAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case inProgress
        case canceled
        case completed
        case other(String)
    }
}
