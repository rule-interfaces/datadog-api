public import Datadog_Types
public import Datadog_Types_23
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts10.V2.Security.Siem.IocExplorer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Indicator: Indicator.Interface, Sendable {
        public protocol Interface {
            func get(_ query: DatadogContracts10.V2.Security.Siem.IocExplorer.Indicator.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.GetIoCIndicatorResponse
        }
    }
}

extension DatadogContracts10.V2.Security.Siem.IocExplorer.Indicator: HTTP.Interface {}

extension DatadogContracts10.V2.Security.Siem.IocExplorer.Indicator.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security/siem/ioc-explorer/indicator"
        HTTP.Query.form(DatadogContracts10.V2.Security.Siem.IocExplorer.Indicator.Request.GetQuery.self)
    }
}

extension DatadogContracts10.V2.Security.Siem.IocExplorer.Indicator {
    public enum Request {}
}

extension DatadogContracts10.V2.Security.Siem.IocExplorer.Indicator.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var indicator: String
        public var ocsf: Bool?
        public var includeTriageHistory: Bool?
        public var triageHistoryLimit: Int32?
        public var triageHistoryOffset: Int32?

        public init(indicator: String, ocsf: Bool? = nil, includeTriageHistory: Bool? = nil, triageHistoryLimit: Int32? = nil, triageHistoryOffset: Int32? = nil) {
            self.indicator = indicator
            self.ocsf = ocsf
            self.includeTriageHistory = includeTriageHistory
            self.triageHistoryLimit = triageHistoryLimit
            self.triageHistoryOffset = triageHistoryOffset
        }
    }
}
