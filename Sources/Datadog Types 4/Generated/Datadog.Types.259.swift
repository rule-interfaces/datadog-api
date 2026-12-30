public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IL2CPPSourcemapAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public let mapkind: Datadog.IL2CPPSourcemapAttributes.Mapkind
        public var size: Int64
        public var buildId: String?

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, size: Int64, buildId: String? = nil) {
            self.createdAt = createdAt
            self.size = size
            self.buildId = buildId
            self.mapkind = .il2cpp
        }

        private init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, mapkind: Datadog.IL2CPPSourcemapAttributes.Mapkind, size: Int64, buildId: String?) {
            self.createdAt = createdAt
            self.mapkind = mapkind
            self.size = size
            self.buildId = buildId
        }
    }
}

extension Datadog.IL2CPPSourcemapAttributes.Mapkind {
    public var description: String { rawValue }
}

extension Datadog.IL2CPPSourcemapAttributes {
    public enum Mapkind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case il2cpp
    }
}
