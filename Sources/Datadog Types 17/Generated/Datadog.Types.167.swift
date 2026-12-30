public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Host: Hashable, Sendable, JSON.Coded {
        public var aliases: [String]?
        public var apps: [String]?
        public var awsName: String?
        public var hostName: String?
        public var id: Int64?
        public var isMuted: Bool?
        public var lastReportedTime: Int64?
        public var meta: Datadog.HostMeta?
        public var metrics: Datadog.HostMetrics?
        public var muteTimeout: Int64?
        public var name: String?
        public var sources: [String]?
        public var tagsBySource: [String: [String]]?
        public var up: Bool?

        public init(
            aliases: [String]? = nil,
            apps: [String]? = nil,
            awsName: String? = nil,
            hostName: String? = nil,
            id: Int64? = nil,
            isMuted: Bool? = nil,
            lastReportedTime: Int64? = nil,
            meta: Datadog.HostMeta? = nil,
            metrics: Datadog.HostMetrics? = nil,
            muteTimeout: Int64? = nil,
            name: String? = nil,
            sources: [String]? = nil,
            tagsBySource: [String: [String]]? = nil,
            up: Bool? = nil
        ) {
            self.aliases = aliases
            self.apps = apps
            self.awsName = awsName
            self.hostName = hostName
            self.id = id
            self.isMuted = isMuted
            self.lastReportedTime = lastReportedTime
            self.meta = meta
            self.metrics = metrics
            self.muteTimeout = muteTimeout
            self.name = name
            self.sources = sources
            self.tagsBySource = tagsBySource
            self.up = up
        }
    }
}
