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

extension DatadogContracts12.V2.Sourcemaps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Restore: Restore.Interface, Sendable {
        public protocol Interface {
            func update(_ query: DatadogContracts12.V2.Sourcemaps.Restore.Request.UpdateQuery) async throws(Datadog.Failure) -> Datadog.SourcemapsResponse
        }
    }
}

extension DatadogContracts12.V2.Sourcemaps.Restore: HTTP.Interface {}

extension DatadogContracts12.V2.Sourcemaps.Restore.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/sourcemaps/restore"
        HTTP.Query.form(DatadogContracts12.V2.Sourcemaps.Restore.Request.UpdateQuery.self)
    }
}

extension DatadogContracts12.V2.Sourcemaps.Restore {
    public enum Request {}
}

extension DatadogContracts12.V2.Sourcemaps.Restore.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form::Form.Coded {
        public var mapkind: DatadogContracts12.V2.Sourcemaps.Restore.Request.UpdateQuery.Mapkind
        public var dryRun: Bool
        public var symbolType: DatadogContracts12.V2.Sourcemaps.Restore.Request.UpdateQuery.SymbolType?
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
            mapkind: DatadogContracts12.V2.Sourcemaps.Restore.Request.UpdateQuery.Mapkind,
            dryRun: Bool,
            symbolType: DatadogContracts12.V2.Sourcemaps.Restore.Request.UpdateQuery.SymbolType? = nil,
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

extension DatadogContracts12.V2.Sourcemaps.Restore.Request.UpdateQuery.Mapkind {
    public var description: String { rawValue }
}

extension DatadogContracts12.V2.Sourcemaps.Restore.Request.UpdateQuery.SymbolType {
    public var description: String { rawValue }
}

extension DatadogContracts12.V2.Sourcemaps.Restore.Request.UpdateQuery {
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

extension DatadogContracts12.V2.Sourcemaps.Restore.Request.UpdateQuery {
    public enum SymbolType: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case dwarf
        case sourcemap
    }
}
