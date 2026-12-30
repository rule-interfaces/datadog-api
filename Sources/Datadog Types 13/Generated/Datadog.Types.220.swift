public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportScheduleResourceAttributes: Hashable, Sendable, JSON.Coded {
        public var resourceType: Datadog.ReportScheduleResourceAttributes.ResourceType
        public var templateVariables: [Datadog.ReportScheduleIndexTemplateVariable]?
        public var title: String?

        public init(resourceType: Datadog.ReportScheduleResourceAttributes.ResourceType, templateVariables: [Datadog.ReportScheduleIndexTemplateVariable]? = nil, title: String? = nil) {
            self.resourceType = resourceType
            self.templateVariables = templateVariables
            self.title = title
        }
    }
}

extension Datadog.ReportScheduleResourceAttributes.ResourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "dashboard": .dashboard
            case "integration_dashboard": .integrationDashboard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dashboard: "dashboard"
        case .integrationDashboard: "integration_dashboard"
        case .other(let value): value
        }
    }
}

extension Datadog.ReportScheduleResourceAttributes {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dashboard
        case integrationDashboard
        case other(String)
    }
}
