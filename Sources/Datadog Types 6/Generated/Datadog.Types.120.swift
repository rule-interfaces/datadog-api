public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProcessSummaryAttributes: Hashable, Sendable, JSON.Coded {
        public var cmdline: String?
        public var executable: String?
        public var host: String?
        public var identifyingTags: [String]?
        public var pid: Int64?
        public var ppid: Int64?
        public var start: String?
        public var tags: [String]?
        public var timestamp: String?
        public var user: String?

        public init(
            cmdline: String? = nil,
            executable: String? = nil,
            host: String? = nil,
            identifyingTags: [String]? = nil,
            pid: Int64? = nil,
            ppid: Int64? = nil,
            start: String? = nil,
            tags: [String]? = nil,
            timestamp: String? = nil,
            user: String? = nil
        ) {
            self.cmdline = cmdline
            self.executable = executable
            self.host = host
            self.identifyingTags = identifyingTags
            self.pid = pid
            self.ppid = ppid
            self.start = start
            self.tags = tags
            self.timestamp = timestamp
            self.user = user
        }
    }
}
