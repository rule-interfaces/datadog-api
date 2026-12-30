import Coder_Macros
public import Datadog_Types
public import Datadog_Types_19
public import Datadog_Types_4
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts22.V1.LogsQueries {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts22.V1.LogsQueries.List.RequestValues.CallAsFunction) async throws(Datadog.Failure) -> Datadog.V1LogsListResponse
        }
    }
}

extension DatadogContracts22.V1.LogsQueries.List: HTTP.Interface {}

extension DatadogContracts22.V1.LogsQueries.List.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/logs-queries/list"
        HTTP.Body.json(DatadogContracts22.V1.LogsQueries.List.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts22.V1.LogsQueries.List {
    public enum RequestValues {}
}

extension DatadogContracts22.V1.LogsQueries.List.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var time: Datadog.LogsListRequestTime
        public var index: String?
        public var limit: Int32?
        public var query: String?
        public var sort: DatadogContracts22.V1.LogsQueries.List.RequestValues.CallAsFunction.Sort?
        @Named("startAt")
        public var startAt: String?

        public init(
            time: Datadog.LogsListRequestTime,
            index: String? = nil,
            limit: Int32? = nil,
            query: String? = nil,
            sort: DatadogContracts22.V1.LogsQueries.List.RequestValues.CallAsFunction.Sort? = nil,
            startAt: String? = nil
        ) {
            self.time = time
            self.index = index
            self.limit = limit
            self.query = query
            self.sort = sort
            self.startAt = startAt
        }
    }
}

extension DatadogContracts22.V1.LogsQueries.List.RequestValues.CallAsFunction.Sort {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asc": .asc
            case "desc": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "asc"
        case .desc: "desc"
        case .other(let value): value
        }
    }
}

extension DatadogContracts22.V1.LogsQueries.List.RequestValues.CallAsFunction {
    public enum Sort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}
