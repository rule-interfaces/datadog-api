public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetentionSearch: Hashable, Sendable, JSON.Coded {
        public var cohortCriteria: Datadog.RetentionCohortCriteria
        public var retentionEntity: Datadog.RetentionSearch.RetentionEntity
        public var returnCondition: Datadog.RetentionSearch.ReturnCondition
        public var filters: Datadog.RetentionFilters?
        public var returnCriteria: Datadog.RetentionReturnCriteria?

        public init(
            cohortCriteria: Datadog.RetentionCohortCriteria,
            retentionEntity: Datadog.RetentionSearch.RetentionEntity,
            returnCondition: Datadog.RetentionSearch.ReturnCondition,
            filters: Datadog.RetentionFilters? = nil,
            returnCriteria: Datadog.RetentionReturnCriteria? = nil
        ) {
            self.cohortCriteria = cohortCriteria
            self.retentionEntity = retentionEntity
            self.returnCondition = returnCondition
            self.filters = filters
            self.returnCriteria = returnCriteria
        }
    }
}

extension Datadog.RetentionSearch.RetentionEntity {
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

extension Datadog.RetentionSearch.ReturnCondition {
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

extension Datadog.RetentionSearch {
    public enum RetentionEntity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case usrId
        case accountId
        case other(String)
    }
}

extension Datadog.RetentionSearch {
    public enum ReturnCondition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case conversionOn
        case conversionOnOrAfter
        case other(String)
    }
}
