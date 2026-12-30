public import Datadog_Types
public import Datadog_Types_17
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts15.V2.Ndm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Interfaces: Interfaces.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts15.V2.Ndm.Interfaces.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.GetInterfacesResponse
        }
    }
}

extension DatadogContracts15.V2.Ndm.Interfaces: HTTP.Interface {}

extension DatadogContracts15.V2.Ndm.Interfaces.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/ndm/interfaces"
        HTTP.Query.form(DatadogContracts15.V2.Ndm.Interfaces.Request.ListQuery.self)
    }
}

extension DatadogContracts15.V2.Ndm.Interfaces {
    public enum Request {}
}

extension DatadogContracts15.V2.Ndm.Interfaces.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var deviceId: String
        public var getIpAddresses: Bool?

        public init(deviceId: String, getIpAddresses: Bool? = nil) {
            self.deviceId = deviceId
            self.getIpAddresses = getIpAddresses
        }
    }
}
