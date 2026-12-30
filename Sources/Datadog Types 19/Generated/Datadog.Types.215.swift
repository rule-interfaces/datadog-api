public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_15
public import Datadog_Types_2
public import Datadog_Types_4
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VulnerabilityAttributes: Hashable, Sendable, JSON.Coded {
        public var cveList: [String]
        public var cvss: Datadog.VulnerabilityCvss
        public var description: String
        public var exposureTime: Int64
        public var firstDetection: String
        public var fixAvailable: Bool
        public var language: String
        public var lastDetection: String
        public var origin: [String]
        public var remediations: [Datadog.Remediation]
        public var risks: Datadog.VulnerabilityRisks
        public var status: Datadog.VulnerabilityAttributes.Status
        public var title: String
        public var tool: Datadog.VulnerabilityAttributes.Tool
        public var type: Datadog.VulnerabilityAttributes.TypeValue
        public var advisory: Datadog.VulnerabilityAdvisory?
        public var advisoryId: String?
        public var codeLocation: Datadog.CodeLocation?
        public var dependencyLocations: Datadog.VulnerabilityDependencyLocations?
        public var ecosystem: Datadog.VulnerabilityAttributes.Ecosystem?
        public var library: Datadog.Library?
        public var repoDigests: [String]?
        public var runningKernel: Bool?

        @inline(never)
        public init(
            cveList: [String],
            cvss: Datadog.VulnerabilityCvss,
            description: String,
            exposureTime: Int64,
            firstDetection: String,
            fixAvailable: Bool,
            language: String,
            lastDetection: String,
            origin: [String],
            remediations: [Datadog.Remediation],
            risks: Datadog.VulnerabilityRisks,
            status: Datadog.VulnerabilityAttributes.Status,
            title: String,
            tool: Datadog.VulnerabilityAttributes.Tool,
            type: Datadog.VulnerabilityAttributes.TypeValue,
            advisory: Datadog.VulnerabilityAdvisory? = nil,
            advisoryId: String? = nil,
            codeLocation: Datadog.CodeLocation? = nil,
            dependencyLocations: Datadog.VulnerabilityDependencyLocations? = nil,
            ecosystem: Datadog.VulnerabilityAttributes.Ecosystem? = nil,
            library: Datadog.Library? = nil,
            repoDigests: [String]? = nil,
            runningKernel: Bool? = nil
        ) {
            self.cveList = cveList
            self.cvss = cvss
            self.description = description
            self.exposureTime = exposureTime
            self.firstDetection = firstDetection
            self.fixAvailable = fixAvailable
            self.language = language
            self.lastDetection = lastDetection
            self.origin = origin
            self.remediations = remediations
            self.risks = risks
            self.status = status
            self.title = title
            self.tool = tool
            self.type = type
            self.advisory = advisory
            self.advisoryId = advisoryId
            self.codeLocation = codeLocation
            self.dependencyLocations = dependencyLocations
            self.ecosystem = ecosystem
            self.library = library
            self.repoDigests = repoDigests
            self.runningKernel = runningKernel
        }
    }
}

extension Datadog.VulnerabilityAttributes.Ecosystem {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PyPI": .pyPi
            case "Maven": .maven
            case "NuGet": .nuGet
            case "Npm": .npm
            case "RubyGems": .rubyGems
            case "Go": .go
            case "Packagist": .packagist
            case "Deb": .deb
            case "Rpm": .rpm
            case "Apk": .apk
            case "Windows": .windows
            case "Generic": .generic
            case "MacOs": .macOs
            case "Oci": .oci
            case "BottleRocket": .bottleRocket
            case "None": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pyPi: "PyPI"
        case .maven: "Maven"
        case .nuGet: "NuGet"
        case .npm: "Npm"
        case .rubyGems: "RubyGems"
        case .go: "Go"
        case .packagist: "Packagist"
        case .deb: "Deb"
        case .rpm: "Rpm"
        case .apk: "Apk"
        case .windows: "Windows"
        case .generic: "Generic"
        case .macOs: "MacOs"
        case .oci: "Oci"
        case .bottleRocket: "BottleRocket"
        case .none: "None"
        case .other(let value): value
        }
    }
}

