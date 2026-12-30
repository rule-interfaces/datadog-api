public import Datadog_Types_1
public import Datadog_Types_23
public import Datadog_Types_6
public import Datadog_Types_7
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceLevelObjective: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var thresholds: [Datadog.SLOThreshold]
        public var type: Datadog.ServiceLevelObjective.TypeValue
        public var createdAt: Int64?
        public var creator: Datadog.V1Creator?
        public var description: String?
        public var groups: [String]?
        public var id: String?
        public var modifiedAt: Int64?
        public var monitorIds: [Int64]?
        public var monitorTags: [String]?
        public var query: Datadog.ServiceLevelObjectiveQuery?
        public var sliSpecification: Datadog.SLOSliSpec?
        public var tags: [String]?
        public var targetThreshold: Double?
        public var timeframe: Datadog.ServiceLevelObjective.Timeframe?
        public var warningThreshold: Double?

        public init(
            name: String,
            thresholds: [Datadog.SLOThreshold],
            type: Datadog.ServiceLevelObjective.TypeValue,
            createdAt: Int64? = nil,
            creator: Datadog.V1Creator? = nil,
            description: String? = nil,
            groups: [String]? = nil,
            id: String? = nil,
            modifiedAt: Int64? = nil,
            monitorIds: [Int64]? = nil,
            monitorTags: [String]? = nil,
            query: Datadog.ServiceLevelObjectiveQuery? = nil,
            sliSpecification: Datadog.SLOSliSpec? = nil,
            tags: [String]? = nil,
            targetThreshold: Double? = nil,
            timeframe: Datadog.ServiceLevelObjective.Timeframe? = nil,
            warningThreshold: Double? = nil
        ) {
            self.name = name
            self.thresholds = thresholds
            self.type = type
            self.createdAt = createdAt
            self.creator = creator
            self.description = description
            self.groups = groups
            self.id = id
            self.modifiedAt = modifiedAt
            self.monitorIds = monitorIds
            self.monitorTags = monitorTags
            self.query = query
            self.sliSpecification = sliSpecification
            self.tags = tags
            self.targetThreshold = targetThreshold
            self.timeframe = timeframe
            self.warningThreshold = warningThreshold
        }
    }
}

extension Datadog.ServiceLevelObjective.Timeframe {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "7d": ._7D
            case "30d": ._30D
            case "90d": ._90D
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._7D: "7d"
        case ._30D: "30d"
        case ._90D: "90d"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension Datadog.ServiceLevelObjective.TypeValue {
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

extension Datadog.ServiceLevelObjective {
    public enum Timeframe: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _7D
        case _30D
        case _90D
        case custom
        case other(String)
    }
}

extension Datadog.ServiceLevelObjective {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case metric
        case monitor
        case timeSlice
        case other(String)
    }
}
