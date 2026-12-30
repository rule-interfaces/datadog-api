public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueUserReference: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.IssueUserReference.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .user
        }

        private init(id: String, type: Datadog.IssueUserReference.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.IssueUserReference.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IssueUserReference {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}
