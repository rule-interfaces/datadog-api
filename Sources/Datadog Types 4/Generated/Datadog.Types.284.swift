public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuePullRequestReference: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.IssuePullRequestReference.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .errorTrackingPullRequest
        }

        private init(id: String, type: Datadog.IssuePullRequestReference.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.IssuePullRequestReference.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IssuePullRequestReference {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case errorTrackingPullRequest = "error_tracking_pull_request"
    }
}
