public import Coder
public import Datadog_Types_1
public import Datadog_Types_6
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportScheduleCreateRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var recipients: [String]
        public var resourceId: String
        public var resourceType: Datadog.ReportScheduleCreateRequestAttributes.ResourceType
        public var rrule: String
        public var templateVariables: [Datadog.ReportScheduleTemplateVariable]
        public var timeframe: String
        public var timezone: String
        public var title: String
        public var deliveryFormat: Datadog.ReportScheduleCreateRequestAttributes.DeliveryFormat?
        public var tabId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            description: String,
            recipients: [String],
            resourceId: String,
            resourceType: Datadog.ReportScheduleCreateRequestAttributes.ResourceType,
            rrule: String,
            templateVariables: [Datadog.ReportScheduleTemplateVariable],
            timeframe: String,
            timezone: String,
            title: String,
            deliveryFormat: Datadog.ReportScheduleCreateRequestAttributes.DeliveryFormat? = nil,
            tabId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.description = description
            self.recipients = recipients
            self.resourceId = resourceId
            self.resourceType = resourceType
            self.rrule = rrule
            self.templateVariables = templateVariables
            self.timeframe = timeframe
            self.timezone = timezone
            self.title = title
            self.deliveryFormat = deliveryFormat
            self.tabId = tabId
        }
    }
}

extension Datadog.ReportScheduleCreateRequestAttributes.DeliveryFormat {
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

extension Datadog.ReportScheduleCreateRequestAttributes.ResourceType {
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

extension Datadog.ReportScheduleCreateRequestAttributes {
    public enum DeliveryFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pdf
        case png
        case pdfAndPng
        case other(String)
    }
}

extension Datadog.ReportScheduleCreateRequestAttributes {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dashboard
        case integrationDashboard
        case other(String)
    }
}
