public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JSSourcemapAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public let mapkind: Datadog.JSSourcemapAttributes.Mapkind
        public var size: Int64
        public var absolutePath: String?
        public var blobStorageSourcemapPath: String?
        public var buildId: String?
        public var debugId: String?
        public var domain: String?
        public var fileName: String?
        public var service: String?
        public var variant: String?
        public var version: String?
        public var versionCode: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            size: Int64,
            absolutePath: String? = nil,
            blobStorageSourcemapPath: String? = nil,
            buildId: String? = nil,
            debugId: String? = nil,
            domain: String? = nil,
            fileName: String? = nil,
            service: String? = nil,
            variant: String? = nil,
            version: String? = nil,
            versionCode: String? = nil
        ) {
            self.createdAt = createdAt
            self.size = size
            self.absolutePath = absolutePath
            self.blobStorageSourcemapPath = blobStorageSourcemapPath
            self.buildId = buildId
            self.debugId = debugId
            self.domain = domain
            self.fileName = fileName
            self.service = service
            self.variant = variant
            self.version = version
            self.versionCode = versionCode
            self.mapkind = .js
        }

        private init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            mapkind: Datadog.JSSourcemapAttributes.Mapkind,
            size: Int64,
            absolutePath: String?,
            blobStorageSourcemapPath: String?,
            buildId: String?,
            debugId: String?,
            domain: String?,
            fileName: String?,
            service: String?,
            variant: String?,
            version: String?,
            versionCode: String?
        ) {
            self.createdAt = createdAt
            self.mapkind = mapkind
            self.size = size
            self.absolutePath = absolutePath
            self.blobStorageSourcemapPath = blobStorageSourcemapPath
            self.buildId = buildId
            self.debugId = debugId
            self.domain = domain
            self.fileName = fileName
            self.service = service
            self.variant = variant
            self.version = version
            self.versionCode = versionCode
        }
    }
}

extension Datadog.JSSourcemapAttributes.Mapkind {
    public var description: String { rawValue }
}

extension Datadog.JSSourcemapAttributes {
    public enum Mapkind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case js
    }
}
