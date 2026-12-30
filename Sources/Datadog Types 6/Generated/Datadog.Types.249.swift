public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReactNativeSourcemapAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public let mapkind: Datadog.ReactNativeSourcemapAttributes.Mapkind
        public var size: Int64
        public var buildNumber: String?
        public var bundleName: String?
        public var bundleVersion: String?
        public var debugId: String?
        public var platform: String?
        public var service: String?
        public var version: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            size: Int64,
            buildNumber: String? = nil,
            bundleName: String? = nil,
            bundleVersion: String? = nil,
            debugId: String? = nil,
            platform: String? = nil,
            service: String? = nil,
            version: String? = nil
        ) {
            self.createdAt = createdAt
            self.size = size
            self.buildNumber = buildNumber
            self.bundleName = bundleName
            self.bundleVersion = bundleVersion
            self.debugId = debugId
            self.platform = platform
            self.service = service
            self.version = version
            self.mapkind = .react
        }

        private init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            mapkind: Datadog.ReactNativeSourcemapAttributes.Mapkind,
            size: Int64,
            buildNumber: String?,
            bundleName: String?,
            bundleVersion: String?,
            debugId: String?,
            platform: String?,
            service: String?,
            version: String?
        ) {
            self.createdAt = createdAt
            self.mapkind = mapkind
            self.size = size
            self.buildNumber = buildNumber
            self.bundleName = bundleName
            self.bundleVersion = bundleVersion
            self.debugId = debugId
            self.platform = platform
            self.service = service
            self.version = version
        }
    }
}

extension Datadog.ReactNativeSourcemapAttributes.Mapkind {
    public var description: String { rawValue }
}

extension Datadog.ReactNativeSourcemapAttributes {
    public enum Mapkind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case react
    }
}
