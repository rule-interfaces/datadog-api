public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueAttributes: Hashable, Sendable, JSON.Coded {
        public var errorMessage: String?
        public var errorType: String?
        public var filePath: String?
        public var firstSeen: Int64?
        public var firstSeenVersion: String?
        public var functionName: String?
        public var isCrash: Bool?
        public var languages: [Datadog.IssueAttributes.Languages]?
        public var lastSeen: Int64?
        public var lastSeenVersion: String?
        public var platform: Datadog.IssueAttributes.Platform?
        public var regression: Datadog.IssueRegression?
        public var service: String?
        public var state: Datadog.IssueAttributes.State?

        public init(
            errorMessage: String? = nil,
            errorType: String? = nil,
            filePath: String? = nil,
            firstSeen: Int64? = nil,
            firstSeenVersion: String? = nil,
            functionName: String? = nil,
            isCrash: Bool? = nil,
            languages: [Datadog.IssueAttributes.Languages]? = nil,
            lastSeen: Int64? = nil,
            lastSeenVersion: String? = nil,
            platform: Datadog.IssueAttributes.Platform? = nil,
            regression: Datadog.IssueRegression? = nil,
            service: String? = nil,
            state: Datadog.IssueAttributes.State? = nil
        ) {
            self.errorMessage = errorMessage
            self.errorType = errorType
            self.filePath = filePath
            self.firstSeen = firstSeen
            self.firstSeenVersion = firstSeenVersion
            self.functionName = functionName
            self.isCrash = isCrash
            self.languages = languages
            self.lastSeen = lastSeen
            self.lastSeenVersion = lastSeenVersion
            self.platform = platform
            self.regression = regression
            self.service = service
            self.state = state
        }
    }
}

extension Datadog.IssueAttributes.Languages {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BRIGHTSCRIPT": .brightscript
            case "C": .c
            case "C_PLUS_PLUS": .cPlusPlus
            case "C_SHARP": .cSharp
            case "CLOJURE": .clojure
            case "DOT_NET": .dotNet
            case "ELIXIR": .elixir
            case "ERLANG": .erlang
            case "GO": .go
            case "GROOVY": .groovy
            case "HASKELL": .haskell
            case "HCL": .hcl
            case "JAVA": .java
            case "JAVASCRIPT": .javascript
            case "JVM": .jvm
            case "KOTLIN": .kotlin
            case "OBJECTIVE_C": .objectiveC
            case "PERL": .perl
            case "PHP": .php
            case "PYTHON": .python
            case "RUBY": .ruby
            case "RUST": .rust
            case "SCALA": .scala
            case "SWIFT": .swift
            case "TERRAFORM": .terraform
            case "TF": .tf
            case "TYPESCRIPT": .typescript
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .brightscript: "BRIGHTSCRIPT"
        case .c: "C"
        case .cPlusPlus: "C_PLUS_PLUS"
        case .cSharp: "C_SHARP"
        case .clojure: "CLOJURE"
        case .dotNet: "DOT_NET"
        case .elixir: "ELIXIR"
        case .erlang: "ERLANG"
        case .go: "GO"
        case .groovy: "GROOVY"
        case .haskell: "HASKELL"
        case .hcl: "HCL"
        case .java: "JAVA"
        case .javascript: "JAVASCRIPT"
        case .jvm: "JVM"
        case .kotlin: "KOTLIN"
        case .objectiveC: "OBJECTIVE_C"
        case .perl: "PERL"
        case .php: "PHP"
        case .python: "PYTHON"
        case .ruby: "RUBY"
        case .rust: "RUST"
        case .scala: "SCALA"
        case .swift: "SWIFT"
        case .terraform: "TERRAFORM"
        case .tf: "TF"
        case .typescript: "TYPESCRIPT"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Datadog.IssueAttributes.Platform {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANDROID": .android
            case "BACKEND": .backend
            case "BROWSER": .browser
            case "ELECTRON": .electron
            case "FLUTTER": .flutter
            case "IOS": .ios
            case "REACT_NATIVE": .reactNative
            case "ROKU": .roku
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .android: "ANDROID"
        case .backend: "BACKEND"
        case .browser: "BROWSER"
        case .electron: "ELECTRON"
        case .flutter: "FLUTTER"
        case .ios: "IOS"
        case .reactNative: "REACT_NATIVE"
        case .roku: "ROKU"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Datadog.IssueAttributes.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPEN": .open
            case "ACKNOWLEDGED": .acknowledged
            case "RESOLVED": .resolved
            case "IGNORED": .ignored
            case "EXCLUDED": .excluded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "OPEN"
        case .acknowledged: "ACKNOWLEDGED"
        case .resolved: "RESOLVED"
        case .ignored: "IGNORED"
        case .excluded: "EXCLUDED"
        case .other(let value): value
        }
    }
}

extension Datadog.IssueAttributes {
    public enum Languages: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case brightscript
        case c
        case cPlusPlus
        case cSharp
        case clojure
        case dotNet
        case elixir
        case erlang
        case go
        case groovy
        case haskell
        case hcl
        case java
        case javascript
        case jvm
        case kotlin
        case objectiveC
        case perl
        case php
        case python
        case ruby
        case rust
        case scala
        case swift
        case terraform
        case tf
        case typescript
        case unknown
        case other(String)
    }
}

extension Datadog.IssueAttributes {
    public enum Platform: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case android
        case backend
        case browser
        case electron
        case flutter
        case ios
        case reactNative
        case roku
        case unknown
        case other(String)
    }
}

extension Datadog.IssueAttributes {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case acknowledged
        case resolved
        case ignored
        case excluded
        case other(String)
    }
}
