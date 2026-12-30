public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ELFSourcemapAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public let mapkind: Datadog.ELFSourcemapAttributes.Mapkind
        public var size: Int64
        public var arch: String?
        public var fileHash: String?
        public var fileName: String?
        public var gnuBuildId: String?
        public var goBuildId: String?
        public var origin: String?
        public var originVersion: String?
        public var symbolSource: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            size: Int64,
            arch: String? = nil,
            fileHash: String? = nil,
            fileName: String? = nil,
            gnuBuildId: String? = nil,
            goBuildId: String? = nil,
            origin: String? = nil,
            originVersion: String? = nil,
            symbolSource: String? = nil
        ) {
            self.createdAt = createdAt
            self.size = size
            self.arch = arch
            self.fileHash = fileHash
            self.fileName = fileName
            self.gnuBuildId = gnuBuildId
            self.goBuildId = goBuildId
            self.origin = origin
            self.originVersion = originVersion
            self.symbolSource = symbolSource
            self.mapkind = .elf
        }

        private init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            mapkind: Datadog.ELFSourcemapAttributes.Mapkind,
            size: Int64,
            arch: String?,
            fileHash: String?,
            fileName: String?,
            gnuBuildId: String?,
            goBuildId: String?,
            origin: String?,
            originVersion: String?,
            symbolSource: String?
        ) {
            self.createdAt = createdAt
            self.mapkind = mapkind
            self.size = size
            self.arch = arch
            self.fileHash = fileHash
            self.fileName = fileName
            self.gnuBuildId = gnuBuildId
            self.goBuildId = goBuildId
            self.origin = origin
            self.originVersion = originVersion
            self.symbolSource = symbolSource
        }
    }
}

extension Datadog.ELFSourcemapAttributes.Mapkind {
    public var description: String { rawValue }
}

extension Datadog.ELFSourcemapAttributes {
    public enum Mapkind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case elf
    }
}
