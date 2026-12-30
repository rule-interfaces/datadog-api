public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseBulkUpdateRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var caseIds: [String]
        public var type: Datadog.CaseBulkUpdateRequestAttributes.TypeValue
        public var payload: [String: String]?

        public init(caseIds: [String], type: Datadog.CaseBulkUpdateRequestAttributes.TypeValue, payload: [String: String]? = nil) {
            self.caseIds = caseIds
            self.type = type
            self.payload = payload
        }
    }
}

extension Datadog.CaseBulkUpdateRequestAttributes.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "priority": .priority
            case "status": .status
            case "assign": .assign
            case "unassign": .unassign
            case "archive": .archive
            case "unarchive": .unarchive
            case "jira": .jira
            case "servicenow": .servicenow
            case "linear": .linear
            case "update_project": .updateProject
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .priority: "priority"
        case .status: "status"
        case .assign: "assign"
        case .unassign: "unassign"
        case .archive: "archive"
        case .unarchive: "unarchive"
        case .jira: "jira"
        case .servicenow: "servicenow"
        case .linear: "linear"
        case .updateProject: "update_project"
        case .other(let value): value
        }
    }
}

extension Datadog.CaseBulkUpdateRequestAttributes {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case priority
        case status
        case assign
        case unassign
        case archive
        case unarchive
        case jira
        case servicenow
        case linear
        case updateProject
        case other(String)
    }
}
