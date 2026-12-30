public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueAddTeamOwnerRequestData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.IssueAddTeamOwnerRequestData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .team
        }

        private init(id: String, type: Datadog.IssueAddTeamOwnerRequestData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.IssueAddTeamOwnerRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IssueAddTeamOwnerRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case team
    }
}
