public import Coder
public import Datadog_Types
public import Datadog_Types_17
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562

extension DatadogContracts4.V2.AppBuilder {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Blueprint: Blueprint.Interface, Sendable {
        public protocol Interface {
            func get(blueprintId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.GetBlueprintResponse
        }
    }
}

extension DatadogContracts4.V2.AppBuilder.Blueprint: HTTP.Interface {}

extension DatadogContracts4.V2.AppBuilder.Blueprint.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/app-builder/blueprint"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}
