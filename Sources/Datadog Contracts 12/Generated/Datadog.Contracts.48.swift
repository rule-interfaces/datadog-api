public import Datadog_Types
public import Datadog_Types_14
public import Datadog_Types_15
public import Datadog_Types_19
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts12.V2.Integration.Statuspage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Account: Account.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Datadog.Failure) -> Datadog.StatuspageAccountResponse
            func create(_ request: DatadogContracts12.V2.Integration.Statuspage.Account.Request.Create) async throws(Datadog.Failure) -> Datadog.StatuspageAccountResponse
            func update(_ request: DatadogContracts12.V2.Integration.Statuspage.Account.Request.Update) async throws(Datadog.Failure) -> Datadog.StatuspageAccountResponse
            func delete() async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts12.V2.Integration.Statuspage.Account: HTTP.Interface {}

extension DatadogContracts12.V2.Integration.Statuspage.Account.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration/statuspage/account"
    }
}

extension DatadogContracts12.V2.Integration.Statuspage.Account.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/integration/statuspage/account"
        HTTP.Body.json(DatadogContracts12.V2.Integration.Statuspage.Account.Request.Create.self)
    }
}

extension DatadogContracts12.V2.Integration.Statuspage.Account.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/integration/statuspage/account"
        HTTP.Body.json(DatadogContracts12.V2.Integration.Statuspage.Account.Request.Update.self)
    }
}

extension DatadogContracts12.V2.Integration.Statuspage.Account.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/integration/statuspage/account"
    }
}

extension DatadogContracts12.V2.Integration.Statuspage.Account {
    public enum Request {}
}

extension DatadogContracts12.V2.Integration.Statuspage.Account.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.StatuspageAccountCreateData

        public init(data: Datadog.StatuspageAccountCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts12.V2.Integration.Statuspage.Account.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.StatuspageAccountUpdateData

        public init(data: Datadog.StatuspageAccountUpdateData) {
            self.data = data
        }
    }
}
