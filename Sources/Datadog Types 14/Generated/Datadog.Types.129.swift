public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringSignalSuggestedAction: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringSignalSuggestedActionAttributes
        public var id: String
        public var type: Datadog.SecurityMonitoringSignalSuggestedAction.TypeValue

        public init(attributes: Datadog.SecurityMonitoringSignalSuggestedActionAttributes, id: String, type: Datadog.SecurityMonitoringSignalSuggestedAction.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringSignalSuggestedAction.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "investigation_log_queries": .investigationLogQueries
            case "recommended_blog_posts": .recommendedBlogPosts
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .investigationLogQueries: "investigation_log_queries"
        case .recommendedBlogPosts: "recommended_blog_posts"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityMonitoringSignalSuggestedAction {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case investigationLogQueries
        case recommendedBlogPosts
        case other(String)
    }
}
