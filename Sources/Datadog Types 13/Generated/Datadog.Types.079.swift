public import Coder
public import Datadog_Types_1
public import Datadog_Types_6
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportSchedulePatchRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var recipients: [String]
        public var rrule: String
        public var templateVariables: [Datadog.ReportScheduleTemplateVariable]
        public var timeframe: String
        public var timezone: String
        public var title: String
        public var deliveryFormat: Datadog.ReportSchedulePatchRequestAttributes.DeliveryFormat?
        public var tabId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            description: String,
            recipients: [String],
            rrule: String,
            templateVariables: [Datadog.ReportScheduleTemplateVariable],
            timeframe: String,
            timezone: String,
            title: String,
            deliveryFormat: Datadog.ReportSchedulePatchRequestAttributes.DeliveryFormat? = nil,
            tabId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.description = description
            self.recipients = recipients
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

extension Datadog.ReportSchedulePatchRequestAttributes.DeliveryFormat {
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

extension Datadog.ReportSchedulePatchRequestAttributes {
    public enum DeliveryFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pdf
        case png
        case pdfAndPng
        case other(String)
    }
}
