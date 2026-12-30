public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuePullRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IssuePullRequestAttributes
        public var id: String
        public let type: Datadog.IssuePullRequest.TypeValue

        public init(attributes: Datadog.IssuePullRequestAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .errorTrackingPullRequest
        }

        private init(attributes: Datadog.IssuePullRequestAttributes, id: String, type: Datadog.IssuePullRequest.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.IssuePullRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IssuePullRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case errorTrackingPullRequest = "error_tracking_pull_request"
    }
}
