import Datadog_Contracts_5
public import Datadog_Types
public import Datadog_Types_20
public import Datadog_Types_22

extension Datadog.Path.V2.Cases.Project {
    public struct Rule: Sendable {
        package let contract: DatadogContracts.API
        package let projectId: String
        package let ruleId: String
    }
}

extension Datadog.Path.V2.Cases.Project {
    public func rule(_ ruleId: String) -> Datadog.Path.V2.Cases.Project.Rule { .init(contract: contract, projectId: projectId, ruleId: ruleId) }
}

extension Datadog.Path.V2.Cases.Project.Rule {
    public func get() async throws(Datadog.Failure) -> Datadog.AutomationRuleResponse { try await self.contract.v2.casesValue.projects.rules.get(projectId: self.projectId, ruleId: self.ruleId) }

    public func replace(data: Datadog.AutomationRuleUpdate) async throws(Datadog.Failure) -> Datadog.AutomationRuleResponse {
        try await self.contract.v2.casesValue.projects.rules.replace(projectId: self.projectId, ruleId: self.ruleId, DatadogContracts5.V2.CasesValue.Projects.Rules.Request.Replace(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.casesValue.projects.rules.delete(projectId: self.projectId, ruleId: self.ruleId) }

    public func disable() async throws(Datadog.Failure) -> Datadog.AutomationRuleResponse {
        try await self.contract.v2.casesValue.projects.rules.disable(projectId: self.projectId, ruleId: self.ruleId)
    }

    public func enable() async throws(Datadog.Failure) -> Datadog.AutomationRuleResponse {
        try await self.contract.v2.casesValue.projects.rules.enable(projectId: self.projectId, ruleId: self.ruleId)
    }
}
