public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiPromptResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var category: Datadog.AiPromptResponseAttributes.Category
        public var checksum: String
        public var content: String
        public var description: String
        public var directories: [String]
        public var executionMode: Datadog.AiPromptResponseAttributes.ExecutionMode
        public var fileSearchKeywords: [String]
        public var globs: [String]
        public var isDefault: Bool
        public var isTesting: Bool
        public var resultKeywordsExclude: [String]
        public var ruleVersion: String
        public var severity: Datadog.AiPromptResponseAttributes.Severity
        public var shortDescription: String
        public var cwe: String?
        public var language: Datadog.AiPromptResponseAttributes.Language?

        public init(
            category: Datadog.AiPromptResponseAttributes.Category,
            checksum: String,
            content: String,
            description: String,
            directories: [String],
            executionMode: Datadog.AiPromptResponseAttributes.ExecutionMode,
            fileSearchKeywords: [String],
            globs: [String],
            isDefault: Bool,
            isTesting: Bool,
            resultKeywordsExclude: [String],
            ruleVersion: String,
            severity: Datadog.AiPromptResponseAttributes.Severity,
            shortDescription: String,
            cwe: String? = nil,
            language: Datadog.AiPromptResponseAttributes.Language? = nil
        ) {
            self.category = category
            self.checksum = checksum
            self.content = content
            self.description = description
            self.directories = directories
            self.executionMode = executionMode
            self.fileSearchKeywords = fileSearchKeywords
            self.globs = globs
            self.isDefault = isDefault
            self.isTesting = isTesting
            self.resultKeywordsExclude = resultKeywordsExclude
            self.ruleVersion = ruleVersion
            self.severity = severity
            self.shortDescription = shortDescription
            self.cwe = cwe
            self.language = language
        }
    }
}

extension Datadog.AiPromptResponseAttributes.Category {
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

extension Datadog.AiPromptResponseAttributes.ExecutionMode {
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

extension Datadog.AiPromptResponseAttributes.Language {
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

extension Datadog.AiPromptResponseAttributes.Severity {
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

extension Datadog.AiPromptResponseAttributes {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case security
        case bestPractices
        case codeStyle
        case errorProne
        case performance
        case other(String)
    }
}

extension Datadog.AiPromptResponseAttributes {
    public enum ExecutionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case manual
        case always
        case other(String)
    }
}

extension Datadog.AiPromptResponseAttributes {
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

extension Datadog.AiPromptResponseAttributes {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case warning
        case notice
        case none
        case other(String)
    }
}
