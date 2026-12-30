public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportScheduleListResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var recipients: [String]
        public var resourceId: String
        public var resourceType: Datadog.ReportScheduleListResponseAttributes.ResourceType
        public var rrule: String
        public var status: Datadog.ReportScheduleListResponseAttributes.Status
        public var templateVariables: [Datadog.ReportScheduleTemplateVariable]
        public var timezone: String
        public var title: String
        public var deliveryFormat: Datadog.ReportScheduleListResponseAttributes.DeliveryFormat?
        public var nextRecurrence: Int64?
        public var timeframe: String?

        public init(
            description: String,
            recipients: [String],
            resourceId: String,
            resourceType: Datadog.ReportScheduleListResponseAttributes.ResourceType,
            rrule: String,
            status: Datadog.ReportScheduleListResponseAttributes.Status,
            templateVariables: [Datadog.ReportScheduleTemplateVariable],
            timezone: String,
            title: String,
            deliveryFormat: Datadog.ReportScheduleListResponseAttributes.DeliveryFormat? = nil,
            nextRecurrence: Int64? = nil,
            timeframe: String? = nil
        ) {
            self.description = description
            self.recipients = recipients
            self.resourceId = resourceId
            self.resourceType = resourceType
            self.rrule = rrule
            self.status = status
            self.templateVariables = templateVariables
            self.timezone = timezone
            self.title = title
            self.deliveryFormat = deliveryFormat
            self.nextRecurrence = nextRecurrence
            self.timeframe = timeframe
        }
    }
}

extension Datadog.ReportScheduleListResponseAttributes.DeliveryFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pdf": .pdf
            case "png": .png
            case "pdf_and_png": .pdfAndPng
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pdf: "pdf"
        case .png: "png"
        case .pdfAndPng: "pdf_and_png"
        case .other(let value): value
        }
    }
}

extension Datadog.ReportScheduleListResponseAttributes.ResourceType {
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

extension Datadog.ReportScheduleListResponseAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .other(let value): value
        }
    }
}

extension Datadog.ReportScheduleListResponseAttributes {
    public enum DeliveryFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pdf
        case png
        case pdfAndPng
        case other(String)
    }
}

extension Datadog.ReportScheduleListResponseAttributes {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dashboard
        case integrationDashboard
        case other(String)
    }
}

extension Datadog.ReportScheduleListResponseAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
