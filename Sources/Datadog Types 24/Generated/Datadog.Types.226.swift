public import Datadog_Types_1
public import Datadog_Types_23
public import Datadog_Types_6
public import Datadog_Types_7
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SLOResponseData: Hashable, Sendable, JSON.Coded {
        public var configuredAlertIds: [Int64]?
        public var createdAt: Int64?
        public var creator: Datadog.V1Creator?
        public var description: String?
        public var groups: [String]?
        public var id: String?
        public var modifiedAt: Int64?
        public var monitorIds: [Int64]?
        public var monitorTags: [String]?
        public var name: String?
        public var query: Datadog.ServiceLevelObjectiveQuery?
        public var sliSpecification: Datadog.SLOSliSpec?
        public var tags: [String]?
        public var targetThreshold: Double?
        public var thresholds: [Datadog.SLOThreshold]?
        public var timeframe: Datadog.SLOResponseData.Timeframe?
        public var type: Datadog.SLOResponseData.TypeValue?
        public var warningThreshold: Double?

        public init(
            configuredAlertIds: [Int64]? = nil,
            createdAt: Int64? = nil,
            creator: Datadog.V1Creator? = nil,
            description: String? = nil,
            groups: [String]? = nil,
            id: String? = nil,
            modifiedAt: Int64? = nil,
            monitorIds: [Int64]? = nil,
            monitorTags: [String]? = nil,
            name: String? = nil,
            query: Datadog.ServiceLevelObjectiveQuery? = nil,
            sliSpecification: Datadog.SLOSliSpec? = nil,
            tags: [String]? = nil,
            targetThreshold: Double? = nil,
            thresholds: [Datadog.SLOThreshold]? = nil,
            timeframe: Datadog.SLOResponseData.Timeframe? = nil,
            type: Datadog.SLOResponseData.TypeValue? = nil,
            warningThreshold: Double? = nil
        ) {
            self.configuredAlertIds = configuredAlertIds
            self.createdAt = createdAt
            self.creator = creator
            self.description = description
            self.groups = groups
            self.id = id
            self.modifiedAt = modifiedAt
            self.monitorIds = monitorIds
            self.monitorTags = monitorTags
            self.name = name
            self.query = query
            self.sliSpecification = sliSpecification
            self.tags = tags
            self.targetThreshold = targetThreshold
            self.thresholds = thresholds
            self.timeframe = timeframe
            self.type = type
            self.warningThreshold = warningThreshold
        }
    }
}

extension Datadog.SLOResponseData.Timeframe {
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

extension Datadog.SLOResponseData.TypeValue {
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

extension Datadog.SLOResponseData {
    public enum Timeframe: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _7D
        case _30D
        case _90D
        case custom
        case other(String)
    }
}

extension Datadog.SLOResponseData {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case metric
        case monitor
        case timeSlice
        case other(String)
    }
}
