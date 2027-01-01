public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentInvestigationSignal: Hashable, Sendable, JSON.Coded {
        public var severity: String?
        public var sources: [String]?
        public var tactic: String?
        public var tags: [String]?
        public var technique: String?
        public var timestamp: String?
        public var title: String?

        public init(severity: String? = nil, sources: [String]? = nil, tactic: String? = nil, tags: [String]? = nil, technique: String? = nil, timestamp: String? = nil, title: String? = nil) {
            self.severity = severity
            self.sources = sources
            self.tactic = tactic
            self.tags = tags
            self.technique = technique
            self.timestamp = timestamp
            self.title = title
        }
    }
}
