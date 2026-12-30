public import Datadog_Types
public import Datadog_Types_20
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts9.V2.Forms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CreateAndPublish: CreateAndPublish.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts9.V2.Forms.CreateAndPublish.RequestValues.CallAsFunction) async throws(Datadog.Failure) -> Datadog.FormResponse
        }
    }
}

extension DatadogContracts9.V2.Forms.CreateAndPublish: HTTP.Interface {}

extension DatadogContracts9.V2.Forms.CreateAndPublish.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/forms/create_and_publish"
        HTTP.Body.json(DatadogContracts9.V2.Forms.CreateAndPublish.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts9.V2.Forms.CreateAndPublish {
    public enum RequestValues {}
}

extension DatadogContracts9.V2.Forms.CreateAndPublish.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreateFormData

        public init(data: Datadog.CreateFormData) {
            self.data = data
        }
    }
}
