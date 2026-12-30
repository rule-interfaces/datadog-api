public import Coder
public import Datadog_Types
public import Datadog_Types_15
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension DatadogContracts4.V2.AppBuilder.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SelfService: SelfService.Interface, Sendable {
        public protocol Interface {
            func update(appId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: DatadogContracts4.V2.AppBuilder.Apps.SelfService.Request.Update) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts4.V2.AppBuilder.Apps.SelfService: HTTP.Interface {}

extension DatadogContracts4.V2.AppBuilder.Apps.SelfService.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/app-builder/apps"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "self-service"
        HTTP.Body.json(DatadogContracts4.V2.AppBuilder.Apps.SelfService.Request.Update.self)
    }
}

extension DatadogContracts4.V2.AppBuilder.Apps.SelfService {
    public enum Request {}
}

extension DatadogContracts4.V2.AppBuilder.Apps.SelfService.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UpdateAppSelfServiceRequestData?

        public init(data: Datadog.UpdateAppSelfServiceRequestData? = nil) {
            self.data = data
        }
    }
}
