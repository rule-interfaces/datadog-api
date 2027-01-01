public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SloQuery: Hashable, Sendable, JSON.Coded {
        public let dataSource: Datadog.SloQuery.DataSource
        public var measure: Datadog.SloQuery.Measure
        public var sloId: String
        public var additionalQueryFilters: String?
        public var crossOrgUuids: [String]?
        public var groupMode: Datadog.SloQuery.GroupMode?
        public var name: String?
        public var sloQueryType: Datadog.SloQuery.SloQueryType?

        public init(
            measure: Datadog.SloQuery.Measure,
            sloId: String,
            additionalQueryFilters: String? = nil,
            crossOrgUuids: [String]? = nil,
            groupMode: Datadog.SloQuery.GroupMode? = nil,
            name: String? = nil,
            sloQueryType: Datadog.SloQuery.SloQueryType? = nil
        ) {
            self.measure = measure
            self.sloId = sloId
            self.additionalQueryFilters = additionalQueryFilters
            self.crossOrgUuids = crossOrgUuids
            self.groupMode = groupMode
            self.name = name
            self.sloQueryType = sloQueryType
            self.dataSource = .slo
        }

        private init(
            dataSource: Datadog.SloQuery.DataSource,
            measure: Datadog.SloQuery.Measure,
            sloId: String,
            additionalQueryFilters: String?,
            crossOrgUuids: [String]?,
            groupMode: Datadog.SloQuery.GroupMode?,
            name: String?,
            sloQueryType: Datadog.SloQuery.SloQueryType?
        ) {
            self.dataSource = dataSource
            self.measure = measure
            self.sloId = sloId
            self.additionalQueryFilters = additionalQueryFilters
            self.crossOrgUuids = crossOrgUuids
            self.groupMode = groupMode
            self.name = name
            self.sloQueryType = sloQueryType
        }
    }
}

extension Datadog.SloQuery.DataSource {
    public var description: String { rawValue }
}

extension Datadog.SloQuery.GroupMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "overall": .overall
            case "components": .components
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .overall: "overall"
        case .components: "components"
        case .other(let value): value
        }
    }
}

extension Datadog.SloQuery.Measure {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "good_events": .goodEvents
            case "bad_events": .badEvents
            case "slo_status": .sloStatus
            case "error_budget_remaining": .errorBudgetRemaining
            case "error_budget_remaining_history": .errorBudgetRemainingHistory
            case "error_budget_burndown": .errorBudgetBurndown
            case "burn_rate": .burnRate
            case "slo_status_history": .sloStatusHistory
            case "good_minutes": .goodMinutes
            case "bad_minutes": .badMinutes
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .goodEvents: "good_events"
        case .badEvents: "bad_events"
        case .sloStatus: "slo_status"
        case .errorBudgetRemaining: "error_budget_remaining"
        case .errorBudgetRemainingHistory: "error_budget_remaining_history"
        case .errorBudgetBurndown: "error_budget_burndown"
        case .burnRate: "burn_rate"
        case .sloStatusHistory: "slo_status_history"
        case .goodMinutes: "good_minutes"
        case .badMinutes: "bad_minutes"
        case .other(let value): value
        }
    }
}

extension Datadog.SloQuery.SloQueryType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "metric": .metric
            case "time_slice": .timeSlice
            case "monitor": .monitor
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .metric: "metric"
        case .timeSlice: "time_slice"
        case .monitor: "monitor"
        case .other(let value): value
        }
    }
}

extension Datadog.SloQuery {
    public enum DataSource: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case slo
    }
}

extension Datadog.SloQuery {
    public enum GroupMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case overall
        case components
        case other(String)
    }
}

extension Datadog.SloQuery {
    public enum Measure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case goodEvents
        case badEvents
        case sloStatus
        case errorBudgetRemaining
        case errorBudgetRemainingHistory
        case errorBudgetBurndown
        case burnRate
        case sloStatusHistory
        case goodMinutes
        case badMinutes
        case other(String)
    }
}

extension Datadog.SloQuery {
    public enum SloQueryType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case metric
        case timeSlice
        case monitor
        case other(String)
    }
}
