public import Coder
public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_15
public import Datadog_Types_16
public import Datadog_Types_17
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension DatadogContracts4.V2.FeatureFlags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Environments: Environments.Interface, Sendable {
        public protocol Interface {
            var allocations: DatadogContracts4.V2.FeatureFlags.Environments.Allocations { get }
            func list(_ query: DatadogContracts4.V2.FeatureFlags.Environments.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ListEnvironmentsResponse
            func create(_ request: DatadogContracts4.V2.FeatureFlags.Environments.Request.Create) async throws(Datadog.Failure) -> Datadog.EnvironmentResponse
            func get(environmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.EnvironmentResponse
            func update(
                environmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts4.V2.FeatureFlags.Environments.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.EnvironmentResponse
            func delete(environmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
            func disable(
                featureFlagId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                environmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Datadog.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing>
            func enable(
                featureFlagId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                environmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Datadog.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing>
        }
    }
}

extension DatadogContracts4.V2.FeatureFlags.Environments: HTTP.Interface {}

extension DatadogContracts4.V2.FeatureFlags.Environments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/feature-flags/environments"
        HTTP.Query.form(DatadogContracts4.V2.FeatureFlags.Environments.Request.ListQuery.self)
    }
}

extension DatadogContracts4.V2.FeatureFlags.Environments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/feature-flags/environments"
        HTTP.Body.json(DatadogContracts4.V2.FeatureFlags.Environments.Request.Create.self)
    }
}

extension DatadogContracts4.V2.FeatureFlags.Environments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/feature-flags/environments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts4.V2.FeatureFlags.Environments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/feature-flags/environments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts4.V2.FeatureFlags.Environments.Request.Update.self)
    }
}

extension DatadogContracts4.V2.FeatureFlags.Environments.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/feature-flags/environments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts4.V2.FeatureFlags.Environments.Disable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/feature-flags"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "environments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "disable"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Nothing>, Datadog.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Nothing()), or: Datadog.Failure.refusal)
    }
}

extension DatadogContracts4.V2.FeatureFlags.Environments.Enable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/feature-flags"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "environments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "enable"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Nothing>, Datadog.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Nothing()), or: Datadog.Failure.refusal)
    }
}

extension DatadogContracts4.V2.FeatureFlags.Environments {
    public enum Request {}
}

extension DatadogContracts4.V2.FeatureFlags.Environments.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var name: String?
        public var key: String?
        public var ddEnv: String?
        public var limit: Int64?
        public var offset: Int64?

        public init(name: String? = nil, key: String? = nil, ddEnv: String? = nil, limit: Int64? = nil, offset: Int64? = nil) {
            self.name = name
            self.key = key
            self.ddEnv = ddEnv
            self.limit = limit
            self.offset = offset
        }
    }
}

extension DatadogContracts4.V2.FeatureFlags.Environments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreateEnvironmentData

        public init(data: Datadog.CreateEnvironmentData) {
            self.data = data
        }
    }
}

extension DatadogContracts4.V2.FeatureFlags.Environments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UpdateEnvironmentData

        public init(data: Datadog.UpdateEnvironmentData) {
            self.data = data
        }
    }
}
