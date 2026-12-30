public import Coder
public import Datadog_Types_1
public import Datadog_Types_2
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomRuleRevisionInput: Hashable, Sendable, JSON.Coded {
        public var arguments: [Datadog.Argument]?
        public var category: Datadog.CustomRuleRevisionInput.Category?
        public var checksum: String?
        public var code: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: String?
        public var creationMessage: String?
        public var cve: String?
        public var cwe: String?
        public var description: String?
        public var documentationUrl: String?
        public var id: String?
        public var isPublished: Bool?
        public var isTesting: Bool?
        public var language: Datadog.CustomRuleRevisionInput.Language?
        public var severity: Datadog.CustomRuleRevisionInput.Severity?
        public var shortDescription: String?
        public var shouldUseAiFix: Bool?
        public var tags: [String]?
        public var tests: [Datadog.CustomRuleRevisionTest]?
        public var treeSitterQuery: String?
        public var versionId: Int64?

        public init(
            arguments: [Datadog.Argument]? = nil,
            category: Datadog.CustomRuleRevisionInput.Category? = nil,
            checksum: String? = nil,
            code: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: String? = nil,
            creationMessage: String? = nil,
            cve: String? = nil,
            cwe: String? = nil,
            description: String? = nil,
            documentationUrl: String? = nil,
            id: String? = nil,
            isPublished: Bool? = nil,
            isTesting: Bool? = nil,
            language: Datadog.CustomRuleRevisionInput.Language? = nil,
            severity: Datadog.CustomRuleRevisionInput.Severity? = nil,
            shortDescription: String? = nil,
            shouldUseAiFix: Bool? = nil,
            tags: [String]? = nil,
            tests: [Datadog.CustomRuleRevisionTest]? = nil,
            treeSitterQuery: String? = nil,
            versionId: Int64? = nil
        ) {
            self.arguments = arguments
            self.category = category
            self.checksum = checksum
            self.code = code
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.creationMessage = creationMessage
            self.cve = cve
            self.cwe = cwe
            self.description = description
            self.documentationUrl = documentationUrl
            self.id = id
            self.isPublished = isPublished
            self.isTesting = isTesting
            self.language = language
            self.severity = severity
            self.shortDescription = shortDescription
            self.shouldUseAiFix = shouldUseAiFix
            self.tags = tags
            self.tests = tests
            self.treeSitterQuery = treeSitterQuery
            self.versionId = versionId
        }
    }
}

extension Datadog.CustomRuleRevisionInput.Category {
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

extension Datadog.CustomRuleRevisionInput.Language {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PYTHON": .python
            case "JAVASCRIPT": .javascript
            case "TYPESCRIPT": .typescript
            case "JAVA": .java
            case "GO": .go
            case "YAML": .yaml
            case "RUBY": .ruby
            case "CSHARP": .csharp
            case "PHP": .php
            case "KOTLIN": .kotlin
            case "SWIFT": .swift
            case "DART": .dart
            case "DOCKERFILE": .dockerfile
            case "ELIXIR": .elixir
            case "JSON": .json
            case "RUST": .rust
            case "TERRAFORM": .terraform
            case "STARLARK": .starlark
            case "BASH": .bash
            case "MARKDOWN": .markdown
            case "APEX": .apex
            case "R": .r
            case "SQL": .sql
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .python: "PYTHON"
        case .javascript: "JAVASCRIPT"
        case .typescript: "TYPESCRIPT"
        case .java: "JAVA"
        case .go: "GO"
        case .yaml: "YAML"
        case .ruby: "RUBY"
        case .csharp: "CSHARP"
        case .php: "PHP"
        case .kotlin: "KOTLIN"
        case .swift: "SWIFT"
        case .dart: "DART"
        case .dockerfile: "DOCKERFILE"
        case .elixir: "ELIXIR"
        case .json: "JSON"
        case .rust: "RUST"
        case .terraform: "TERRAFORM"
        case .starlark: "STARLARK"
        case .bash: "BASH"
        case .markdown: "MARKDOWN"
        case .apex: "APEX"
        case .r: "R"
        case .sql: "SQL"
        case .other(let value): value
        }
    }
}

extension Datadog.CustomRuleRevisionInput.Severity {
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

extension Datadog.CustomRuleRevisionInput {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case security
        case bestPractices
        case codeStyle
        case errorProne
        case performance
        case other(String)
    }
}

extension Datadog.CustomRuleRevisionInput {
    public enum Language: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case python
        case javascript
        case typescript
        case java
        case go
        case yaml
        case ruby
        case csharp
        case php
        case kotlin
        case swift
        case dart
        case dockerfile
        case elixir
        case json
        case rust
        case terraform
        case starlark
        case bash
        case markdown
        case apex
        case r
        case sql
        case other(String)
    }
}

extension Datadog.CustomRuleRevisionInput {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case warning
        case notice
        case none
        case other(String)
    }
}
