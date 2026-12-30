public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NDKSourcemapAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public let mapkind: Datadog.NDKSourcemapAttributes.Mapkind
        public var size: Int64
        public var arch: String?
        public var buildId: String?
        public var fileName: String?

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, size: Int64, arch: String? = nil, buildId: String? = nil, fileName: String? = nil) {
            self.createdAt = createdAt
            self.size = size
            self.arch = arch
            self.buildId = buildId
            self.fileName = fileName
            self.mapkind = .ndk
        }

        private init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, mapkind: Datadog.NDKSourcemapAttributes.Mapkind, size: Int64, arch: String?, buildId: String?, fileName: String?) {
            self.createdAt = createdAt
            self.mapkind = mapkind
            self.size = size
            self.arch = arch
            self.buildId = buildId
            self.fileName = fileName
        }
    }
}

extension Datadog.NDKSourcemapAttributes.Mapkind {
    public var description: String { rawValue }
}

extension Datadog.NDKSourcemapAttributes {
    public enum Mapkind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ndk
    }
}
