public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlertEventCustomAttributesLinksItems: Hashable, Sendable, JSON.Coded {
        public var category: Datadog.AlertEventCustomAttributesLinksItems.Category
        public var url: String
        public var title: String?

        public init(category: Datadog.AlertEventCustomAttributesLinksItems.Category, url: String, title: String? = nil) {
            self.category = category
            self.url = url
            self.title = title
        }
    }
}

extension Datadog.AlertEventCustomAttributesLinksItems.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "runbook": .runbook
            case "documentation": .documentation
            case "dashboard": .dashboard
            case "resource": .resource
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .runbook: "runbook"
        case .documentation: "documentation"
        case .dashboard: "dashboard"
        case .resource: "resource"
        case .other(let value): value
        }
    }
}

extension Datadog.AlertEventCustomAttributesLinksItems {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case runbook
        case documentation
        case dashboard
        case resource
        case other(String)
    }
}
