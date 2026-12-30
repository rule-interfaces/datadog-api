public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct DatasetReportScheduleResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var recipients: [String]
        public var resourceId: String
        public let resourceType: Datadog.DatasetReportScheduleResponseAttributes.ResourceType
        public var rrule: String
        public var status: Datadog.DatasetReportScheduleResponseAttributes.Status
        public var timeframe: String
        public var timezone: String
        public var title: String
        public var cellId: String?
        public var datasetId: String?
        public var fileRowLimit: Int64?
        public var inlineRowLimit: Int64?
        public var nextRecurrence: Int64?
        public var notebookId: Int64?

        public init(
            description: String,
            recipients: [String],
            resourceId: String,
            rrule: String,
            status: Datadog.DatasetReportScheduleResponseAttributes.Status,
            timeframe: String,
            timezone: String,
            title: String,
            cellId: String? = nil,
            datasetId: String? = nil,
            fileRowLimit: Int64? = nil,
            inlineRowLimit: Int64? = nil,
            nextRecurrence: Int64? = nil,
            notebookId: Int64? = nil
        ) {
            self.description = description
            self.recipients = recipients
            self.resourceId = resourceId
            self.rrule = rrule
            self.status = status
            self.timeframe = timeframe
            self.timezone = timezone
            self.title = title
            self.cellId = cellId
            self.datasetId = datasetId
            self.fileRowLimit = fileRowLimit
            self.inlineRowLimit = inlineRowLimit
            self.nextRecurrence = nextRecurrence
            self.notebookId = notebookId
            self.resourceType = .widgetDatasetList
        }

        private init(
            description: String,
            recipients: [String],
            resourceId: String,
            resourceType: Datadog.DatasetReportScheduleResponseAttributes.ResourceType,
            rrule: String,
            status: Datadog.DatasetReportScheduleResponseAttributes.Status,
            timeframe: String,
            timezone: String,
            title: String,
            cellId: String?,
            datasetId: String?,
            fileRowLimit: Int64?,
            inlineRowLimit: Int64?,
            nextRecurrence: Int64?,
            notebookId: Int64?
        ) {
            self.description = description
            self.recipients = recipients
            self.resourceId = resourceId
            self.resourceType = resourceType
            self.rrule = rrule
            self.status = status
            self.timeframe = timeframe
            self.timezone = timezone
            self.title = title
            self.cellId = cellId
            self.datasetId = datasetId
            self.fileRowLimit = fileRowLimit
            self.inlineRowLimit = inlineRowLimit
            self.nextRecurrence = nextRecurrence
            self.notebookId = notebookId
        }
    }
}

extension Datadog.DatasetReportScheduleResponseAttributes.ResourceType {
    public var description: String { rawValue }
}

extension Datadog.DatasetReportScheduleResponseAttributes.Status {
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

extension Datadog.DatasetReportScheduleResponseAttributes {
    public enum ResourceType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case widgetDatasetList = "widget_dataset_list"
    }
}

extension Datadog.DatasetReportScheduleResponseAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
