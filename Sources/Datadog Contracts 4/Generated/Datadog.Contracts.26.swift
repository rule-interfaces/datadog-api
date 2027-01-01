public import Coder
public import Datadog_Types
public import Datadog_Types_22
public import Datadog_Types_24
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

extension DatadogContracts4.V2.Forms.Versions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UpsertAndPublish: UpsertAndPublish.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                formId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts4.V2.Forms.Versions.UpsertAndPublish.RequestValues.CallAsFunction
            ) async throws(Datadog.Failure) -> Datadog.FormResponse
        }
    }
}

extension DatadogContracts4.V2.Forms.Versions.UpsertAndPublish: HTTP.Interface {}

extension DatadogContracts4.V2.Forms.Versions.UpsertAndPublish.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/forms"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "versions/upsert_and_publish"
        HTTP.Body.json(DatadogContracts4.V2.Forms.Versions.UpsertAndPublish.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts4.V2.Forms.Versions.UpsertAndPublish {
    public enum RequestValues {}
}

extension DatadogContracts4.V2.Forms.Versions.UpsertAndPublish.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UpsertAndPublishFormVersionData

        public init(data: Datadog.UpsertAndPublishFormVersionData) {
            self.data = data
        }
    }
}
