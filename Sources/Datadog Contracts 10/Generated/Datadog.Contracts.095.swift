import Coder_Macros
public import Datadog_Types
public import Datadog_Types_24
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
    public struct Sboms: Sboms.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts10.V2.Security.Sboms.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ListAssetsSBOMsResponse
            func get(assetType: String, _ query: DatadogContracts10.V2.Security.Sboms.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.GetSBOMResponse
        }
    }
}

extension DatadogContracts10.V2.Security.Sboms: HTTP.Interface {}

extension DatadogContracts10.V2.Security.Sboms.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security/sboms"
        HTTP.Query.form(DatadogContracts10.V2.Security.Sboms.Request.ListQuery.self)
    }
}

extension DatadogContracts10.V2.Security.Sboms.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security/sboms"
        \.assetType
        HTTP.Query.form(DatadogContracts10.V2.Security.Sboms.Request.GetQuery.self)
    }
}

extension DatadogContracts10.V2.Security.Sboms {
    public enum Request {}
}

extension DatadogContracts10.V2.Security.Sboms.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[token]")
        public var pageToken: String?
        @Named("page[number]")
        public var pageNumber: Int64?
        @Named("filter[asset_type]")
        public var filterAssetType: DatadogContracts10.V2.Security.Sboms.Request.ListQuery.FilterAssetType?
        @Named("filter[asset_name]")
        public var filterAssetName: String?
        @Named("filter[package_name]")
        public var filterPackageName: String?
        @Named("filter[package_version]")
        public var filterPackageVersion: String?
        @Named("filter[license_name]")
        public var filterLicenseName: String?
        @Named("filter[license_type]")
        public var filterLicenseType: DatadogContracts10.V2.Security.Sboms.Request.ListQuery.FilterLicenseType?

        public init(
            pageToken: String? = nil,
            pageNumber: Int64? = nil,
            filterAssetType: DatadogContracts10.V2.Security.Sboms.Request.ListQuery.FilterAssetType? = nil,
            filterAssetName: String? = nil,
            filterPackageName: String? = nil,
            filterPackageVersion: String? = nil,
            filterLicenseName: String? = nil,
            filterLicenseType: DatadogContracts10.V2.Security.Sboms.Request.ListQuery.FilterLicenseType? = nil
        ) {
            self.pageToken = pageToken
            self.pageNumber = pageNumber
            self.filterAssetType = filterAssetType
            self.filterAssetName = filterAssetName
            self.filterPackageName = filterPackageName
            self.filterPackageVersion = filterPackageVersion
            self.filterLicenseName = filterLicenseName
            self.filterLicenseType = filterLicenseType
        }
    }
}

extension DatadogContracts10.V2.Security.Sboms.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[asset_name]")
        public var filterAssetName: String
        @Named("filter[repo_digest]")
        public var filterRepoDigest: String?
        @Named("ext:format")
        public var extFormat: DatadogContracts10.V2.Security.Sboms.Request.GetQuery.ExtFormat?

        public init(filterAssetName: String, filterRepoDigest: String? = nil, extFormat: DatadogContracts10.V2.Security.Sboms.Request.GetQuery.ExtFormat? = nil) {
            self.filterAssetName = filterAssetName
            self.filterRepoDigest = filterRepoDigest
            self.extFormat = extFormat
        }
    }
}

extension DatadogContracts10.V2.Security.Sboms.Request.ListQuery.FilterAssetType {
    public var description: String { rawValue }
}

extension DatadogContracts10.V2.Security.Sboms.Request.ListQuery.FilterLicenseType {
    public var description: String { rawValue }
}

extension DatadogContracts10.V2.Security.Sboms.Request.ListQuery {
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

extension DatadogContracts10.V2.Security.Sboms.Request.ListQuery {
    public enum FilterLicenseType: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case networkStrongCopyleft = "network_strong_copyleft"
        case nonStandardCopyleft = "non_standard_copyleft"
        case otherNonFree = "other_non_free"
        case otherNonStandard = "other_non_standard"
        case permissive
        case publicDomain = "public_domain"
        case strongCopyleft = "strong_copyleft"
        case weakCopyleft = "weak_copyleft"
    }
}

extension DatadogContracts10.V2.Security.Sboms.Request.GetQuery.ExtFormat {
    public var description: String { rawValue }
}

extension DatadogContracts10.V2.Security.Sboms.Request.GetQuery {
    public enum ExtFormat: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case cycloneDx = "CycloneDX"
        case spdx = "SPDX"
    }
}
