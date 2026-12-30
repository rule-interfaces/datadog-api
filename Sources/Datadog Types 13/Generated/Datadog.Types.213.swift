public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsRetentionGridCohort: Hashable, Sendable, JSON.Coded {
        public var cells: [Datadog.ProductAnalyticsRetentionGridCohortCell]?
        public var cohortEndTime: Int64?
        public var cohortIndex: Int64?
        public var cohortSize: Int64?
        public var cohortStartTime: Int64?
        public var groupTags: [String]?
        public var name: String?
        public var type: Datadog.ProductAnalyticsRetentionGridCohort.TypeValue?
        public var unit: [Datadog.ProductAnalyticsUnit]?

        public init(
            cells: [Datadog.ProductAnalyticsRetentionGridCohortCell]? = nil,
            cohortEndTime: Int64? = nil,
            cohortIndex: Int64? = nil,
            cohortSize: Int64? = nil,
            cohortStartTime: Int64? = nil,
            groupTags: [String]? = nil,
            name: String? = nil,
            type: Datadog.ProductAnalyticsRetentionGridCohort.TypeValue? = nil,
            unit: [Datadog.ProductAnalyticsUnit]? = nil
        ) {
            self.cells = cells
            self.cohortEndTime = cohortEndTime
            self.cohortIndex = cohortIndex
            self.cohortSize = cohortSize
            self.cohortStartTime = cohortStartTime
            self.groupTags = groupTags
            self.name = name
            self.type = type
            self.unit = unit
        }
    }
}

extension Datadog.ProductAnalyticsRetentionGridCohort.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "raw": .raw
            case "aggregated": .aggregated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .raw: "raw"
        case .aggregated: "aggregated"
        case .other(let value): value
        }
    }
}

extension Datadog.ProductAnalyticsRetentionGridCohort {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case raw
        case aggregated
        case other(String)
    }
}
