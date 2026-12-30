public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTeamReference: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.IssueTeamReference.TypeValue
        public var meta: Datadog.IssueTeamReferenceMeta?

        public init(id: String, meta: Datadog.IssueTeamReferenceMeta? = nil) {
            self.id = id
            self.meta = meta
            self.type = .team
        }

        private init(id: String, type: Datadog.IssueTeamReference.TypeValue, meta: Datadog.IssueTeamReferenceMeta?) {
            self.id = id
            self.type = type
            self.meta = meta
        }
    }
}

extension Datadog.IssueTeamReference.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IssueTeamReference {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case team
    }
}
