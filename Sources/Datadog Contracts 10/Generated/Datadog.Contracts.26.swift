public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_17
public import Datadog_Types_21
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension DatadogContracts10.V2.Incidents.Config {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts10.V2.Incidents.Config.Rules.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.IncidentRulesResponse
            func create(_ request: DatadogContracts10.V2.Incidents.Config.Rules.Request.Create) async throws(Datadog.Failure) -> Datadog.IncidentRuleResponse
            func get(ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.IncidentRuleResponse
            func update(
                ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts10.V2.Incidents.Config.Rules.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.IncidentRuleResponse
            func delete(ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.Rules: HTTP.Interface {}

extension DatadogContracts10.V2.Incidents.Config.Rules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/incidents/config/rules"
        HTTP.Query.form(DatadogContracts10.V2.Incidents.Config.Rules.Request.ListQuery.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.Rules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/incidents/config/rules"
        HTTP.Body.json(DatadogContracts10.V2.Incidents.Config.Rules.Request.Create.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.Rules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/incidents/config/rules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.Rules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/incidents/config/rules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts10.V2.Incidents.Config.Rules.Request.Update.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.Rules.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/incidents/config/rules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.Rules {
    public enum Request {}
}

extension DatadogContracts10.V2.Incidents.Config.Rules.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[task_id]")
        public var filterTaskId: String?
        @Named("filter[trigger]")
        public var filterTrigger: String?
        @Named("incidentTypeUUID")
        public var incidentTypeUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(filterTaskId: String? = nil, filterTrigger: String? = nil, incidentTypeUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.filterTaskId = filterTaskId
            self.filterTrigger = filterTrigger
            self.incidentTypeUuid = incidentTypeUuid
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentRuleDataRequest

        public init(data: Datadog.IncidentRuleDataRequest) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentRulePatchDataRequest

        public init(data: Datadog.IncidentRulePatchDataRequest) {
            self.data = data
        }
    }
}
