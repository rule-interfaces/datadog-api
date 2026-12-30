public import Datadog_Types
public import Datadog_Types_19
public import Datadog_Types_22
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts17.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RestrictionPolicy: RestrictionPolicy.Interface, Sendable {
        public protocol Interface {
            func get(resourceId: String) async throws(Datadog.Failure) -> Datadog.RestrictionPolicyResponse
            func update(
                resourceId: String,
                _ query: DatadogContracts17.V2.RestrictionPolicy.Request.UpdateQuery,
                _ request: DatadogContracts17.V2.RestrictionPolicy.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.RestrictionPolicyResponse
            func delete(resourceId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts17.V2.RestrictionPolicy: HTTP.Interface {}

extension DatadogContracts17.V2.RestrictionPolicy.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/restriction_policy"
        \.resourceId
    }
}

extension DatadogContracts17.V2.RestrictionPolicy.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/restriction_policy"
        \.resourceId
        HTTP.Query.form(DatadogContracts17.V2.RestrictionPolicy.Request.UpdateQuery.self)
        HTTP.Body.json(DatadogContracts17.V2.RestrictionPolicy.Request.Update.self)
    }
}

extension DatadogContracts17.V2.RestrictionPolicy.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/restriction_policy"
        \.resourceId
    }
}

extension DatadogContracts17.V2.RestrictionPolicy {
    public enum Request {}
}

extension DatadogContracts17.V2.RestrictionPolicy.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form::Form.Coded {
        public var allowSelfLockout: Bool?

        public init(allowSelfLockout: Bool? = nil) {
            self.allowSelfLockout = allowSelfLockout
        }
    }
}

extension DatadogContracts17.V2.RestrictionPolicy.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RestrictionPolicy

        public init(data: Datadog.RestrictionPolicy) {
            self.data = data
        }
    }
}
