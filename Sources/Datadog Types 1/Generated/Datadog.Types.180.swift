public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct AiCustomRuleRevisionResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var category: Datadog.AiCustomRuleRevisionResponseAttributes.Category
        public var checksum: String
        public var content: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdBy: String
        public var description: String
        public var directories: [String]
        public var executionMode: Datadog.AiCustomRuleRevisionResponseAttributes.ExecutionMode
        public var globs: [String]
        public var isDefault: Bool
        public var isPublished: Bool
        public var isTesting: Bool
        public var severity: Datadog.AiCustomRuleRevisionResponseAttributes.Severity
        public var shortDescription: String
        public var versionId: Int64
        public var cwe: String?

        public init(
            category: Datadog.AiCustomRuleRevisionResponseAttributes.Category,
            checksum: String,
            content: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: String,
            description: String,
            directories: [String],
            executionMode: Datadog.AiCustomRuleRevisionResponseAttributes.ExecutionMode,
            globs: [String],
            isDefault: Bool,
            isPublished: Bool,
            isTesting: Bool,
            severity: Datadog.AiCustomRuleRevisionResponseAttributes.Severity,
            shortDescription: String,
            versionId: Int64,
            cwe: String? = nil
        ) {
            self.category = category
            self.checksum = checksum
            self.content = content
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.description = description
            self.directories = directories
            self.executionMode = executionMode
            self.globs = globs
            self.isDefault = isDefault
            self.isPublished = isPublished
            self.isTesting = isTesting
            self.severity = severity
            self.shortDescription = shortDescription
            self.versionId = versionId
            self.cwe = cwe
        }
    }
}

extension Datadog.AiCustomRuleRevisionResponseAttributes.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SECURITY": .security
            case "BEST_PRACTICES": .bestPractices
            case "CODE_STYLE": .codeStyle
            case "ERROR_PRONE": .errorProne
            case "PERFORMANCE": .performance
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .security: "SECURITY"
        case .bestPractices: "BEST_PRACTICES"
        case .codeStyle: "CODE_STYLE"
        case .errorProne: "ERROR_PRONE"
        case .performance: "PERFORMANCE"
        case .other(let value): value
        }
    }
}

extension Datadog.AiCustomRuleRevisionResponseAttributes.ExecutionMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "manual": .manual
            case "always": .always
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .manual: "manual"
        case .always: "always"
        case .other(let value): value
        }
    }
}

extension Datadog.AiCustomRuleRevisionResponseAttributes.Severity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ERROR": .error
            case "WARNING": .warning
            case "NOTICE": .notice
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .error: "ERROR"
        case .warning: "WARNING"
        case .notice: "NOTICE"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension Datadog.AiCustomRuleRevisionResponseAttributes {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case security
        case bestPractices
        case codeStyle
        case errorProne
        case performance
        case other(String)
    }
}

extension Datadog.AiCustomRuleRevisionResponseAttributes {
    public enum ExecutionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case manual
        case always
        case other(String)
    }
}

extension Datadog.AiCustomRuleRevisionResponseAttributes {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case warning
        case notice
        case none
        case other(String)
    }
}
