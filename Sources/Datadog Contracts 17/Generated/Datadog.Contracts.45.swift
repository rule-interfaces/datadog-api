public import Datadog_Types
public import Datadog_Types_22
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts17.V2.RoutingRules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Get: Get.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ query: DatadogContracts17.V2.RoutingRules.Get.RequestValues.CallAsFunctionQuery) async throws(Datadog.Failure) -> Datadog.AiGatewayRoutingRuleResponse
        }
    }
}

extension DatadogContracts17.V2.RoutingRules.Get: HTTP.Interface {}

extension DatadogContracts17.V2.RoutingRules.Get.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/routing-rules/get"
        HTTP.Query.form(DatadogContracts17.V2.RoutingRules.Get.RequestValues.CallAsFunctionQuery.self)
    }
}

extension DatadogContracts17.V2.RoutingRules.Get {
    public enum RequestValues {}
}

extension DatadogContracts17.V2.RoutingRules.Get.RequestValues {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form::Form.Coded {
        public var slug: String

        public init(slug: String) {
            self.slug = slug
        }
    }
}
