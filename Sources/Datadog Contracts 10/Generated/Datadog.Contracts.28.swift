public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_17
public import Datadog_Types_21
public import Datadog_Types_23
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
    public struct TransitionForms: TransitionForms.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts10.V2.Incidents.Config.TransitionForms.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.IncidentTransitionFormsResponse
            func create(_ request: DatadogContracts10.V2.Incidents.Config.TransitionForms.Request.Create) async throws(Datadog.Failure) -> Datadog.IncidentTransitionFormResponse
            func update(
                transitionFormId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts10.V2.Incidents.Config.TransitionForms.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.IncidentTransitionFormResponse
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.TransitionForms: HTTP.Interface {}

extension DatadogContracts10.V2.Incidents.Config.TransitionForms.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/incidents/config/transition-forms"
        HTTP.Query.form(DatadogContracts10.V2.Incidents.Config.TransitionForms.Request.ListQuery.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.TransitionForms.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/incidents/config/transition-forms"
        HTTP.Body.json(DatadogContracts10.V2.Incidents.Config.TransitionForms.Request.Create.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.TransitionForms.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/incidents/config/transition-forms"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts10.V2.Incidents.Config.TransitionForms.Request.Update.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.TransitionForms {
    public enum Request {}
}

extension DatadogContracts10.V2.Incidents.Config.TransitionForms.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[incident-type]")
        public var filterIncidentType: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(filterIncidentType: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.filterIncidentType = filterIncidentType
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.TransitionForms.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentTransitionFormDataRequest

        public init(data: Datadog.IncidentTransitionFormDataRequest) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.TransitionForms.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentTransitionFormPatchDataRequest

        public init(data: Datadog.IncidentTransitionFormPatchDataRequest) {
            self.data = data
        }
    }
}
