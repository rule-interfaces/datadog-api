public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WASMSourcemapAttributes: Hashable, Sendable, JSON.Coded {
        public let mapkind: Datadog.WASMSourcemapAttributes.Mapkind
        public var buildId: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var fileName: String?
        public var size: Int64?

        public init(buildId: String? = nil, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, fileName: String? = nil, size: Int64? = nil) {
            self.buildId = buildId
            self.createdAt = createdAt
            self.fileName = fileName
            self.size = size
            self.mapkind = .wasm
        }

        private init(mapkind: Datadog.WASMSourcemapAttributes.Mapkind, buildId: String?, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?, fileName: String?, size: Int64?) {
            self.mapkind = mapkind
            self.buildId = buildId
            self.createdAt = createdAt
            self.fileName = fileName
            self.size = size
        }
    }
}

extension Datadog.WASMSourcemapAttributes.Mapkind {
    public var description: String { rawValue }
}

extension Datadog.WASMSourcemapAttributes {
    public enum Mapkind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case wasm
    }
}
