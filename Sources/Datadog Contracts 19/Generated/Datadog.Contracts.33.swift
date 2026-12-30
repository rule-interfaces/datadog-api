public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_19
public import Datadog_Types_22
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

extension DatadogContracts19.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sourcemaps: Sourcemaps.Interface, Sendable {
        public protocol Interface {
            var list: DatadogContracts19.V2.Sourcemaps.List { get }
            var restore: DatadogContracts19.V2.Sourcemaps.Restore { get }
            var serviceRepositoryInfo: DatadogContracts19.V2.Sourcemaps.ServiceRepositoryInfo { get }
            func get(_ query: DatadogContracts19.V2.Sourcemaps.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.SourcemapFileResponse
            func delete(_ query: DatadogContracts19.V2.Sourcemaps.Request.DeleteQuery) async throws(Datadog.Failure) -> Datadog.SourcemapsResponse
        }
    }
}

extension DatadogContracts19.V2.Sourcemaps: HTTP.Interface {}

extension DatadogContracts19.V2.Sourcemaps.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/sourcemaps"
        HTTP.Query.form(DatadogContracts19.V2.Sourcemaps.Request.GetQuery.self)
    }
}

extension DatadogContracts19.V2.Sourcemaps.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/sourcemaps"
        HTTP.Query.form(
            DatadogContracts19.V2.Sourcemaps.Request.DeleteQuery.self
        ).minimum(
            1,
            "filter[service]"
        ) { $0.filterService?.count }.minimum(
            1,
            "filter[version]"
        ) { $0.filterVersion?.count }.minimum(1, "filter[variant]") { $0.filterVariant?.count }.minimum(1, "filter[id]") { $0.filterId?.count }.minimum(
            1,
            "filter[build_id]"
        ) { $0.filterBuildId?.count }.minimum(1, "filter[uuid]") { $0.filterUuid?.count }.minimum(1, "filter[platform]") { $0.filterPlatform?.count }.minimum(
            1,
            "filter[build_number]"
        ) { $0.filterBuildNumber?.count }.minimum(1, "filter[bundle_name]") { $0.filterBundleName?.count }.minimum(1, "filter[arch]") { $0.filterArch?.count }.minimum(
            1,
            "filter[symbol_source]"
        ) { $0.filterSymbolSource?.count }.minimum(1, "filter[origin]") { $0.filterOrigin?.count }.minimum(
            1,
            "filter[origin_version]"
        ) {
            $0.filterOriginVersion?.count
        }
    }
}

extension DatadogContracts19.V2.Sourcemaps {
    public enum Request {}
}

extension DatadogContracts19.V2.Sourcemaps.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var debugId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var filename: String?
        public var service: String?
        public var version: String?

        public init(debugId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, filename: String? = nil, service: String? = nil, version: String? = nil) {
            self.debugId = debugId
            self.filename = filename
            self.service = service
            self.version = version
        }
    }
}

extension DatadogContracts19.V2.Sourcemaps.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form::Form.Coded {
        public var mapkind: DatadogContracts19.V2.Sourcemaps.Request.DeleteQuery.Mapkind
        public var dryRun: Bool
        public var symbolType: DatadogContracts19.V2.Sourcemaps.Request.DeleteQuery.SymbolType?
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
        public var filterDebugId: String?
        @Named("filter[gnu_build_id]")
        public var filterGnuBuildId: String?
        @Named("filter[go_build_id]")
        public var filterGoBuildId: String?
        @Named("filter[file_hash]")
        public var filterFileHash: String?

        public init(
            mapkind: DatadogContracts19.V2.Sourcemaps.Request.DeleteQuery.Mapkind,
            dryRun: Bool,
            symbolType: DatadogContracts19.V2.Sourcemaps.Request.DeleteQuery.SymbolType? = nil,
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
            filterDebugId: String? = nil,
            filterGnuBuildId: String? = nil,
            filterGoBuildId: String? = nil,
            filterFileHash: String? = nil
        ) {
            self.mapkind = mapkind
            self.dryRun = dryRun
            self.symbolType = symbolType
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

extension DatadogContracts19.V2.Sourcemaps.Request.DeleteQuery.Mapkind {
    public var description: String { rawValue }
}

extension DatadogContracts19.V2.Sourcemaps.Request.DeleteQuery.SymbolType {
    public var description: String { rawValue }
}

extension DatadogContracts19.V2.Sourcemaps.Request.DeleteQuery {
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

extension DatadogContracts19.V2.Sourcemaps.Request.DeleteQuery {
    public enum SymbolType: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case dwarf
        case sourcemap
    }
}
