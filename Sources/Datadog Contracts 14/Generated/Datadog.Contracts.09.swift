public import Datadog_Types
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

extension DatadogContracts14.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Hosts: Hosts.Interface, Sendable {
        public protocol Interface {
            var totals: DatadogContracts14.V1.Hosts.Totals { get }
            func list(_ query: DatadogContracts14.V1.Hosts.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.HostListResponse
        }
    }
}

extension DatadogContracts14.V1.Hosts: HTTP.Interface {}

extension DatadogContracts14.V1.Hosts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/hosts"
        HTTP.Query.form(DatadogContracts14.V1.Hosts.Request.ListQuery.self)
    }
}

extension DatadogContracts14.V1.Hosts {
    public enum Request {}
}

extension DatadogContracts14.V1.Hosts.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var filter: String?
        public var sortField: String?
        public var sortDir: String?
        public var start: Int64?
        public var count: Int64?
        public var from: Int64?
        public var includeMutedHostsData: Bool?
        public var includeHostsMetadata: Bool?

        public init(
            filter: String? = nil,
            sortField: String? = nil,
            sortDir: String? = nil,
            start: Int64? = nil,
            count: Int64? = nil,
            from: Int64? = nil,
            includeMutedHostsData: Bool? = nil,
            includeHostsMetadata: Bool? = nil
        ) {
            self.filter = filter
            self.sortField = sortField
            self.sortDir = sortDir
            self.start = start
            self.count = count
            self.from = from
            self.includeMutedHostsData = includeMutedHostsData
            self.includeHostsMetadata = includeHostsMetadata
        }
    }
}
