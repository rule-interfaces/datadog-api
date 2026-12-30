public import Datadog_Types_1
public import Datadog_Types_6
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SLOCorrectionResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var category: Datadog.SLOCorrectionResponseAttributes.Category?
        public var createdAt: Int64?
        public var creator: Datadog.V1Creator?
        public var description: String?
        public var duration: Int64?
        public var end: Int64?
        public var modifiedAt: Int64?
        public var modifier: Datadog.SLOCorrectionResponseAttributesModifier?
        public var rrule: String?
        public var sloId: String?
        public var sloQuery: String?
        public var start: Int64?
        public var timezone: String?

        public init(
            category: Datadog.SLOCorrectionResponseAttributes.Category? = nil,
            createdAt: Int64? = nil,
            creator: Datadog.V1Creator? = nil,
            description: String? = nil,
            duration: Int64? = nil,
            end: Int64? = nil,
            modifiedAt: Int64? = nil,
            modifier: Datadog.SLOCorrectionResponseAttributesModifier? = nil,
            rrule: String? = nil,
            sloId: String? = nil,
            sloQuery: String? = nil,
            start: Int64? = nil,
            timezone: String? = nil
        ) {
            self.category = category
            self.createdAt = createdAt
            self.creator = creator
            self.description = description
            self.duration = duration
            self.end = end
            self.modifiedAt = modifiedAt
            self.modifier = modifier
            self.rrule = rrule
            self.sloId = sloId
            self.sloQuery = sloQuery
            self.start = start
            self.timezone = timezone
        }
    }
}

extension Datadog.SLOCorrectionResponseAttributes.Category {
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

extension Datadog.SLOCorrectionResponseAttributes {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduledMaintenance
        case outsideBusinessHours
        case deployment
        case other
        case otherValue(String)
    }
}
