public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_19
public import Datadog_Types_22
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension DatadogContracts6.V2.Cost {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UnitCosts: UnitCosts.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.UnitCostsResponse
            func create(
                _ request: DatadogContracts6.V2.Cost.UnitCosts.Request.Create
            ) async throws(Datadog.Failure) -> HTTP.Reply.Message<DatadogContracts6.V2.Cost.UnitCosts.Reply.CreateHeaders, Datadog.UnitCostResponse>
            func get(unitCostId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.UnitCostResponse
            func replace(unitCostId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: DatadogContracts6.V2.Cost.UnitCosts.Request.Replace) async throws(Datadog.Failure) -> Datadog.UnitCostResponse
            func delete(unitCostId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts6.V2.Cost.UnitCosts: HTTP.Interface {}

extension DatadogContracts6.V2.Cost.UnitCosts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cost/unit_costs"
    }
}

extension DatadogContracts6.V2.Cost.UnitCosts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/cost/unit_costs"
        HTTP.Body.json(DatadogContracts6.V2.Cost.UnitCosts.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DatadogContracts6.V2.Cost.UnitCosts.Reply.CreateHeaders>, HTTP.Reply.JSON<Datadog.UnitCostResponse.Codec>>,
            Datadog.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DatadogContracts6.V2.Cost.UnitCosts.Reply.CreateHeaders.self), HTTP.Reply.JSON(Datadog.UnitCostResponse.coder)), or: Datadog.Failure.refusal)
    }
}

extension DatadogContracts6.V2.Cost.UnitCosts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cost/unit_costs"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts6.V2.Cost.UnitCosts.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/cost/unit_costs"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts6.V2.Cost.UnitCosts.Request.Replace.self)
    }
}

extension DatadogContracts6.V2.Cost.UnitCosts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/cost/unit_costs"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts6.V2.Cost.UnitCosts {
    public enum Request {}
}

extension DatadogContracts6.V2.Cost.UnitCosts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UnitCostCreateRequestData

        public init(data: Datadog.UnitCostCreateRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts6.V2.Cost.UnitCosts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UnitCostUpdateRequestData

        public init(data: Datadog.UnitCostUpdateRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts6.V2.Cost.UnitCosts {
    public enum Reply {}
}

extension DatadogContracts6.V2.Cost.UnitCosts.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension DatadogContracts6.V2.Cost.UnitCosts.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DatadogContracts6.V2.Cost.UnitCosts.Reply.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}
