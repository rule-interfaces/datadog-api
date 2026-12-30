public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiCustomRuleRevisionRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var category: Datadog.AiCustomRuleRevisionRequestAttributes.Category
        public var content: String
        public var description: String
        public var directories: [String]
        public var executionMode: Datadog.AiCustomRuleRevisionRequestAttributes.ExecutionMode
        public var globs: [String]
        public var isPublished: Bool
        public var isTesting: Bool
        public var severity: Datadog.AiCustomRuleRevisionRequestAttributes.Severity
        public var shortDescription: String
        public var cwe: String?
        public var versionId: Int64?

        public init(
            category: Datadog.AiCustomRuleRevisionRequestAttributes.Category,
            content: String,
            description: String,
            directories: [String],
            executionMode: Datadog.AiCustomRuleRevisionRequestAttributes.ExecutionMode,
            globs: [String],
            isPublished: Bool,
            isTesting: Bool,
            severity: Datadog.AiCustomRuleRevisionRequestAttributes.Severity,
            shortDescription: String,
            cwe: String? = nil,
            versionId: Int64? = nil
        ) {
            self.category = category
            self.content = content
            self.description = description
            self.directories = directories
            self.executionMode = executionMode
            self.globs = globs
            self.isPublished = isPublished
            self.isTesting = isTesting
            self.severity = severity
            self.shortDescription = shortDescription
            self.cwe = cwe
            self.versionId = versionId
        }
    }
}

extension Datadog.AiCustomRuleRevisionRequestAttributes.Category {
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

extension Datadog.AiCustomRuleRevisionRequestAttributes.ExecutionMode {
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

extension Datadog.AiCustomRuleRevisionRequestAttributes.Severity {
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

extension Datadog.AiCustomRuleRevisionRequestAttributes {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case security
        case bestPractices
        case codeStyle
        case errorProne
        case performance
        case other(String)
    }
}

extension Datadog.AiCustomRuleRevisionRequestAttributes {
    public enum ExecutionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case manual
        case always
        case other(String)
    }
}

extension Datadog.AiCustomRuleRevisionRequestAttributes {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case warning
        case notice
        case none
        case other(String)
    }
}
