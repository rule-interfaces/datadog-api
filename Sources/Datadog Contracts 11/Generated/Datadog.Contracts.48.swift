import Coder_Macros
public import Datadog_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts11.V2.SecurityMonitoring.Rules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct VersionHistory: VersionHistory.Interface, Sendable {
        public protocol Interface {
            func get(ruleId: String, _ query: DatadogContracts11.V2.SecurityMonitoring.Rules.VersionHistory.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.GetRuleVersionHistoryResponse
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.VersionHistory: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.VersionHistory.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/security_monitoring/rules/proposals/{}")
        "api/v2/security_monitoring/rules"
        \.ruleId
        "version_history"
        HTTP.Query.form(DatadogContracts11.V2.SecurityMonitoring.Rules.VersionHistory.Request.GetQuery.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.VersionHistory {
    public enum Request {}
}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.VersionHistory.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[number]")
        public var pageNumber: Int64?

        public init(pageSize: Int64? = nil, pageNumber: Int64? = nil) {
            self.pageSize = pageSize
            self.pageNumber = pageNumber
        }
    }
}
