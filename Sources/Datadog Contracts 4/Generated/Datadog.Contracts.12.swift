public import Coder
public import Datadog_Types
public import Datadog_Types_18
public import Datadog_Types_19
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

extension DatadogContracts4.V2.AppBuilder.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deployment: Deployment.Interface, Sendable {
        public protocol Interface {
            func create(appId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.PublishAppResponse
            func delete(appId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.UnpublishAppResponse
        }
    }
}

extension DatadogContracts4.V2.AppBuilder.Apps.Deployment: HTTP.Interface {}

extension DatadogContracts4.V2.AppBuilder.Apps.Deployment.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/app-builder/apps"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "deployment"
    }
}

extension DatadogContracts4.V2.AppBuilder.Apps.Deployment.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/app-builder/apps"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "deployment"
    }
}
