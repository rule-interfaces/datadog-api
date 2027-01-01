import Coder_Macros
public import Datadog_Types
public import Datadog_Types_22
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
    public struct ScannedAssetsMetadata: ScannedAssetsMetadata.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts10.V2.Security.ScannedAssetsMetadata.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ScannedAssetsMetadata
        }
    }
}

extension DatadogContracts10.V2.Security.ScannedAssetsMetadata: HTTP.Interface {}

extension DatadogContracts10.V2.Security.ScannedAssetsMetadata.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security/scanned-assets-metadata"
        HTTP.Query.form(DatadogContracts10.V2.Security.ScannedAssetsMetadata.Request.ListQuery.self)
    }
}

extension DatadogContracts10.V2.Security.ScannedAssetsMetadata {
    public enum Request {}
}

extension DatadogContracts10.V2.Security.ScannedAssetsMetadata.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[token]")
        public var pageToken: String?
        @Named("page[number]")
        public var pageNumber: Int64?
        @Named("filter[asset.type]")
        public var filterAssetType: DatadogContracts10.V2.Security.ScannedAssetsMetadata.Request.ListQuery.FilterAssetType?
        @Named("filter[asset.name]")
        public var filterAssetName: String?
        @Named("filter[last_success.origin]")
        public var filterLastSuccessOrigin: String?
        @Named("filter[last_success.env]")
        public var filterLastSuccessEnv: String?

        public init(
            pageToken: String? = nil,
            pageNumber: Int64? = nil,
            filterAssetType: DatadogContracts10.V2.Security.ScannedAssetsMetadata.Request.ListQuery.FilterAssetType? = nil,
            filterAssetName: String? = nil,
            filterLastSuccessOrigin: String? = nil,
            filterLastSuccessEnv: String? = nil
        ) {
            self.pageToken = pageToken
            self.pageNumber = pageNumber
            self.filterAssetType = filterAssetType
            self.filterAssetName = filterAssetName
            self.filterLastSuccessOrigin = filterLastSuccessOrigin
            self.filterLastSuccessEnv = filterLastSuccessEnv
        }
    }
}

extension DatadogContracts10.V2.Security.ScannedAssetsMetadata.Request.ListQuery.FilterAssetType {
    public var description: String { rawValue }
}

extension DatadogContracts10.V2.Security.ScannedAssetsMetadata.Request.ListQuery {
    public enum FilterAssetType: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case host = "Host"
        case hostImage = "HostImage"
        case image = "Image"
    }
}
