public import Coder
public import Datadog_Types
public import Datadog_Types_13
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

extension DatadogContracts12.V2.Statuspages.Maintenances {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Updates: Updates.Interface, Sendable {
        public protocol Interface {
            func update(
                pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                maintenanceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                updateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts12.V2.Statuspages.Maintenances.Updates.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.MaintenanceUpdate
        }
    }
}

extension DatadogContracts12.V2.Statuspages.Maintenances.Updates: HTTP.Interface {}

extension DatadogContracts12.V2.Statuspages.Maintenances.Updates.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/statuspages"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "maintenances"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "updates"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts12.V2.Statuspages.Maintenances.Updates.Request.Update.self)
    }
}

extension DatadogContracts12.V2.Statuspages.Maintenances.Updates {
    public enum Request {}
}

extension DatadogContracts12.V2.Statuspages.Maintenances.Updates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.PatchMaintenanceUpdateRequestData?

        public init(data: Datadog.PatchMaintenanceUpdateRequestData? = nil) {
            self.data = data
        }
    }
}
