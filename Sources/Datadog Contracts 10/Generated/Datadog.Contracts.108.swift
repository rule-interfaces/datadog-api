import Coder_Macros
public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_2
public import Datadog_Types_23
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts10.V2.Security {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Vulnerabilities: Vulnerabilities.Interface, Sendable {
        public protocol Interface {
            var notificationRules: DatadogContracts10.V2.Security.Vulnerabilities.NotificationRules { get }
            func list(_ query: DatadogContracts10.V2.Security.Vulnerabilities.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ListVulnerabilitiesResponse
            func create(_ request: DatadogContracts10.V2.Security.Vulnerabilities.Request.Create) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts10.V2.Security.Vulnerabilities: HTTP.Interface {}

extension DatadogContracts10.V2.Security.Vulnerabilities.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security/vulnerabilities"
        HTTP.Query.form(DatadogContracts10.V2.Security.Vulnerabilities.Request.ListQuery.self)
    }
}

extension DatadogContracts10.V2.Security.Vulnerabilities.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security/vulnerabilities"
        HTTP.Body.json(DatadogContracts10.V2.Security.Vulnerabilities.Request.Create.self)
    }
}

extension DatadogContracts10.V2.Security.Vulnerabilities {
    public enum Request {}
}

extension DatadogContracts10.V2.Security.Vulnerabilities.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[token]")
        public var pageToken: String?
        @Named("page[number]")
        public var pageNumber: Int64?
        @Named("filter[type]")
        public var filterType: DatadogContracts10.V2.Security.Vulnerabilities.Request.ListQuery.FilterType?
        @Named("filter[cvss.base.score][`$op`]")
        public var filterCvssBaseScoreOp: Double?
        @Named("filter[cvss.base.severity]")
        public var filterCvssBaseSeverity: DatadogContracts10.V2.Security.Vulnerabilities.Request.ListQuery.FilterCvssBaseSeverity?
        @Named("filter[cvss.base.vector]")
        public var filterCvssBaseVector: String?
        @Named("filter[cvss.datadog.score][`$op`]")
        public var filterCvssDatadogScoreOp: Double?
        @Named("filter[cvss.datadog.severity]")
        public var filterCvssDatadogSeverity: DatadogContracts10.V2.Security.Vulnerabilities.Request.ListQuery.FilterCvssDatadogSeverity?
        @Named("filter[cvss.datadog.vector]")
        public var filterCvssDatadogVector: String?
        @Named("filter[status]")
        public var filterStatus: DatadogContracts10.V2.Security.Vulnerabilities.Request.ListQuery.FilterStatus?
        @Named("filter[tool]")
        public var filterTool: DatadogContracts10.V2.Security.Vulnerabilities.Request.ListQuery.FilterTool?
        @Named("filter[library.name]")
        public var filterLibraryName: String?
        @Named("filter[library.version]")
        public var filterLibraryVersion: String?
        @Named("filter[advisory.id]")
        public var filterAdvisoryId: String?
        @Named("filter[risks.exploitation_probability]")
        public var filterRisksExploitationProbability: Bool?
        @Named("filter[risks.poc_exploit_available]")
        public var filterRisksPocExploitAvailable: Bool?
        @Named("filter[risks.exploit_available]")
        public var filterRisksExploitAvailable: Bool?
        @Named("filter[risks.epss.score][`$op`]")
        public var filterRisksEpssScoreOp: Double?
        @Named("filter[risks.epss.severity]")
        public var filterRisksEpssSeverity: DatadogContracts10.V2.Security.Vulnerabilities.Request.ListQuery.FilterRisksEpssSeverity?
        @Named("filter[language]")
        public var filterLanguage: String?
        @Named("filter[ecosystem]")
        public var filterEcosystem: DatadogContracts10.V2.Security.Vulnerabilities.Request.ListQuery.FilterEcosystem?
        @Named("filter[code_location.location]")
        public var filterCodeLocationLocation: String?
        @Named("filter[code_location.file_path]")
        public var filterCodeLocationFilePath: String?
        @Named("filter[code_location.method]")
        public var filterCodeLocationMethod: String?
        @Named("filter[fix_available]")
        public var filterFixAvailable: Bool?
        @Named("filter[repo_digests]")
        public var filterRepoDigests: String?
        @Named("filter[origin]")
        public var filterOrigin: String?
        @Named("filter[running_kernel]")
        public var filterRunningKernel: Bool?
        @Named("filter[asset.name]")
        public var filterAssetName: String?
        @Named("filter[asset.type]")
        public var filterAssetType: DatadogContracts10.V2.Security.Vulnerabilities.Request.ListQuery.FilterAssetType?
        @Named("filter[asset.version.first]")
        public var filterAssetVersionFirst: String?
        @Named("filter[asset.version.last]")
        public var filterAssetVersionLast: String?
        @Named("filter[asset.repository_url]")
        public var filterAssetRepositoryUrl: String?
        @Named("filter[asset.risks.in_production]")
        public var filterAssetRisksInProduction: Bool?
        @Named("filter[asset.risks.under_attack]")
        public var filterAssetRisksUnderAttack: Bool?
        @Named("filter[asset.risks.is_publicly_accessible]")
        public var filterAssetRisksIsPubliclyAccessible: Bool?
        @Named("filter[asset.risks.has_privileged_access]")
        public var filterAssetRisksHasPrivilegedAccess: Bool?
        @Named("filter[asset.risks.has_access_to_sensitive_data]")
        public var filterAssetRisksHasAccessToSensitiveData: Bool?
        @Named("filter[asset.environments]")
        public var filterAssetEnvironments: String?
        @Named("filter[asset.teams]")
        public var filterAssetTeams: String?
        @Named("filter[asset.arch]")
        public var filterAssetArch: String?
        @Named("filter[asset.operating_system.name]")
        public var filterAssetOperatingSystemName: String?
        @Named("filter[asset.operating_system.version]")
        public var filterAssetOperatingSystemVersion: String?

        @inline(never)
        public init(
            pageToken: String? = nil,
            pageNumber: Int64? = nil,
            filterType: DatadogContracts10.V2.Security.Vulnerabilities.Request.ListQuery.FilterType? = nil,
            filterCvssBaseScoreOp: Double? = nil,
            filterCvssBaseSeverity: DatadogContracts10.V2.Security.Vulnerabilities.Request.ListQuery.FilterCvssBaseSeverity? = nil,
            filterCvssBaseVector: String? = nil,
            filterCvssDatadogScoreOp: Double? = nil,
            filterCvssDatadogSeverity: DatadogContracts10.V2.Security.Vulnerabilities.Request.ListQuery.FilterCvssDatadogSeverity? = nil,
            filterCvssDatadogVector: String? = nil,
            filterStatus: DatadogContracts10.V2.Security.Vulnerabilities.Request.ListQuery.FilterStatus? = nil,
            filterTool: DatadogContracts10.V2.Security.Vulnerabilities.Request.ListQuery.FilterTool? = nil,
            filterLibraryName: String? = nil,
            filterLibraryVersion: String? = nil,
            filterAdvisoryId: String? = nil,
            filterRisksExploitationProbability: Bool? = nil,
            filterRisksPocExploitAvailable: Bool? = nil,
            filterRisksExploitAvailable: Bool? = nil,
            filterRisksEpssScoreOp: Double? = nil,
            filterRisksEpssSeverity: DatadogContracts10.V2.Security.Vulnerabilities.Request.ListQuery.FilterRisksEpssSeverity? = nil,
            filterLanguage: String? = nil,
            filterEcosystem: DatadogContracts10.V2.Security.Vulnerabilities.Request.ListQuery.FilterEcosystem? = nil,
            filterCodeLocationLocation: String? = nil,
            filterCodeLocationFilePath: String? = nil,
            filterCodeLocationMethod: String? = nil,
            filterFixAvailable: Bool? = nil,
            filterRepoDigests: String? = nil,
            filterOrigin: String? = nil,
            filterRunningKernel: Bool? = nil,
            filterAssetName: String? = nil,
            filterAssetType: DatadogContracts10.V2.Security.Vulnerabilities.Request.ListQuery.FilterAssetType? = nil,
            filterAssetVersionFirst: String? = nil,
            filterAssetVersionLast: String? = nil,
            filterAssetRepositoryUrl: String? = nil,
            filterAssetRisksInProduction: Bool? = nil,
            filterAssetRisksUnderAttack: Bool? = nil,
            filterAssetRisksIsPubliclyAccessible: Bool? = nil,
            filterAssetRisksHasPrivilegedAccess: Bool? = nil,
            filterAssetRisksHasAccessToSensitiveData: Bool? = nil,
            filterAssetEnvironments: String? = nil,
            filterAssetTeams: String? = nil,
            filterAssetArch: String? = nil,
            filterAssetOperatingSystemName: String? = nil,
            filterAssetOperatingSystemVersion: String? = nil
        ) {
            self.pageToken = pageToken
            self.pageNumber = pageNumber
            self.filterType = filterType
            self.filterCvssBaseScoreOp = filterCvssBaseScoreOp
            self.filterCvssBaseSeverity = filterCvssBaseSeverity
            self.filterCvssBaseVector = filterCvssBaseVector
            self.filterCvssDatadogScoreOp = filterCvssDatadogScoreOp
            self.filterCvssDatadogSeverity = filterCvssDatadogSeverity
            self.filterCvssDatadogVector = filterCvssDatadogVector
            self.filterStatus = filterStatus
            self.filterTool = filterTool
            self.filterLibraryName = filterLibraryName
            self.filterLibraryVersion = filterLibraryVersion
            self.filterAdvisoryId = filterAdvisoryId
            self.filterRisksExploitationProbability = filterRisksExploitationProbability
            self.filterRisksPocExploitAvailable = filterRisksPocExploitAvailable
            self.filterRisksExploitAvailable = filterRisksExploitAvailable
            self.filterRisksEpssScoreOp = filterRisksEpssScoreOp
            self.filterRisksEpssSeverity = filterRisksEpssSeverity
            self.filterLanguage = filterLanguage
            self.filterEcosystem = filterEcosystem
            self.filterCodeLocationLocation = filterCodeLocationLocation
            self.filterCodeLocationFilePath = filterCodeLocationFilePath
            self.filterCodeLocationMethod = filterCodeLocationMethod
            self.filterFixAvailable = filterFixAvailable
            self.filterRepoDigests = filterRepoDigests
            self.filterOrigin = filterOrigin
            self.filterRunningKernel = filterRunningKernel
            self.filterAssetName = filterAssetName
            self.filterAssetType = filterAssetType
            self.filterAssetVersionFirst = filterAssetVersionFirst
            self.filterAssetVersionLast = filterAssetVersionLast
            self.filterAssetRepositoryUrl = filterAssetRepositoryUrl
            self.filterAssetRisksInProduction = filterAssetRisksInProduction
            self.filterAssetRisksUnderAttack = filterAssetRisksUnderAttack
            self.filterAssetRisksIsPubliclyAccessible = filterAssetRisksIsPubliclyAccessible
            self.filterAssetRisksHasPrivilegedAccess = filterAssetRisksHasPrivilegedAccess
            self.filterAssetRisksHasAccessToSensitiveData = filterAssetRisksHasAccessToSensitiveData
            self.filterAssetEnvironments = filterAssetEnvironments
            self.filterAssetTeams = filterAssetTeams
            self.filterAssetArch = filterAssetArch
            self.filterAssetOperatingSystemName = filterAssetOperatingSystemName
            self.filterAssetOperatingSystemVersion = filterAssetOperatingSystemVersion
        }
    }
}

