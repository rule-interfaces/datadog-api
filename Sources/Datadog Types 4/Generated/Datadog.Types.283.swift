public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueLifecycleEventReference: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.IssueLifecycleEventReference.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .errorTrackingIssueStateChange
        }

        private init(id: String, type: Datadog.IssueLifecycleEventReference.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.IssueLifecycleEventReference.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IssueLifecycleEventReference {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case errorTrackingIssueStateChange = "error_tracking_issue_state_change"
    }
}
