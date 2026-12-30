public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlutterSourcemapAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public let mapkind: Datadog.FlutterSourcemapAttributes.Mapkind
        public var size: Int64
        public var arch: String?
        public var service: String?
        public var variant: String?
        public var version: String?

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, size: Int64, arch: String? = nil, service: String? = nil, variant: String? = nil, version: String? = nil) {
            self.createdAt = createdAt
            self.size = size
            self.arch = arch
            self.service = service
            self.variant = variant
            self.version = version
            self.mapkind = .flutter
        }

        private init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            mapkind: Datadog.FlutterSourcemapAttributes.Mapkind,
            size: Int64,
            arch: String?,
            service: String?,
            variant: String?,
            version: String?
        ) {
            self.createdAt = createdAt
            self.mapkind = mapkind
            self.size = size
            self.arch = arch
            self.service = service
            self.variant = variant
            self.version = version
        }
    }
}

extension Datadog.FlutterSourcemapAttributes.Mapkind {
    public var description: String { rawValue }
}

extension Datadog.FlutterSourcemapAttributes {
    public enum Mapkind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flutter
    }
}