extension DatadogContracts10.V2.Security.Vulnerabilities.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("bomFormat")
        public var bomFormat: String
        public var components: [Datadog.CycloneDXComponent]
        public var metadata: Datadog.CycloneDXMetadata
        @Named("specVersion")
        public var specVersion: String
        public var vulnerabilities: [Datadog.CycloneDXVulnerability]
        public var version: Int64?

        public init(
            bomFormat: String,
            components: [Datadog.CycloneDXComponent],
            metadata: Datadog.CycloneDXMetadata,
            specVersion: String,
            vulnerabilities: [Datadog.CycloneDXVulnerability],
            version: Int64? = nil
        ) {
            self.bomFormat = bomFormat
            self.components = components
            self.metadata = metadata
            self.specVersion = specVersion
            self.vulnerabilities = vulnerabilities
            self.version = version
        }
    }
}

extension DatadogContracts10.V2.Security.Vulnerabilities.Request.ListQuery.FilterType {
    public var description: String { rawValue }
}

extension DatadogContracts10.V2.Security.Vulnerabilities.Request.ListQuery.FilterCvssBaseSeverity {
    public var description: String { rawValue }
}

extension DatadogContracts10.V2.Security.Vulnerabilities.Request.ListQuery.FilterCvssDatadogSeverity {
    public var description: String { rawValue }
}

