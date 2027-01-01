public import Datadog_Types
public import Datadog_Types_19
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts12.V2.Stegadography {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GetWidgets: GetWidgets.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts12.V2.Stegadography.GetWidgets.RequestValues.CallAsFunction) async throws(Datadog.Failure) -> Datadog.StegadographyGetWidgetsResponse
        }
    }
}

extension DatadogContracts12.V2.Stegadography.GetWidgets: HTTP.Interface {}

extension DatadogContracts12.V2.Stegadography.GetWidgets.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/stegadography/get-widgets"
        HTTP.Body.multipart(DatadogContracts12.V2.Stegadography.GetWidgets.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts12.V2.Stegadography.GetWidgets {
    public enum RequestValues {}
}

extension DatadogContracts12.V2.Stegadography.GetWidgets.RequestValues {
    public struct CallAsFunction: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var image: HTTP.Body.Multipart.File

        public init(image: HTTP.Body.Multipart.File) {
            self.image = image
        }
    }
}

extension DatadogContracts12.V2.Stegadography.GetWidgets.RequestValues.CallAsFunction {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let image = files["image"]?.first else { return nil }
        self.init(image: image)
    }

    public var values: Values { .init() }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["image"] = [image]
        return parts
    }
}

extension DatadogContracts12.V2.Stegadography.GetWidgets.RequestValues.CallAsFunction {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {

        public init() {
        }
    }
}
