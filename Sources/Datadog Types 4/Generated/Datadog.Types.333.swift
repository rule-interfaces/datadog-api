public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTeamReferenceMeta: Hashable, Sendable, JSON.Coded {
        public var reason: Datadog.IssueTeamReferenceMeta.Reason

        public init(reason: Datadog.IssueTeamReferenceMeta.Reason) {
            self.reason = reason
        }
    }
}

extension Datadog.IssueTeamReferenceMeta.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "manual": .manual
            case "codeowners": .codeowners
            case "attribute": .attribute
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .manual: "manual"
        case .codeowners: "codeowners"
        case .attribute: "attribute"
        case .other(let value): value
        }
    }
}

extension Datadog.IssueTeamReferenceMeta {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case manual
        case codeowners
        case attribute
        case other(String)
    }
}
