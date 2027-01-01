public import Datadog_Types
public import Datadog_Types_10
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts1.V2.CasesValue {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts1.V2.CasesValue.Bulk.Request.Create) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts1.V2.CasesValue.Bulk: HTTP.Interface {}

extension DatadogContracts1.V2.CasesValue.Bulk.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/cases/bulk"
        HTTP.Body.json(DatadogContracts1.V2.CasesValue.Bulk.Request.Create.self)
    }
}

extension DatadogContracts1.V2.CasesValue.Bulk {
    public enum Request {}
}

extension DatadogContracts1.V2.CasesValue.Bulk.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CaseBulkUpdateRequestData

        public init(data: Datadog.CaseBulkUpdateRequestData) {
            self.data = data
        }
    }
}
