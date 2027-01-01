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

extension DatadogContracts2.V2.ComplianceFindings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RuleBasedView: RuleBasedView.Interface, Sendable {
        public protocol Interface {
            func get(_ query: DatadogContracts2.V2.ComplianceFindings.RuleBasedView.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.RuleBasedViewResponse
        }
    }
}

extension DatadogContracts2.V2.ComplianceFindings.RuleBasedView: HTTP.Interface {}

extension DatadogContracts2.V2.ComplianceFindings.RuleBasedView.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/compliance_findings/rule_based_view"
        HTTP.Query.form(DatadogContracts2.V2.ComplianceFindings.RuleBasedView.Request.GetQuery.self)
    }
}

extension DatadogContracts2.V2.ComplianceFindings.RuleBasedView {
    public enum Request {}
}

extension DatadogContracts2.V2.ComplianceFindings.RuleBasedView.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var to: Int64
        public var framework: String?
        public var version: String?
        public var queryFindingsWithoutFrameworkVersion: Bool?
        public var includeRulesWithoutFindings: Bool?
        public var isCustom: Bool?
        public var query: String?

        public init(
            to: Int64,
            framework: String? = nil,
            version: String? = nil,
            queryFindingsWithoutFrameworkVersion: Bool? = nil,
            includeRulesWithoutFindings: Bool? = nil,
            isCustom: Bool? = nil,
            query: String? = nil
        ) {
            self.to = to
            self.framework = framework
            self.version = version
            self.queryFindingsWithoutFrameworkVersion = queryFindingsWithoutFrameworkVersion
            self.includeRulesWithoutFindings = includeRulesWithoutFindings
            self.isCustom = isCustom
            self.query = query
        }
    }
}
