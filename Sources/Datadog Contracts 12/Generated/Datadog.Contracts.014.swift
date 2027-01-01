public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_21
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562

extension DatadogContracts12.V2.Sourcemaps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ query: DatadogContracts12.V2.Sourcemaps.List.RequestValues.CallAsFunctionQuery) async throws(Datadog.Failure) -> Datadog.ListSourcemapsResponse
        }
    }
}

extension DatadogContracts12.V2.Sourcemaps.List: HTTP.Interface {}

extension DatadogContracts12.V2.Sourcemaps.List.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/sourcemaps/list"
        HTTP.Query.form(DatadogContracts12.V2.Sourcemaps.List.RequestValues.CallAsFunctionQuery.self)
    }
}

extension DatadogContracts12.V2.Sourcemaps.List {
    public enum RequestValues {}
}

extension DatadogContracts12.V2.Sourcemaps.List.RequestValues {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form::Form.Coded {
        public var searchBy: String?
        public var mapkind: DatadogContracts12.V2.Sourcemaps.List.RequestValues.CallAsFunctionQuery.Mapkind?
        public var symbolType: DatadogContracts12.V2.Sourcemaps.List.RequestValues.CallAsFunctionQuery.SymbolType?
        @Named("page[after]")
        public var pageAfter: String?
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[number]")
        public var pageNumber: Int64?
        @Named("filter[service]")
        public var filterService: [String]?
        @Named("filter[version]")
        public var filterVersion: [String]?
        @Named("filter[variant]")
        public var filterVariant: [String]?
        @Named("filter[id]")
        public var filterId: [String]?
        @Named("filter[build_id]")
        public var filterBuildId: [String]?
        @Named("filter[uuid]")
        public var filterUuid: [String]?
        @Named("filter[platform]")
        public var filterPlatform: [String]?
        @Named("filter[build_number]")
        public var filterBuildNumber: [String]?
        @Named("filter[bundle_name]")
        public var filterBundleName: [String]?
        @Named("filter[arch]")
        public var filterArch: [String]?
        @Named("filter[symbol_source]")
        public var filterSymbolSource: [String]?
        @Named("filter[origin]")
        public var filterOrigin: [String]?
        @Named("filter[origin_version]")
        public var filterOriginVersion: [String]?
        @Named("filter[filename]")
        public var filterFilename: String?
        @Named("filter[debug_id]")
        public var filterDebugId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("filter[gnu_build_id]")
        public var filterGnuBuildId: String?
        @Named("filter[go_build_id]")
        public var filterGoBuildId: String?
        @Named("filter[file_hash]")
        public var filterFileHash: String?

        public init(
            searchBy: String? = nil,
            mapkind: DatadogContracts12.V2.Sourcemaps.List.RequestValues.CallAsFunctionQuery.Mapkind? = nil,
            symbolType: DatadogContracts12.V2.Sourcemaps.List.RequestValues.CallAsFunctionQuery.SymbolType? = nil,
            pageAfter: String? = nil,
            pageSize: Int64? = nil,
            pageNumber: Int64? = nil,
            filterService: [String]? = nil,
            filterVersion: [String]? = nil,
            filterVariant: [String]? = nil,
            filterId: [String]? = nil,
            filterBuildId: [String]? = nil,
            filterUuid: [String]? = nil,
            filterPlatform: [String]? = nil,
            filterBuildNumber: [String]? = nil,
            filterBundleName: [String]? = nil,
            filterArch: [String]? = nil,
            filterSymbolSource: [String]? = nil,
            filterOrigin: [String]? = nil,
            filterOriginVersion: [String]? = nil,
            filterFilename: String? = nil,
            filterDebugId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            filterGnuBuildId: String? = nil,
            filterGoBuildId: String? = nil,
            filterFileHash: String? = nil
        ) {
            self.searchBy = searchBy
            self.mapkind = mapkind
            self.symbolType = symbolType
            self.pageAfter = pageAfter
            self.pageSize = pageSize
            self.pageNumber = pageNumber
            self.filterService = filterService
            self.filterVersion = filterVersion
            self.filterVariant = filterVariant
            self.filterId = filterId
            self.filterBuildId = filterBuildId
            self.filterUuid = filterUuid
            self.filterPlatform = filterPlatform
            self.filterBuildNumber = filterBuildNumber
            self.filterBundleName = filterBundleName
            self.filterArch = filterArch
            self.filterSymbolSource = filterSymbolSource
            self.filterOrigin = filterOrigin
            self.filterOriginVersion = filterOriginVersion
            self.filterFilename = filterFilename
            self.filterDebugId = filterDebugId
            self.filterGnuBuildId = filterGnuBuildId
            self.filterGoBuildId = filterGoBuildId
            self.filterFileHash = filterFileHash
        }
    }
}

extension DatadogContracts12.V2.Sourcemaps.List.RequestValues.CallAsFunctionQuery.Mapkind {
    public var description: String { rawValue }
}

extension DatadogContracts12.V2.Sourcemaps.List.RequestValues.CallAsFunctionQuery.SymbolType {
    public var description: String { rawValue }
}

extension DatadogContracts12.V2.Sourcemaps.List.RequestValues.CallAsFunctionQuery {
    public enum Mapkind: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case js
        case jvm
        case ios
        case react
        case flutter
        case elf
        case ndk
        case il2cpp
        case wasm
        case portablePdb = "portable_pdb"
    }
}

extension DatadogContracts12.V2.Sourcemaps.List.RequestValues.CallAsFunctionQuery {
    public enum SymbolType: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case dwarf
        case sourcemap
    }
}
