public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IOSSourcemapAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public let mapkind: Datadog.IOSSourcemapAttributes.Mapkind
        public var size: Int64
        public var uuids: String?

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, size: Int64, uuids: String? = nil) {
            self.createdAt = createdAt
            self.size = size
            self.uuids = uuids
            self.mapkind = .ios
        }

        private init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, mapkind: Datadog.IOSSourcemapAttributes.Mapkind, size: Int64, uuids: String?) {
            self.createdAt = createdAt
            self.mapkind = mapkind
            self.size = size
            self.uuids = uuids
        }
    }
}

extension Datadog.IOSSourcemapAttributes.Mapkind {
    public var description: String { rawValue }
}

extension Datadog.IOSSourcemapAttributes {
    public enum Mapkind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ios
    }
}
