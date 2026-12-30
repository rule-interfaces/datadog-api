public import Datadog_Types_1
public import Datadog_Types_18
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsRetentionSearch: Hashable, Sendable, JSON.Coded {
        public var cohortCriteria: Datadog.ProductAnalyticsRetentionCohortCriteria
        public var retentionEntity: Datadog.ProductAnalyticsRetentionSearch.RetentionEntity
        public var returnCondition: Datadog.ProductAnalyticsRetentionSearch.ReturnCondition
        public var filters: Datadog.ProductAnalyticsRetentionFilters?
        public var returnCriteria: Datadog.ProductAnalyticsRetentionReturnCriteria?

        public init(
            cohortCriteria: Datadog.ProductAnalyticsRetentionCohortCriteria,
            retentionEntity: Datadog.ProductAnalyticsRetentionSearch.RetentionEntity,
            returnCondition: Datadog.ProductAnalyticsRetentionSearch.ReturnCondition,
            filters: Datadog.ProductAnalyticsRetentionFilters? = nil,
            returnCriteria: Datadog.ProductAnalyticsRetentionReturnCriteria? = nil
        ) {
            self.cohortCriteria = cohortCriteria
            self.retentionEntity = retentionEntity
            self.returnCondition = returnCondition
            self.filters = filters
            self.returnCriteria = returnCriteria
        }
    }
}

extension Datadog.ProductAnalyticsRetentionSearch.RetentionEntity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "@usr.id": .usrId
            case "@account.id": .accountId
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .usrId: "@usr.id"
        case .accountId: "@account.id"
        case .other(let value): value
        }
    }
}

extension Datadog.ProductAnalyticsRetentionSearch.ReturnCondition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "conversion_on": .conversionOn
            case "conversion_on_or_after": .conversionOnOrAfter
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .conversionOn: "conversion_on"
        case .conversionOnOrAfter: "conversion_on_or_after"
        case .other(let value): value
        }
    }
}

extension Datadog.ProductAnalyticsRetentionSearch {
    public enum RetentionEntity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case usrId
        case accountId
        case other(String)
    }
}

extension Datadog.ProductAnalyticsRetentionSearch {
    public enum ReturnCondition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case conversionOn
        case conversionOnOrAfter
        case other(String)
    }
}
