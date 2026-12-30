public import Coder
public import Datadog_Types
public import Datadog_Types_14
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

extension DatadogContracts12.V2.Integration.Slack {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UserBindings: UserBindings.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts12.V2.Integration.Slack.UserBindings.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.SlackUserBindingsResponse
        }
    }
}

extension DatadogContracts12.V2.Integration.Slack.UserBindings: HTTP.Interface {}

extension DatadogContracts12.V2.Integration.Slack.UserBindings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration/slack/user-bindings"
        HTTP.Query.form(DatadogContracts12.V2.Integration.Slack.UserBindings.Request.ListQuery.self)
    }
}

extension DatadogContracts12.V2.Integration.Slack.UserBindings {
    public enum Request {}
}

extension DatadogContracts12.V2.Integration.Slack.UserBindings.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var userUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(userUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.userUuid = userUuid
        }
    }
}
