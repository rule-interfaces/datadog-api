public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_22
public import Datadog_Types_23
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension DatadogContracts11.V2.SecurityMonitoring.SignalGrouping {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Strategies: Strategies.Interface, Sendable {
        public protocol Interface {
            var configuration: DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Configuration { get }
            func list(_ query: DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.SignalGroupingStrategyListResponse
            func create(
                _ request: DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Request.Create
            ) async throws(Datadog.Failure) -> HTTP.Reply.Message<DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Reply.CreateHeaders, Datadog.SignalGroupingStrategyResponse>
            func get(strategyId: String) async throws(Datadog.Failure) -> Datadog.SignalGroupingStrategyResponse
            func update(
                strategyId: String,
                _ request: DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.SignalGroupingStrategyResponse
            func delete(strategyId: String, _ query: DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Request.DeleteQuery) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security_monitoring/signal_grouping/strategies"
        HTTP.Query.form(DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Request.ListQuery.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security_monitoring/signal_grouping/strategies"
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Datadog.SignalGroupingStrategyResponse.Codec>
            >,
            Datadog.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Datadog.SignalGroupingStrategyResponse.coder)
            ),
            or: Datadog.Failure.refusal
        )
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security_monitoring/signal_grouping/strategies"
        \.strategyId
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/security_monitoring/signal_grouping/strategies"
        \.strategyId
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Request.Update.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/security_monitoring/signal_grouping/strategies"
        \.strategyId
        HTTP.Query.form(DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Request.DeleteQuery.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies {
    public enum Request {}
}

extension DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[number]")
        public var pageNumber: Int64?
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("filter[name]")
        public var filterName: String?
        @Named("filter[strategy_type]")
        public var filterStrategyType: DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Request.ListQuery.FilterStrategyType?
        @Named("filter[query]")
        public var filterQuery: String?
        @Named("filter[id]")
        public var filterId: String?
        @Named("filter[updated_at][from]")
        public var filterUpdatedAtFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("filter[updated_at][to]")
        public var filterUpdatedAtTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sort: String?

        public init(
            pageNumber: Int64? = nil,
            pageSize: Int64? = nil,
            filterName: String? = nil,
            filterStrategyType: DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Request.ListQuery.FilterStrategyType? = nil,
            filterQuery: String? = nil,
            filterId: String? = nil,
            filterUpdatedAtFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            filterUpdatedAtTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sort: String? = nil
        ) {
            self.pageNumber = pageNumber
            self.pageSize = pageSize
            self.filterName = filterName
            self.filterStrategyType = filterStrategyType
            self.filterQuery = filterQuery
            self.filterId = filterId
            self.filterUpdatedAtFrom = filterUpdatedAtFrom
            self.filterUpdatedAtTo = filterUpdatedAtTo
            self.sort = sort
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SignalGroupingStrategyCreateData

        public init(data: Datadog.SignalGroupingStrategyCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SignalGroupingStrategyUpdateData

        public init(data: Datadog.SignalGroupingStrategyUpdateData) {
            self.data = data
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form::Form.Coded {
        public var version: Int64

        public init(version: Int64) {
            self.version = version
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies {
    public enum Reply {}
}

extension DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Request.ListQuery.FilterStrategyType {
    public var description: String { rawValue }
}

extension DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Request.ListQuery {
    public enum FilterStrategyType: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case systemDefined = "system_defined"
        case userDefined = "user_defined"
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Reply.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}
