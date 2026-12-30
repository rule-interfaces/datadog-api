public import Datadog_Types
public import Datadog_Types_22
public import Datadog_Types_24
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts17.V2.RemoteConfig.Products.Cws {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AgentRules: AgentRules.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts17.V2.RemoteConfig.Products.Cws.AgentRules.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.CloudWorkloadSecurityAgentRulesListResponse
            func create(_ request: DatadogContracts17.V2.RemoteConfig.Products.Cws.AgentRules.Request.Create) async throws(Datadog.Failure) -> Datadog.CloudWorkloadSecurityAgentRuleResponse
            func get(
                agentRuleId: String,
                _ query: DatadogContracts17.V2.RemoteConfig.Products.Cws.AgentRules.Request.GetQuery
            ) async throws(Datadog.Failure) -> Datadog.CloudWorkloadSecurityAgentRuleResponse
            func update(
                agentRuleId: String,
                _ query: DatadogContracts17.V2.RemoteConfig.Products.Cws.AgentRules.Request.UpdateQuery,
                _ request: DatadogContracts17.V2.RemoteConfig.Products.Cws.AgentRules.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.CloudWorkloadSecurityAgentRuleResponse
            func delete(agentRuleId: String, _ query: DatadogContracts17.V2.RemoteConfig.Products.Cws.AgentRules.Request.DeleteQuery) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Cws.AgentRules: HTTP.Interface {}

extension DatadogContracts17.V2.RemoteConfig.Products.Cws.AgentRules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/remote_config/products/cws/agent_rules"
        HTTP.Query.form(DatadogContracts17.V2.RemoteConfig.Products.Cws.AgentRules.Request.ListQuery.self)
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Cws.AgentRules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/remote_config/products/cws/agent_rules"
        HTTP.Body.json(DatadogContracts17.V2.RemoteConfig.Products.Cws.AgentRules.Request.Create.self)
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Cws.AgentRules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/remote_config/products/cws/agent_rules"
        \.agentRuleId
        HTTP.Query.form(DatadogContracts17.V2.RemoteConfig.Products.Cws.AgentRules.Request.GetQuery.self)
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Cws.AgentRules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/remote_config/products/cws/agent_rules"
        \.agentRuleId
        HTTP.Query.form(DatadogContracts17.V2.RemoteConfig.Products.Cws.AgentRules.Request.UpdateQuery.self)
        HTTP.Body.json(DatadogContracts17.V2.RemoteConfig.Products.Cws.AgentRules.Request.Update.self)
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Cws.AgentRules.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/remote_config/products/cws/agent_rules"
        \.agentRuleId
        HTTP.Query.form(DatadogContracts17.V2.RemoteConfig.Products.Cws.AgentRules.Request.DeleteQuery.self)
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Cws.AgentRules {
    public enum Request {}
}

extension DatadogContracts17.V2.RemoteConfig.Products.Cws.AgentRules.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var policyId: String?

        public init(policyId: String? = nil) {
            self.policyId = policyId
        }
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Cws.AgentRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CloudWorkloadSecurityAgentRuleCreateData

        public init(data: Datadog.CloudWorkloadSecurityAgentRuleCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Cws.AgentRules.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var policyId: String?

        public init(policyId: String? = nil) {
            self.policyId = policyId
        }
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Cws.AgentRules.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form::Form.Coded {
        public var policyId: String?

        public init(policyId: String? = nil) {
            self.policyId = policyId
        }
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Cws.AgentRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CloudWorkloadSecurityAgentRuleUpdateData

        public init(data: Datadog.CloudWorkloadSecurityAgentRuleUpdateData) {
            self.data = data
        }
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Cws.AgentRules.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form::Form.Coded {
        public var policyId: String?

        public init(policyId: String? = nil) {
            self.policyId = policyId
        }
    }
}
