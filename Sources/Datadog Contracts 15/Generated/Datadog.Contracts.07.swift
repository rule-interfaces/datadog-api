public import Coder
public import Datadog_Types
public import Datadog_Types_24
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339

extension DatadogContracts15.V1.Usage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summary: Summary.Interface, Sendable {
        public protocol Interface {
            func get(_ query: DatadogContracts15.V1.Usage.Summary.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.UsageSummaryResponse
        }
    }
}

extension DatadogContracts15.V1.Usage.Summary: HTTP.Interface {}

extension DatadogContracts15.V1.Usage.Summary.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/usage/summary"
        HTTP.Query.form(DatadogContracts15.V1.Usage.Summary.Request.GetQuery.self)
    }
}

extension DatadogContracts15.V1.Usage.Summary {
    public enum Request {}
}

extension DatadogContracts15.V1.Usage.Summary.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var startMonth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var endMonth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var includeOrgDetails: Bool?
        public var includeConnectedAccounts: Bool?

        public init(
            startMonth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            endMonth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            includeOrgDetails: Bool? = nil,
            includeConnectedAccounts: Bool? = nil
        ) {
            self.startMonth = startMonth
            self.endMonth = endMonth
            self.includeOrgDetails = includeOrgDetails
            self.includeConnectedAccounts = includeConnectedAccounts
        }
    }
}
