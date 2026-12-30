public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_6
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchServiceLevelObjectiveAttributes: Hashable, Sendable, JSON.Coded {
        public var allTags: [String]?
        public var createdAt: Int64?
        public var creator: Datadog.SLOCreator?
        public var description: String?
        public var envTags: [String]?
        public var groups: [String]?
        public var modifiedAt: Int64?
        public var monitorIds: [Int64]?
        public var name: String?
        public var overallStatus: [Datadog.SLOOverallStatuses]?
        public var query: Datadog.SearchSLOQuery?
        public var serviceTags: [String]?
        public var sloType: Datadog.SearchServiceLevelObjectiveAttributes.SloType?
        public var status: Datadog.SLOStatus?
        public var teamTags: [String]?
        public var thresholds: [Datadog.SearchSLOThreshold]?

        public init(
            allTags: [String]? = nil,
            createdAt: Int64? = nil,
            creator: Datadog.SLOCreator? = nil,
            description: String? = nil,
            envTags: [String]? = nil,
            groups: [String]? = nil,
            modifiedAt: Int64? = nil,
            monitorIds: [Int64]? = nil,
            name: String? = nil,
            overallStatus: [Datadog.SLOOverallStatuses]? = nil,
            query: Datadog.SearchSLOQuery? = nil,
            serviceTags: [String]? = nil,
            sloType: Datadog.SearchServiceLevelObjectiveAttributes.SloType? = nil,
            status: Datadog.SLOStatus? = nil,
            teamTags: [String]? = nil,
            thresholds: [Datadog.SearchSLOThreshold]? = nil
        ) {
            self.allTags = allTags
            self.createdAt = createdAt
            self.creator = creator
            self.description = description
            self.envTags = envTags
            self.groups = groups
            self.modifiedAt = modifiedAt
            self.monitorIds = monitorIds
            self.name = name
            self.overallStatus = overallStatus
            self.query = query
            self.serviceTags = serviceTags
            self.sloType = sloType
            self.status = status
            self.teamTags = teamTags
            self.thresholds = thresholds
        }
    }
}

extension Datadog.SearchServiceLevelObjectiveAttributes.SloType {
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

extension Datadog.SearchServiceLevelObjectiveAttributes {
    public enum SloType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case metric
        case monitor
        case timeSlice
        case other(String)
    }
}
