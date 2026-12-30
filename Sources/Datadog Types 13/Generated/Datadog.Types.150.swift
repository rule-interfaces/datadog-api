public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrintReportResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var downloadUrl: String
        public var fromTs: Int64
        public var resourceId: String
        public var resourceType: Datadog.PrintReportResponseAttributes.ResourceType
        public var templateVariables: [Datadog.ReportScheduleTemplateVariable]
        public var timezone: String
        public var toTs: Int64
        public var timeframe: String?

        public init(
            downloadUrl: String,
            fromTs: Int64,
            resourceId: String,
            resourceType: Datadog.PrintReportResponseAttributes.ResourceType,
            templateVariables: [Datadog.ReportScheduleTemplateVariable],
            timezone: String,
            toTs: Int64,
            timeframe: String? = nil
        ) {
            self.downloadUrl = downloadUrl
            self.fromTs = fromTs
            self.resourceId = resourceId
            self.resourceType = resourceType
            self.templateVariables = templateVariables
            self.timezone = timezone
            self.toTs = toTs
            self.timeframe = timeframe
        }
    }
}

extension Datadog.PrintReportResponseAttributes.ResourceType {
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

extension Datadog.PrintReportResponseAttributes {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dashboard
        case integrationDashboard
        case other(String)
    }
}
