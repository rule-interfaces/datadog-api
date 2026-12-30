public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlertEventAttributesLinksItem: Hashable, Sendable, JSON.Coded {
        public var category: Datadog.AlertEventAttributesLinksItem.Category?
        public var title: String?
        public var url: String?

        public init(category: Datadog.AlertEventAttributesLinksItem.Category? = nil, title: String? = nil, url: String? = nil) {
            self.category = category
            self.title = title
            self.url = url
        }
    }
}

extension Datadog.AlertEventAttributesLinksItem.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "runbook": .runbook
            case "documentation": .documentation
            case "dashboard": .dashboard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .runbook: "runbook"
        case .documentation: "documentation"
        case .dashboard: "dashboard"
        case .other(let value): value
        }
    }
}

extension Datadog.AlertEventAttributesLinksItem {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case runbook
        case documentation
        case dashboard
        case other(String)
    }
}