extension DatadogContracts10.V2.Security.Vulnerabilities.Request.ListQuery.FilterStatus {
    public var description: String { rawValue }
}

extension DatadogContracts10.V2.Security.Vulnerabilities.Request.ListQuery.FilterTool {
    public var description: String { rawValue }
}

extension DatadogContracts10.V2.Security.Vulnerabilities.Request.ListQuery.FilterRisksEpssSeverity {
    public var description: String { rawValue }
}

extension DatadogContracts10.V2.Security.Vulnerabilities.Request.ListQuery.FilterEcosystem {
    public var description: String { rawValue }
}

extension DatadogContracts10.V2.Security.Vulnerabilities.Request.ListQuery.FilterAssetType {
    public var description: String { rawValue }
}

extension DatadogContracts10.V2.Security.Vulnerabilities.Request.ListQuery {
    public enum FilterType: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case adminConsoleActive = "AdminConsoleActive"
        case codeInjection = "CodeInjection"
        case commandInjection = "CommandInjection"
        case componentWithKnownVulnerability = "ComponentWithKnownVulnerability"
        case dangerousWorkflows = "DangerousWorkflows"
        case defaultAppDeployed = "DefaultAppDeployed"
        case defaultHtmlEscapeInvalid = "DefaultHtmlEscapeInvalid"
        case directoryListingLeak = "DirectoryListingLeak"
        case emailHtmlInjection = "EmailHtmlInjection"
        case endOfLife = "EndOfLife"
        case hardcodedPassword = "HardcodedPassword"
        case hardcodedSecret = "HardcodedSecret"
        case headerInjection = "HeaderInjection"
        case hstsHeaderMissing = "HstsHeaderMissing"
        case insecureAuthProtocol = "InsecureAuthProtocol"
        case insecureCookie = "InsecureCookie"
        case insecureJspLayout = "InsecureJspLayout"
        case ldapInjection = "LdapInjection"
        case maliciousPackage = "MaliciousPackage"
        case mandatoryRemediation = "MandatoryRemediation"
        case noHttpOnlyCookie = "NoHttpOnlyCookie"
        case noSameSiteCookie = "NoSameSiteCookie"
        case noSqlMongoDbInjection = "NoSqlMongoDbInjection"
        case pathTraversal = "PathTraversal"
        case reflectionInjection = "ReflectionInjection"
        case riskyLicense = "RiskyLicense"
        case sessionRewriting = "SessionRewriting"
        case sessionRewritting = "SessionRewritting"
        case sessionTimeout = "SessionTimeout"
        case sqlInjection = "SqlInjection"
        case ssrf = "Ssrf"
        case stackTraceLeak = "StackTraceLeak"
        case templateInjection = "TemplateInjection"
        case trustBoundaryViolation = "TrustBoundaryViolation"
        case unmaintained = "Unmaintained"
        case untrustedDeserialization = "UntrustedDeserialization"
        case unvalidatedRedirect = "UnvalidatedRedirect"
        case verbTampering = "VerbTampering"
        case weakCipher = "WeakCipher"
        case weakHash = "WeakHash"
        case weakRandomness = "WeakRandomness"
        case xContentTypeHeaderMissing = "XContentTypeHeaderMissing"
        case xPathInjection = "XPathInjection"
        case xss = "Xss"
    }
}

