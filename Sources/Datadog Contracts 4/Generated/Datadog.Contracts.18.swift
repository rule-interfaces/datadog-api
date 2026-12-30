public import Coder
public import Datadog_Types
public import Datadog_Types_17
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
import JSON
import JSON_IETF_RFC_9562

extension DatadogContracts4.V2.AppBuilder.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func list(
                appId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts4.V2.AppBuilder.Apps.Versions.Request.ListQuery
            ) async throws(Datadog.Failure) -> Datadog.ListAppVersionsResponse
        }
    }
}

extension DatadogContracts4.V2.AppBuilder.Apps.Versions: HTTP.Interface {}

extension DatadogContracts4.V2.AppBuilder.Apps.Versions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/app-builder/apps"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "versions"
        HTTP.Query.form(DatadogContracts4.V2.AppBuilder.Apps.Versions.Request.ListQuery.self)
    }
}

extension DatadogContracts4.V2.AppBuilder.Apps.Versions {
    public enum Request {}
}

extension DatadogContracts4.V2.AppBuilder.Apps.Versions.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var limit: Int64?
        public var page: Int64?

        public init(limit: Int64? = nil, page: Int64? = nil) {
            self.limit = limit
            self.page = page
        }
    }
}
