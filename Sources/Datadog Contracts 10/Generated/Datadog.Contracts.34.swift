public import Datadog_Types
public import Datadog_Types_21
public import Datadog_Types_24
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

extension DatadogContracts10.V2.Incidents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Import: Import.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ query: DatadogContracts10.V2.Incidents.Import.RequestValues.CallAsFunctionQuery,
                _ request: DatadogContracts10.V2.Incidents.Import.RequestValues.CallAsFunction
            ) async throws(Datadog.Failure) -> Datadog.IncidentImportResponse
        }
    }
}

extension DatadogContracts10.V2.Incidents.Import: HTTP.Interface {}

extension DatadogContracts10.V2.Incidents.Import.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/incidents/import"
        HTTP.Query.form(DatadogContracts10.V2.Incidents.Import.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(DatadogContracts10.V2.Incidents.Import.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts10.V2.Incidents.Import {
    public enum RequestValues {}
}

extension DatadogContracts10.V2.Incidents.Import.RequestValues {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: Datadog.Joined<DatadogContracts10.V2.Incidents.Import.RequestValues.CallAsFunctionQuery.Include>?

        public init(include: Datadog.Joined<DatadogContracts10.V2.Incidents.Import.RequestValues.CallAsFunctionQuery.Include>? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts10.V2.Incidents.Import.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentImportRequestData

        public init(data: Datadog.IncidentImportRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Incidents.Import.RequestValues.CallAsFunctionQuery.Include {
    public var description: String { rawValue }
}

extension DatadogContracts10.V2.Incidents.Import.RequestValues.CallAsFunctionQuery {
    public enum Include: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case lastModifiedByUser = "last_modified_by_user"
        case createdByUser = "created_by_user"
        case commanderUser = "commander_user"
        case declaredByUser = "declared_by_user"
        case incidentType = "incident_type"
    }
}
