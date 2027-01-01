import Coder_Macros
public import Datadog_Types
public import Datadog_Types_20
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts3.V2.Eudm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Devices: Devices.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts3.V2.Eudm.Devices.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.DeviceBaseArray
            func get(deviceId: String) async throws(Datadog.Failure) -> Datadog.DeviceDetails
        }
    }
}

extension DatadogContracts3.V2.Eudm.Devices: HTTP.Interface {}

extension DatadogContracts3.V2.Eudm.Devices.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/eudm/devices"
        HTTP.Query.form(DatadogContracts3.V2.Eudm.Devices.Request.ListQuery.self)
    }
}

extension DatadogContracts3.V2.Eudm.Devices.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/eudm/devices"
        \.deviceId
    }
}

extension DatadogContracts3.V2.Eudm.Devices {
    public enum Request {}
}

extension DatadogContracts3.V2.Eudm.Devices.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var bssid: [String]?
        @Named("page[limit]")
        public var pageLimit: Int64?
        @Named("page[cursor]")
        public var pageCursor: String?

        public init(bssid: [String]? = nil, pageLimit: Int64? = nil, pageCursor: String? = nil) {
            self.bssid = bssid
            self.pageLimit = pageLimit
            self.pageCursor = pageCursor
        }
    }
}
