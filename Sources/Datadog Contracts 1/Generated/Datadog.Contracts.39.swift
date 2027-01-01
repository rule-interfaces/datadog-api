public import Coder
public import Datadog_Types
public import Datadog_Types_15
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

extension DatadogContracts1.V2.AppBuilder.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProtectionLevel: ProtectionLevel.Interface, Sendable {
        public protocol Interface {
            func update(
                appId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts1.V2.AppBuilder.Apps.ProtectionLevel.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.UpdateAppResponse
        }
    }
}

extension DatadogContracts1.V2.AppBuilder.Apps.ProtectionLevel: HTTP.Interface {}

extension DatadogContracts1.V2.AppBuilder.Apps.ProtectionLevel.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/app-builder/apps"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "protection-level"
        HTTP.Body.json(DatadogContracts1.V2.AppBuilder.Apps.ProtectionLevel.Request.Update.self)
    }
}

extension DatadogContracts1.V2.AppBuilder.Apps.ProtectionLevel {
    public enum Request {}
}

extension DatadogContracts1.V2.AppBuilder.Apps.ProtectionLevel.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UpdateAppProtectionLevelRequestData?

        public init(data: Datadog.UpdateAppProtectionLevelRequestData? = nil) {
            self.data = data
        }
    }
}
