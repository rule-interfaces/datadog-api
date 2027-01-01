public import Datadog_Types
public import Datadog_Types_15
public import Datadog_Types_20
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts2.V2.Cost {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AccountFilters: AccountFilters.Interface, Sendable {
        public protocol Interface {
            func get(cloudAccountId: Int64) async throws(Datadog.Failure) -> Datadog.AccountFiltersResponse
            func update(cloudAccountId: Int64, _ request: DatadogContracts2.V2.Cost.AccountFilters.Request.Update) async throws(Datadog.Failure) -> Datadog.AccountFiltersResponse
        }
    }
}

extension DatadogContracts2.V2.Cost.AccountFilters: HTTP.Interface {}

extension DatadogContracts2.V2.Cost.AccountFilters.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cost/account_filters"
        \.cloudAccountId
    }
}

extension DatadogContracts2.V2.Cost.AccountFilters.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/cost/account_filters"
        \.cloudAccountId
        HTTP.Body.json(DatadogContracts2.V2.Cost.AccountFilters.Request.Update.self)
    }
}

extension DatadogContracts2.V2.Cost.AccountFilters {
    public enum Request {}
}

extension DatadogContracts2.V2.Cost.AccountFilters.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AccountFiltersPatchData

        public init(data: Datadog.AccountFiltersPatchData) {
            self.data = data
        }
    }
}
