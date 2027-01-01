public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_18
public import Datadog_Types_21
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension DatadogContracts10.V2.Security.Findings.Automation {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MuteRules: MuteRules.Interface, Sendable {
        public protocol Interface {
            var reorder: DatadogContracts10.V2.Security.Findings.Automation.MuteRules.Reorder { get }
            func list(_ query: DatadogContracts10.V2.Security.Findings.Automation.MuteRules.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.MuteRulesResponse
            func create(_ request: DatadogContracts10.V2.Security.Findings.Automation.MuteRules.Request.Create) async throws(Datadog.Failure) -> Datadog.MuteRuleResponse
            func get(ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.MuteRuleResponse
            func replace(
                ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts10.V2.Security.Findings.Automation.MuteRules.Request.Replace
            ) async throws(Datadog.Failure) -> Datadog.MuteRuleResponse
            func delete(ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts10.V2.Security.Findings.Automation.MuteRules: HTTP.Interface {}

extension DatadogContracts10.V2.Security.Findings.Automation.MuteRules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security/findings/automation/mute_rules"
        HTTP.Query.form(DatadogContracts10.V2.Security.Findings.Automation.MuteRules.Request.ListQuery.self)
    }
}

extension DatadogContracts10.V2.Security.Findings.Automation.MuteRules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security/findings/automation/mute_rules"
        HTTP.Body.json(DatadogContracts10.V2.Security.Findings.Automation.MuteRules.Request.Create.self)
    }
}

extension DatadogContracts10.V2.Security.Findings.Automation.MuteRules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security/findings/automation/mute_rules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts10.V2.Security.Findings.Automation.MuteRules.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/security/findings/automation/mute_rules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts10.V2.Security.Findings.Automation.MuteRules.Request.Replace.self)
    }
}

extension DatadogContracts10.V2.Security.Findings.Automation.MuteRules.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/security/findings/automation/mute_rules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts10.V2.Security.Findings.Automation.MuteRules {
    public enum Request {}
}

extension DatadogContracts10.V2.Security.Findings.Automation.MuteRules.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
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

extension DatadogContracts10.V2.Security.Findings.Automation.MuteRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MuteRuleDataCreate

        public init(data: Datadog.MuteRuleDataCreate) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Security.Findings.Automation.MuteRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MuteRuleDataUpdate

        public init(data: Datadog.MuteRuleDataUpdate) {
            self.data = data
        }
    }
}
