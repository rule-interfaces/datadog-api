public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SLOCorrectionCreateRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var category: Datadog.SLOCorrectionCreateRequestAttributes.Category
        public var start: Int64
        public var description: String?
        public var duration: Int64?
        public var end: Int64?
        public var rrule: String?
        public var sloId: String?
        public var sloQuery: String?
        public var timezone: String?

        public init(
            category: Datadog.SLOCorrectionCreateRequestAttributes.Category,
            start: Int64,
            description: String? = nil,
            duration: Int64? = nil,
            end: Int64? = nil,
            rrule: String? = nil,
            sloId: String? = nil,
            sloQuery: String? = nil,
            timezone: String? = nil
        ) {
            self.category = category
            self.start = start
            self.description = description
            self.duration = duration
            self.end = end
            self.rrule = rrule
            self.sloId = sloId
            self.sloQuery = sloQuery
            self.timezone = timezone
        }
    }
}

extension Datadog.SLOCorrectionCreateRequestAttributes.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Scheduled Maintenance": .scheduledMaintenance
            case "Outside Business Hours": .outsideBusinessHours
            case "Deployment": .deployment
            case "Other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scheduledMaintenance: "Scheduled Maintenance"
        case .outsideBusinessHours: "Outside Business Hours"
        case .deployment: "Deployment"
        case .other: "Other"
        case .otherValue(let value): value
        }
    }
}

extension Datadog.SLOCorrectionCreateRequestAttributes {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduledMaintenance
        case outsideBusinessHours
        case deployment
        case other
        case otherValue(String)
    }
}
