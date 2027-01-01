public import Coder
public import Datadog_Types
public import Datadog_Types_22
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

extension DatadogContracts4.V2.Forms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            var upsertAndPublish: DatadogContracts4.V2.Forms.Versions.UpsertAndPublish { get }
            func callAsFunction(
                formId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts4.V2.Forms.Versions.RequestValues.CallAsFunction
            ) async throws(Datadog.Failure) -> Datadog.FormVersionResponse
        }
    }
}

extension DatadogContracts4.V2.Forms.Versions: HTTP.Interface {}

extension DatadogContracts4.V2.Forms.Versions.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/forms"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "versions"
        HTTP.Body.json(DatadogContracts4.V2.Forms.Versions.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts4.V2.Forms.Versions {
    public enum RequestValues {}
}

extension DatadogContracts4.V2.Forms.Versions.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UpsertFormVersionData

        public init(data: Datadog.UpsertFormVersionData) {
            self.data = data
        }
    }
}
