public import Coder
import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_14
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringBatchMigrationResourceAttributes: Hashable, Sendable, JSON.Coded {
        @Named("batchId")
        public var batchId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var input: String
        @Named("inputType")
        public var inputType: Datadog.SecurityMonitoringBatchMigrationResourceAttributes.InputType
        @Named("lastUpdatedAt")
        public var lastUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        @Named("outputType")
        public var outputType: String
        public var status: Datadog.SecurityMonitoringBatchMigrationResourceAttributes.Status
        @Named("createdBy")
        public var createdBy: String?
        public var description: String?
        @Named("lastUpdatedBy")
        public var lastUpdatedBy: String?
        @Named("logCoverage")
        public var logCoverage: Datadog.SecurityMonitoringBatchMigrationResourceLogCoverage?
        public var output: JSON?
        @Named("ruleId")
        public var ruleId: String?

        public init(
            batchId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            input: String,
            inputType: Datadog.SecurityMonitoringBatchMigrationResourceAttributes.InputType,
            lastUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            outputType: String,
            status: Datadog.SecurityMonitoringBatchMigrationResourceAttributes.Status,
            createdBy: String? = nil,
            description: String? = nil,
            lastUpdatedBy: String? = nil,
            logCoverage: Datadog.SecurityMonitoringBatchMigrationResourceLogCoverage? = nil,
            output: JSON? = nil,
            ruleId: String? = nil
        ) {
            self.batchId = batchId
            self.createdAt = createdAt
            self.input = input
            self.inputType = inputType
            self.lastUpdatedAt = lastUpdatedAt
            self.name = name
            self.outputType = outputType
            self.status = status
            self.createdBy = createdBy
            self.description = description
            self.lastUpdatedBy = lastUpdatedBy
            self.logCoverage = logCoverage
            self.output = output
            self.ruleId = ruleId
        }
    }
}

extension Datadog.SecurityMonitoringBatchMigrationResourceAttributes.InputType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "natural_language": .naturalLanguage
            case "spl": .spl
            case "kql": .kql
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .naturalLanguage: "natural_language"
        case .spl: "spl"
        case .kql: "kql"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityMonitoringBatchMigrationResourceAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "in_progress": .inProgress
            case "completed": .completed
            case "canceled": .canceled
            case "failed": .failed
            case "publishing": .publishing
            case "published": .published
            case "duplicate": .duplicate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .canceled: "canceled"
        case .failed: "failed"
        case .publishing: "publishing"
        case .published: "published"
        case .duplicate: "duplicate"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityMonitoringBatchMigrationResourceAttributes {
    public enum InputType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case naturalLanguage
        case spl
        case kql
        case other(String)
    }
}

extension Datadog.SecurityMonitoringBatchMigrationResourceAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case inProgress
        case completed
        case canceled
        case failed
        case publishing
        case published
        case duplicate
        case other(String)
    }
}
