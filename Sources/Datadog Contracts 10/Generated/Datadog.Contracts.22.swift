public import Coder
public import Datadog_Types
public import Datadog_Types_21
public import Datadog_Types_23
import Form_IETF_RFC_4122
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
    public struct ImpactFields: ImpactFields.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.IncidentImpactFieldsResponse
            func create(_ request: DatadogContracts10.V2.Incidents.Config.ImpactFields.Request.Create) async throws(Datadog.Failure) -> Datadog.IncidentImpactFieldResponse
            func replace(
                fieldId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts10.V2.Incidents.Config.ImpactFields.Request.Replace
            ) async throws(Datadog.Failure) -> Datadog.IncidentImpactFieldResponse
            func delete(fieldId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.ImpactFields: HTTP.Interface {}

extension DatadogContracts10.V2.Incidents.Config.ImpactFields.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/incidents/config/impact-fields"
    }
}

extension DatadogContracts10.V2.Incidents.Config.ImpactFields.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/incidents/config/impact-fields"
        HTTP.Body.json(DatadogContracts10.V2.Incidents.Config.ImpactFields.Request.Create.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.ImpactFields.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/incidents/config/impact-fields"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts10.V2.Incidents.Config.ImpactFields.Request.Replace.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.ImpactFields.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/incidents/config/impact-fields"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.ImpactFields {
    public enum Request {}
}

extension DatadogContracts10.V2.Incidents.Config.ImpactFields.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentImpactFieldDataRequest

        public init(data: Datadog.IncidentImpactFieldDataRequest) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.ImpactFields.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentImpactFieldDataRequest

        public init(data: Datadog.IncidentImpactFieldDataRequest) {
            self.data = data
        }
    }
}
