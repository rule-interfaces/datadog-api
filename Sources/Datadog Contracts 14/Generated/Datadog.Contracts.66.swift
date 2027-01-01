public import Datadog_Types
public import Datadog_Types_23
public import Datadog_Types_6
public import Datadog_Types_7
public import Datadog_Types_9
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts14.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Slo: Slo.Interface, Sendable {
        public protocol Interface {
            var bulkDelete: DatadogContracts14.V1.Slo.BulkDelete { get }
            var canDelete: DatadogContracts14.V1.Slo.CanDelete { get }
            var correction: DatadogContracts14.V1.Slo.Correction { get }
            var search: DatadogContracts14.V1.Slo.Search { get }
            var corrections: DatadogContracts14.V1.Slo.Corrections { get }
            var history: DatadogContracts14.V1.Slo.History { get }
            func list(_ query: DatadogContracts14.V1.Slo.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.SLOListResponse
            func create(_ request: DatadogContracts14.V1.Slo.Request.Create) async throws(Datadog.Failure) -> Datadog.SLOListResponse
            func get(sloId: String, _ query: DatadogContracts14.V1.Slo.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.SLOResponse
            func replace(sloId: String, _ request: DatadogContracts14.V1.Slo.Request.Replace) async throws(Datadog.Failure) -> Datadog.SLOListResponse
            func delete(sloId: String, _ query: DatadogContracts14.V1.Slo.Request.DeleteQuery) async throws(Datadog.Failure) -> Datadog.SLODeleteResponse
        }
    }
}

extension DatadogContracts14.V1.Slo: HTTP.Interface {}

extension DatadogContracts14.V1.Slo.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/slo"
        HTTP.Query.form(DatadogContracts14.V1.Slo.Request.ListQuery.self)
    }
}

extension DatadogContracts14.V1.Slo.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/slo"
        HTTP.Body.json(DatadogContracts14.V1.Slo.Request.Create.self)
    }
}

extension DatadogContracts14.V1.Slo.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v1/slo/can_delete", "api/v1/slo/correction", "api/v1/slo/search")
        "api/v1/slo"
        \.sloId
        HTTP.Query.form(DatadogContracts14.V1.Slo.Request.GetQuery.self)
    }
}

extension DatadogContracts14.V1.Slo.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/slo"
        \.sloId
        HTTP.Body.json(DatadogContracts14.V1.Slo.Request.Replace.self)
    }
}

extension DatadogContracts14.V1.Slo.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/slo"
        \.sloId
        HTTP.Query.form(DatadogContracts14.V1.Slo.Request.DeleteQuery.self)
    }
}

extension DatadogContracts14.V1.Slo {
    public enum Request {}
}

extension DatadogContracts14.V1.Slo.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var ids: String?
        public var query: String?
        public var tagsQuery: String?
        public var metricsQuery: String?
        public var limit: Int64?
        public var offset: Int64?
        public var isDeleted: Bool?

        public init(ids: String? = nil, query: String? = nil, tagsQuery: String? = nil, metricsQuery: String? = nil, limit: Int64? = nil, offset: Int64? = nil, isDeleted: Bool? = nil) {
            self.ids = ids
            self.query = query
            self.tagsQuery = tagsQuery
            self.metricsQuery = metricsQuery
            self.limit = limit
            self.offset = offset
            self.isDeleted = isDeleted
        }
    }
}

extension DatadogContracts14.V1.Slo.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var thresholds: [Datadog.SLOThreshold]
        public var type: DatadogContracts14.V1.Slo.Request.Create.TypeValue
        public var description: String?
        public var groups: [String]?
        public var monitorIds: [Int64]?
        public var query: Datadog.ServiceLevelObjectiveQuery?
        public var sliSpecification: Datadog.SLOSliSpec?
        public var tags: [String]?
        public var targetThreshold: Double?
        public var timeframe: DatadogContracts14.V1.Slo.Request.Create.Timeframe?
        public var warningThreshold: Double?

        public init(
            name: String,
            thresholds: [Datadog.SLOThreshold],
            type: DatadogContracts14.V1.Slo.Request.Create.TypeValue,
            description: String? = nil,
            groups: [String]? = nil,
            monitorIds: [Int64]? = nil,
            query: Datadog.ServiceLevelObjectiveQuery? = nil,
            sliSpecification: Datadog.SLOSliSpec? = nil,
            tags: [String]? = nil,
            targetThreshold: Double? = nil,
            timeframe: DatadogContracts14.V1.Slo.Request.Create.Timeframe? = nil,
            warningThreshold: Double? = nil
        ) {
            self.name = name
            self.thresholds = thresholds
            self.type = type
            self.description = description
            self.groups = groups
            self.monitorIds = monitorIds
            self.query = query
            self.sliSpecification = sliSpecification
            self.tags = tags
            self.targetThreshold = targetThreshold
            self.timeframe = timeframe
            self.warningThreshold = warningThreshold
        }
    }
}

extension DatadogContracts14.V1.Slo.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var withConfiguredAlertIds: Bool?

        public init(withConfiguredAlertIds: Bool? = nil) {
            self.withConfiguredAlertIds = withConfiguredAlertIds
        }
    }
}

extension DatadogContracts14.V1.Slo.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var thresholds: [Datadog.SLOThreshold]
        public var type: DatadogContracts14.V1.Slo.Request.Replace.TypeValue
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
        public var timeframe: DatadogContracts14.V1.Slo.Request.Replace.Timeframe?
        public var warningThreshold: Double?

        public init(
            name: String,
            thresholds: [Datadog.SLOThreshold],
            type: DatadogContracts14.V1.Slo.Request.Replace.TypeValue,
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
            timeframe: DatadogContracts14.V1.Slo.Request.Replace.Timeframe? = nil,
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

extension DatadogContracts14.V1.Slo.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form::Form.Coded {
        public var force: String?

        public init(force: String? = nil) {
            self.force = force
        }
    }
}

extension DatadogContracts14.V1.Slo.Request.Create.Timeframe {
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

extension DatadogContracts14.V1.Slo.Request.Create.TypeValue {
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

extension DatadogContracts14.V1.Slo.Request.Create {
    public enum Timeframe: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _7D
        case _30D
        case _90D
        case custom
        case other(String)
    }
}

extension DatadogContracts14.V1.Slo.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case metric
        case monitor
        case timeSlice
        case other(String)
    }
}

extension DatadogContracts14.V1.Slo.Request.Replace.Timeframe {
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

extension DatadogContracts14.V1.Slo.Request.Replace.TypeValue {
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

extension DatadogContracts14.V1.Slo.Request.Replace {
    public enum Timeframe: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _7D
        case _30D
        case _90D
        case custom
        case other(String)
    }
}

extension DatadogContracts14.V1.Slo.Request.Replace {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case metric
        case monitor
        case timeSlice
        case other(String)
    }
}
