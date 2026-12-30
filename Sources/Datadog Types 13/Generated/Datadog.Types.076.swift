public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrintReportRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var resourceId: String
        public var resourceType: Datadog.PrintReportRequestAttributes.ResourceType
        public var templateVariables: [Datadog.ReportScheduleTemplateVariable]
        public var timezone: String
        public var fromTs: Int64?
        public var timeframe: String?
        public var toTs: Int64?

        public init(
            resourceId: String,
            resourceType: Datadog.PrintReportRequestAttributes.ResourceType,
            templateVariables: [Datadog.ReportScheduleTemplateVariable],
            timezone: String,
            fromTs: Int64? = nil,
            timeframe: String? = nil,
            toTs: Int64? = nil
        ) {
            self.resourceId = resourceId
            self.resourceType = resourceType
            self.templateVariables = templateVariables
            self.timezone = timezone
            self.fromTs = fromTs
            self.timeframe = timeframe
            self.toTs = toTs
        }
    }
}

extension Datadog.PrintReportRequestAttributes.ResourceType {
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

extension Datadog.PrintReportRequestAttributes {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dashboard
        case integrationDashboard
        case other(String)
    }
}