extension Datadog.VulnerabilityAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Open": .open
            case "Muted": .muted
            case "Remediated": .remediated
            case "InProgress": .inProgress
            case "AutoClosed": .autoClosed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "Open"
        case .muted: "Muted"
        case .remediated: "Remediated"
        case .inProgress: "InProgress"
        case .autoClosed: "AutoClosed"
        case .other(let value): value
        }
    }
}

extension Datadog.VulnerabilityAttributes.Tool {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IAST": .iast
            case "SCA": .sca
            case "Infra": .infra
            case "SAST": .sast
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .iast: "IAST"
        case .sca: "SCA"
        case .infra: "Infra"
        case .sast: "SAST"
        case .other(let value): value
        }
    }
}

extension Datadog.VulnerabilityAttributes.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AdminConsoleActive": .adminConsoleActive
            case "CodeInjection": .codeInjection
            case "CommandInjection": .commandInjection
            case "ComponentWithKnownVulnerability": .componentWithKnownVulnerability
            case "DangerousWorkflows": .dangerousWorkflows
            case "DefaultAppDeployed": .defaultAppDeployed
            case "DefaultHtmlEscapeInvalid": .defaultHtmlEscapeInvalid
            case "DirectoryListingLeak": .directoryListingLeak
            case "EmailHtmlInjection": .emailHtmlInjection
            case "EndOfLife": .endOfLife
            case "HardcodedPassword": .hardcodedPassword
            case "HardcodedSecret": .hardcodedSecret
            case "HeaderInjection": .headerInjection
            case "HstsHeaderMissing": .hstsHeaderMissing
            case "InsecureAuthProtocol": .insecureAuthProtocol
            case "InsecureCookie": .insecureCookie
            case "InsecureJspLayout": .insecureJspLayout
            case "LdapInjection": .ldapInjection
            case "MaliciousPackage": .maliciousPackage
            case "MandatoryRemediation": .mandatoryRemediation
            case "NoHttpOnlyCookie": .noHttpOnlyCookie
            case "NoSameSiteCookie": .noSameSiteCookie
            case "NoSqlMongoDbInjection": .noSqlMongoDbInjection
            case "PathTraversal": .pathTraversal
            case "ReflectionInjection": .reflectionInjection
            case "RiskyLicense": .riskyLicense
            case "SessionRewriting": .sessionRewriting
            case "SessionRewritting": .sessionRewritting
            case "SessionTimeout": .sessionTimeout
            case "SqlInjection": .sqlInjection
            case "Ssrf": .ssrf
            case "StackTraceLeak": .stackTraceLeak
            case "TemplateInjection": .templateInjection
            case "TrustBoundaryViolation": .trustBoundaryViolation
            case "Unmaintained": .unmaintained
            case "UntrustedDeserialization": .untrustedDeserialization
            case "UnvalidatedRedirect": .unvalidatedRedirect
            case "VerbTampering": .verbTampering
            case "WeakCipher": .weakCipher
            case "WeakHash": .weakHash
            case "WeakRandomness": .weakRandomness
            case "XContentTypeHeaderMissing": .xContentTypeHeaderMissing
            case "XPathInjection": .xPathInjection
            case "Xss": .xss
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adminConsoleActive: "AdminConsoleActive"
        case .codeInjection: "CodeInjection"
        case .commandInjection: "CommandInjection"
        case .componentWithKnownVulnerability: "ComponentWithKnownVulnerability"
        case .dangerousWorkflows: "DangerousWorkflows"
        case .defaultAppDeployed: "DefaultAppDeployed"
        case .defaultHtmlEscapeInvalid: "DefaultHtmlEscapeInvalid"
        case .directoryListingLeak: "DirectoryListingLeak"
        case .emailHtmlInjection: "EmailHtmlInjection"
        case .endOfLife: "EndOfLife"
        case .hardcodedPassword: "HardcodedPassword"
        case .hardcodedSecret: "HardcodedSecret"
        case .headerInjection: "HeaderInjection"
        case .hstsHeaderMissing: "HstsHeaderMissing"
        case .insecureAuthProtocol: "InsecureAuthProtocol"
        case .insecureCookie: "InsecureCookie"
        case .insecureJspLayout: "InsecureJspLayout"
        case .ldapInjection: "LdapInjection"
        case .maliciousPackage: "MaliciousPackage"
        case .mandatoryRemediation: "MandatoryRemediation"
        case .noHttpOnlyCookie: "NoHttpOnlyCookie"
        case .noSameSiteCookie: "NoSameSiteCookie"
        case .noSqlMongoDbInjection: "NoSqlMongoDbInjection"
        case .pathTraversal: "PathTraversal"
        case .reflectionInjection: "ReflectionInjection"
        case .riskyLicense: "RiskyLicense"
        case .sessionRewriting: "SessionRewriting"
        case .sessionRewritting: "SessionRewritting"
        case .sessionTimeout: "SessionTimeout"
        case .sqlInjection: "SqlInjection"
        case .ssrf: "Ssrf"
        case .stackTraceLeak: "StackTraceLeak"
        case .templateInjection: "TemplateInjection"
        case .trustBoundaryViolation: "TrustBoundaryViolation"
        case .unmaintained: "Unmaintained"
        case .untrustedDeserialization: "UntrustedDeserialization"
        case .unvalidatedRedirect: "UnvalidatedRedirect"
        case .verbTampering: "VerbTampering"
        case .weakCipher: "WeakCipher"
        case .weakHash: "WeakHash"
        case .weakRandomness: "WeakRandomness"
        case .xContentTypeHeaderMissing: "XContentTypeHeaderMissing"
        case .xPathInjection: "XPathInjection"
        case .xss: "Xss"
        case .other(let value): value
        }
    }
}

