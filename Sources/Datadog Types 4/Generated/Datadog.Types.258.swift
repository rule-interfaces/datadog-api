public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JVMSourcemapAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public let mapkind: Datadog.JVMSourcemapAttributes.Mapkind
        public var size: Int64
        public var buildId: String?
        public var service: String?
        public var variant: String?
        public var version: String?
        public var versionCode: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            size: Int64,
            buildId: String? = nil,
            service: String? = nil,
            variant: String? = nil,
            version: String? = nil,
            versionCode: String? = nil
        ) {
            self.createdAt = createdAt
            self.size = size
            self.buildId = buildId
            self.service = service
            self.variant = variant
            self.version = version
            self.versionCode = versionCode
            self.mapkind = .jvm
        }

        private init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            mapkind: Datadog.JVMSourcemapAttributes.Mapkind,
            size: Int64,
            buildId: String?,
            service: String?,
            variant: String?,
            version: String?,
            versionCode: String?
        ) {
            self.createdAt = createdAt
            self.mapkind = mapkind
            self.size = size
            self.buildId = buildId
            self.service = service
            self.variant = variant
            self.version = version
            self.versionCode = versionCode
        }
    }
}

extension Datadog.JVMSourcemapAttributes.Mapkind {
    public var description: String { rawValue }
}

extension Datadog.JVMSourcemapAttributes {
    public enum Mapkind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jvm
    }
}
