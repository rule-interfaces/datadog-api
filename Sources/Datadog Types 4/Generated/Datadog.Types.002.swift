public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueUpdateAssigneeRequestData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.IssueUpdateAssigneeRequestData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .assignee
        }

        private init(id: String, type: Datadog.IssueUpdateAssigneeRequestData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.IssueUpdateAssigneeRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IssueUpdateAssigneeRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case assignee
    }
}
