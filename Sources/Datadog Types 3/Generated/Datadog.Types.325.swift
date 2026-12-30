public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormulaAndFunctionSLOQueryDefinition: Hashable, Sendable, JSON.Coded {
        public let dataSource: Datadog.FormulaAndFunctionSLOQueryDefinition.DataSource
        public var measure: Datadog.FormulaAndFunctionSLOQueryDefinition.Measure
        public var sloId: String
        public var additionalQueryFilters: String?
        public var crossOrgUuids: [String]?
        public var groupMode: Datadog.FormulaAndFunctionSLOQueryDefinition.GroupMode?
        public var name: String?
        public var sloQueryType: Datadog.FormulaAndFunctionSLOQueryDefinition.SloQueryType?

        public init(
            measure: Datadog.FormulaAndFunctionSLOQueryDefinition.Measure,
            sloId: String,
            additionalQueryFilters: String? = nil,
            crossOrgUuids: [String]? = nil,
            groupMode: Datadog.FormulaAndFunctionSLOQueryDefinition.GroupMode? = nil,
            name: String? = nil,
            sloQueryType: Datadog.FormulaAndFunctionSLOQueryDefinition.SloQueryType? = nil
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
            dataSource: Datadog.FormulaAndFunctionSLOQueryDefinition.DataSource,
            measure: Datadog.FormulaAndFunctionSLOQueryDefinition.Measure,
            sloId: String,
            additionalQueryFilters: String?,
            crossOrgUuids: [String]?,
            groupMode: Datadog.FormulaAndFunctionSLOQueryDefinition.GroupMode?,
            name: String?,
            sloQueryType: Datadog.FormulaAndFunctionSLOQueryDefinition.SloQueryType?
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

extension Datadog.FormulaAndFunctionSLOQueryDefinition.DataSource {
    public var description: String { rawValue }
}

extension Datadog.FormulaAndFunctionSLOQueryDefinition.GroupMode {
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

extension Datadog.FormulaAndFunctionSLOQueryDefinition.Measure {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "good_events": .goodEvents
            case "bad_events": .badEvents
            case "good_minutes": .goodMinutes
            case "bad_minutes": .badMinutes
            case "slo_status": .sloStatus
            case "error_budget_remaining": .errorBudgetRemaining
            case "burn_rate": .burnRate
            case "error_budget_burndown": .errorBudgetBurndown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .goodEvents: "good_events"
        case .badEvents: "bad_events"
        case .goodMinutes: "good_minutes"
        case .badMinutes: "bad_minutes"
        case .sloStatus: "slo_status"
        case .errorBudgetRemaining: "error_budget_remaining"
        case .burnRate: "burn_rate"
        case .errorBudgetBurndown: "error_budget_burndown"
        case .other(let value): value
        }
    }
}

extension Datadog.FormulaAndFunctionSLOQueryDefinition.SloQueryType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "metric": .metric
            case "monitor": .monitor
            case "time_slice": .timeSlice
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .metric: "metric"
        case .monitor: "monitor"
        case .timeSlice: "time_slice"
        case .other(let value): value
        }
    }
}

extension Datadog.FormulaAndFunctionSLOQueryDefinition {
    public enum DataSource: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case slo
    }
}

extension Datadog.FormulaAndFunctionSLOQueryDefinition {
    public enum GroupMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case overall
        case components
        case other(String)
    }
}

extension Datadog.FormulaAndFunctionSLOQueryDefinition {
    public enum Measure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case goodEvents
        case badEvents
        case goodMinutes
        case badMinutes
        case sloStatus
        case errorBudgetRemaining
        case burnRate
        case errorBudgetBurndown
        case other(String)
    }
}

extension Datadog.FormulaAndFunctionSLOQueryDefinition {
    public enum SloQueryType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case metric
        case monitor
        case timeSlice
        case other(String)
    }
}
