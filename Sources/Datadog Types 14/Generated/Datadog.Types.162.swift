public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportScheduleResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var recipients: [String]
        public var resourceId: String
        public var resourceType: Datadog.ReportScheduleResponseAttributes.ResourceType
        public var rrule: String
        public var status: Datadog.ReportScheduleResponseAttributes.Status
        public var templateVariables: [Datadog.ReportScheduleTemplateVariable]
        public var timezone: String
        public var title: String
        public var deliveryFormat: Datadog.ReportScheduleResponseAttributes.DeliveryFormat?
        public var nextRecurrence: Int64?
        public var tabId: String?
        public var timeframe: String?

        public init(
            description: String,
            recipients: [String],
            resourceId: String,
            resourceType: Datadog.ReportScheduleResponseAttributes.ResourceType,
            rrule: String,
            status: Datadog.ReportScheduleResponseAttributes.Status,
            templateVariables: [Datadog.ReportScheduleTemplateVariable],
            timezone: String,
            title: String,
            deliveryFormat: Datadog.ReportScheduleResponseAttributes.DeliveryFormat? = nil,
            nextRecurrence: Int64? = nil,
            tabId: String? = nil,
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
            self.tabId = tabId
            self.timeframe = timeframe
        }
    }
}

extension Datadog.ReportScheduleResponseAttributes.DeliveryFormat {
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

extension Datadog.ReportScheduleResponseAttributes.ResourceType {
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

extension Datadog.ReportScheduleResponseAttributes.Status {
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

extension Datadog.ReportScheduleResponseAttributes {
    public enum DeliveryFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pdf
        case png
        case pdfAndPng
        case other(String)
    }
}

extension Datadog.ReportScheduleResponseAttributes {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dashboard
        case integrationDashboard
        case other(String)
    }
}

extension Datadog.ReportScheduleResponseAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
