public import Coder
public import Datadog_Types
public import Datadog_Types_20
public import Datadog_Types_24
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

extension DatadogContracts20.V2.Statuspages.Maintenances {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Backfill: Backfill.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts20.V2.Statuspages.Maintenances.Backfill.RequestValues.CallAsFunctionQuery,
                _ request: DatadogContracts20.V2.Statuspages.Maintenances.Backfill.RequestValues.CallAsFunction
            ) async throws(Datadog.Failure) -> Datadog.Maintenance
        }
    }
}

extension DatadogContracts20.V2.Statuspages.Maintenances.Backfill: HTTP.Interface {}

extension DatadogContracts20.V2.Statuspages.Maintenances.Backfill.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/statuspages"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "maintenances/backfill"
        HTTP.Query.form(DatadogContracts20.V2.Statuspages.Maintenances.Backfill.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(DatadogContracts20.V2.Statuspages.Maintenances.Backfill.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts20.V2.Statuspages.Maintenances.Backfill {
    public enum RequestValues {}
}

extension DatadogContracts20.V2.Statuspages.Maintenances.Backfill.RequestValues {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts20.V2.Statuspages.Maintenances.Backfill.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreateBackfilledMaintenanceRequestData?

        public init(data: Datadog.CreateBackfilledMaintenanceRequestData? = nil) {
            self.data = data
        }
    }
}
