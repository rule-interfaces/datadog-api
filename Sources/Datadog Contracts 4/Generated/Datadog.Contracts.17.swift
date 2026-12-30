public import Coder
public import Datadog_Types
public import Datadog_Types_15
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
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
    public struct VersionName: VersionName.Interface, Sendable {
        public protocol Interface {
            func update(
                appId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts4.V2.AppBuilder.Apps.VersionName.Request.UpdateQuery,
                _ request: DatadogContracts4.V2.AppBuilder.Apps.VersionName.Request.Update
            ) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts4.V2.AppBuilder.Apps.VersionName: HTTP.Interface {}

extension DatadogContracts4.V2.AppBuilder.Apps.VersionName.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/app-builder/apps"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "version-name"
        HTTP.Query.form(DatadogContracts4.V2.AppBuilder.Apps.VersionName.Request.UpdateQuery.self)
        HTTP.Body.json(DatadogContracts4.V2.AppBuilder.Apps.VersionName.Request.Update.self)
    }
}

extension DatadogContracts4.V2.AppBuilder.Apps.VersionName {
    public enum Request {}
}

extension DatadogContracts4.V2.AppBuilder.Apps.VersionName.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form::Form.Coded {
        public var version: String

        public init(version: String) {
            self.version = version
        }
    }
}

extension DatadogContracts4.V2.AppBuilder.Apps.VersionName.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UpdateAppVersionNameRequestData?

        public init(data: Datadog.UpdateAppVersionNameRequestData? = nil) {
            self.data = data
        }
    }
}