extension DatadogContracts10.V2.Security.Vulnerabilities.Request.ListQuery {
    public enum FilterCvssBaseSeverity: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case unknown = "Unknown"
        case none = "None"
        case low = "Low"
        case medium = "Medium"
        case high = "High"
        case critical = "Critical"
    }
}

extension DatadogContracts10.V2.Security.Vulnerabilities.Request.ListQuery {
    public enum FilterCvssDatadogSeverity: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case unknown = "Unknown"
        case none = "None"
        case low = "Low"
        case medium = "Medium"
        case high = "High"
        case critical = "Critical"
    }
}

extension DatadogContracts10.V2.Security.Vulnerabilities.Request.ListQuery {
    public enum FilterStatus: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case open = "Open"
        case muted = "Muted"
        case remediated = "Remediated"
        case inProgress = "InProgress"
        case autoClosed = "AutoClosed"
    }
}

extension DatadogContracts10.V2.Security.Vulnerabilities.Request.ListQuery {
    public enum FilterTool: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case iast = "IAST"
        case sca = "SCA"
        case infra = "Infra"
        case sast = "SAST"
    }
}

extension DatadogContracts10.V2.Security.Vulnerabilities.Request.ListQuery {
    public enum FilterRisksEpssSeverity: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case unknown = "Unknown"
        case none = "None"
        case low = "Low"
        case medium = "Medium"
        case high = "High"
        case critical = "Critical"
    }
}

extension DatadogContracts10.V2.Security.Vulnerabilities.Request.ListQuery {
    public enum FilterEcosystem: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case pyPi = "PyPI"
        case maven = "Maven"
        case nuGet = "NuGet"
        case npm = "Npm"
        case rubyGems = "RubyGems"
        case go = "Go"
        case packagist = "Packagist"
        case deb = "Deb"
        case rpm = "Rpm"
        case apk = "Apk"
        case windows = "Windows"
        case generic = "Generic"
        case macOs = "MacOs"
        case oci = "Oci"
        case bottleRocket = "BottleRocket"
        case none = "None"
    }
}

extension DatadogContracts10.V2.Security.Vulnerabilities.Request.ListQuery {
    public enum FilterAssetType: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case repository = "Repository"
        case service = "Service"
        case host = "Host"
        case hostImage = "HostImage"
        case image = "Image"
        case serverlessFunction = "ServerlessFunction"
        case serverlessFunctionCode = "ServerlessFunctionCode"
    }
}
