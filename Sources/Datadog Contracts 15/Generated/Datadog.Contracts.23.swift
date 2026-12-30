import Coder_Macros
public import Datadog_Types
public import Datadog_Types_17
public import Datadog_Types_21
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
    public struct Devices: Devices.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts15.V2.Ndm.Devices.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ListDevicesResponse
            func get(deviceId: String) async throws(Datadog.Failure) -> Datadog.GetDeviceResponse
        }
    }
}

extension DatadogContracts15.V2.Ndm.Devices: HTTP.Interface {}

extension DatadogContracts15.V2.Ndm.Devices.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/ndm/devices"
        HTTP.Query.form(DatadogContracts15.V2.Ndm.Devices.Request.ListQuery.self)
    }
}

extension DatadogContracts15.V2.Ndm.Devices.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/ndm/devices"
        \.deviceId
    }
}

extension DatadogContracts15.V2.Ndm.Devices {
    public enum Request {}
}

extension DatadogContracts15.V2.Ndm.Devices.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[number]")
        public var pageNumber: Int64?
        public var sort: String?
        @Named("filter[tag]")
        public var filterTag: String?

        public init(pageSize: Int64? = nil, pageNumber: Int64? = nil, sort: String? = nil, filterTag: String? = nil) {
            self.pageSize = pageSize
            self.pageNumber = pageNumber
            self.sort = sort
            self.filterTag = filterTag
        }
    }
}
