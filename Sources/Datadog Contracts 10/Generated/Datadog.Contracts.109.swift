import Coder_Macros
public import Datadog_Types
public import Datadog_Types_21
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts10.V2.Security {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct VulnerableAssets: VulnerableAssets.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts10.V2.Security.VulnerableAssets.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ListVulnerableAssetsResponse
        }
    }
}

extension DatadogContracts10.V2.Security.VulnerableAssets: HTTP.Interface {}

extension DatadogContracts10.V2.Security.VulnerableAssets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security/vulnerable-assets"
        HTTP.Query.form(DatadogContracts10.V2.Security.VulnerableAssets.Request.ListQuery.self)
    }
}

extension DatadogContracts10.V2.Security.VulnerableAssets {
    public enum Request {}
}

extension DatadogContracts10.V2.Security.VulnerableAssets.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[token]")
        public var pageToken: String?
        @Named("page[number]")
        public var pageNumber: Int64?
        @Named("filter[name]")
        public var filterName: String?
        @Named("filter[type]")
        public var filterType: DatadogContracts10.V2.Security.VulnerableAssets.Request.ListQuery.FilterType?
        @Named("filter[version.first]")
        public var filterVersionFirst: String?
        @Named("filter[version.last]")
        public var filterVersionLast: String?
        @Named("filter[repository_url]")
        public var filterRepositoryUrl: String?
        @Named("filter[risks.in_production]")
        public var filterRisksInProduction: Bool?
        @Named("filter[risks.under_attack]")
        public var filterRisksUnderAttack: Bool?
        @Named("filter[risks.is_publicly_accessible]")
        public var filterRisksIsPubliclyAccessible: Bool?
        @Named("filter[risks.has_privileged_access]")
        public var filterRisksHasPrivilegedAccess: Bool?
        @Named("filter[risks.has_access_to_sensitive_data]")
        public var filterRisksHasAccessToSensitiveData: Bool?
        @Named("filter[environments]")
        public var filterEnvironments: String?
        @Named("filter[teams]")
        public var filterTeams: String?
        @Named("filter[arch]")
        public var filterArch: String?
        @Named("filter[operating_system.name]")
        public var filterOperatingSystemName: String?
        @Named("filter[operating_system.version]")
        public var filterOperatingSystemVersion: String?

        public init(
            pageToken: String? = nil,
            pageNumber: Int64? = nil,
            filterName: String? = nil,
            filterType: DatadogContracts10.V2.Security.VulnerableAssets.Request.ListQuery.FilterType? = nil,
            filterVersionFirst: String? = nil,
            filterVersionLast: String? = nil,
            filterRepositoryUrl: String? = nil,
            filterRisksInProduction: Bool? = nil,
            filterRisksUnderAttack: Bool? = nil,
            filterRisksIsPubliclyAccessible: Bool? = nil,
            filterRisksHasPrivilegedAccess: Bool? = nil,
            filterRisksHasAccessToSensitiveData: Bool? = nil,
            filterEnvironments: String? = nil,
            filterTeams: String? = nil,
            filterArch: String? = nil,
            filterOperatingSystemName: String? = nil,
            filterOperatingSystemVersion: String? = nil
        ) {
            self.pageToken = pageToken
            self.pageNumber = pageNumber
            self.filterName = filterName
            self.filterType = filterType
            self.filterVersionFirst = filterVersionFirst
            self.filterVersionLast = filterVersionLast
            self.filterRepositoryUrl = filterRepositoryUrl
            self.filterRisksInProduction = filterRisksInProduction
            self.filterRisksUnderAttack = filterRisksUnderAttack
            self.filterRisksIsPubliclyAccessible = filterRisksIsPubliclyAccessible
            self.filterRisksHasPrivilegedAccess = filterRisksHasPrivilegedAccess
            self.filterRisksHasAccessToSensitiveData = filterRisksHasAccessToSensitiveData
            self.filterEnvironments = filterEnvironments
            self.filterTeams = filterTeams
            self.filterArch = filterArch
            self.filterOperatingSystemName = filterOperatingSystemName
            self.filterOperatingSystemVersion = filterOperatingSystemVersion
        }
    }
}

extension DatadogContracts10.V2.Security.VulnerableAssets.Request.ListQuery.FilterType {
    public var description: String { rawValue }
}

extension DatadogContracts10.V2.Security.VulnerableAssets.Request.ListQuery {
    public enum FilterType: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case repository = "Repository"
        case service = "Service"
        case host = "Host"
        case hostImage = "HostImage"
        case image = "Image"
        case serverlessFunction = "ServerlessFunction"
        case serverlessFunctionCode = "ServerlessFunctionCode"
    }
}
