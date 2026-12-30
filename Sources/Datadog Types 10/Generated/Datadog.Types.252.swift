public import Coder
public import Datadog_Types_1
public import Datadog_Types_2
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomRuleNullableRevisionEmbedded: Hashable, Sendable, JSON.Coded {
        public var category: Datadog.CustomRuleNullableRevisionEmbedded.Category
        public var checksum: String
        public var code: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdBy: String
        public var creationMessage: String
        public var description: String
        public var id: String
        public var isPublished: Bool
        public var isTesting: Bool
        public var language: Datadog.CustomRuleNullableRevisionEmbedded.Language
        public var severity: Datadog.CustomRuleNullableRevisionEmbedded.Severity
        public var shortDescription: String
        public var shouldUseAiFix: Bool
        public var treeSitterQuery: String
        public var versionId: Int64
        public var arguments: [Datadog.Argument]?
        public var cve: String?
        public var cwe: String?
        public var documentationUrl: String?
        public var tags: [String]?
        public var tests: [Datadog.CustomRuleRevisionTest]?

        public init(
            category: Datadog.CustomRuleNullableRevisionEmbedded.Category,
            checksum: String,
            code: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: String,
            creationMessage: String,
            description: String,
            id: String,
            isPublished: Bool,
            isTesting: Bool,
            language: Datadog.CustomRuleNullableRevisionEmbedded.Language,
            severity: Datadog.CustomRuleNullableRevisionEmbedded.Severity,
            shortDescription: String,
            shouldUseAiFix: Bool,
            treeSitterQuery: String,
            versionId: Int64,
            arguments: [Datadog.Argument]? = nil,
            cve: String? = nil,
            cwe: String? = nil,
            documentationUrl: String? = nil,
            tags: [String]? = nil,
            tests: [Datadog.CustomRuleRevisionTest]? = nil
        ) {
            self.category = category
            self.checksum = checksum
            self.code = code
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.creationMessage = creationMessage
            self.description = description
            self.id = id
            self.isPublished = isPublished
            self.isTesting = isTesting
            self.language = language
            self.severity = severity
            self.shortDescription = shortDescription
            self.shouldUseAiFix = shouldUseAiFix
            self.treeSitterQuery = treeSitterQuery
            self.versionId = versionId
            self.arguments = arguments
            self.cve = cve
            self.cwe = cwe
            self.documentationUrl = documentationUrl
            self.tags = tags
            self.tests = tests
        }
    }
}

extension Datadog.CustomRuleNullableRevisionEmbedded.Category {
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

extension Datadog.CustomRuleNullableRevisionEmbedded.Language {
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

extension Datadog.CustomRuleNullableRevisionEmbedded.Severity {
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

extension Datadog.CustomRuleNullableRevisionEmbedded {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case security
        case bestPractices
        case codeStyle
        case errorProne
        case performance
        case other(String)
    }
}

extension Datadog.CustomRuleNullableRevisionEmbedded {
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

extension Datadog.CustomRuleNullableRevisionEmbedded {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case warning
        case notice
        case none
        case other(String)
    }
}
