public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTeamAttributes: Hashable, Sendable, JSON.Coded {
        public var handle: String?
        public var name: String?
        public var summary: String?

        public init(handle: String? = nil, name: String? = nil, summary: String? = nil) {
            self.handle = handle
            self.name = name
            self.summary = summary
        }
    }
}