extension Datadog.VulnerabilityAttributes {
    public enum Ecosystem: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pyPi
        case maven
        case nuGet
        case npm
        case rubyGems
        case go
        case packagist
        case deb
        case rpm
        case apk
        case windows
        case generic
        case macOs
        case oci
        case bottleRocket
        case none
        case other(String)
    }
}

extension Datadog.VulnerabilityAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case muted
        case remediated
        case inProgress
        case autoClosed
        case other(String)
    }
}

extension Datadog.VulnerabilityAttributes {
    public enum Tool: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case iast
        case sca
        case infra
        case sast
        case other(String)
    }
}

extension Datadog.VulnerabilityAttributes {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adminConsoleActive
        case codeInjection
        case commandInjection
        case componentWithKnownVulnerability
        case dangerousWorkflows
        case defaultAppDeployed
        case defaultHtmlEscapeInvalid
        case directoryListingLeak
        case emailHtmlInjection
        case endOfLife
        case hardcodedPassword
        case hardcodedSecret
        case headerInjection
        case hstsHeaderMissing
        case insecureAuthProtocol
        case insecureCookie
        case insecureJspLayout
        case ldapInjection
        case maliciousPackage
        case mandatoryRemediation
        case noHttpOnlyCookie
        case noSameSiteCookie
        case noSqlMongoDbInjection
        case pathTraversal
        case reflectionInjection
        case riskyLicense
        case sessionRewriting
        case sessionRewritting
        case sessionTimeout
        case sqlInjection
        case ssrf
        case stackTraceLeak
        case templateInjection
        case trustBoundaryViolation
        case unmaintained
        case untrustedDeserialization
        case unvalidatedRedirect
        case verbTampering
        case weakCipher
        case weakHash
        case weakRandomness
        case xContentTypeHeaderMissing
        case xPathInjection
        case xss
        case other(String)
    }
}
