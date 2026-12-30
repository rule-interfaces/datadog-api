import Datadog_Contracts_5
public import Datadog_Types
public import Datadog_Types_20
public import Datadog_Types_22

extension Datadog.Path.V2.Cases.Project {
    public struct Rules: Sendable {
        package let contract: DatadogContracts.API
        package let projectId: String
    }
}

extension Datadog.Path.V2.Cases.Project {
    public var rules: Datadog.Path.V2.Cases.Project.Rules { .init(contract: contract, projectId: projectId) }
}

extension Datadog.Path.V2.Cases.Project.Rules {
    public func list() async throws(Datadog.Failure) -> Datadog.AutomationRulesResponse { try await self.contract.v2.casesValue.projects.rules.list(projectId: self.projectId) }

    public func create(data: Datadog.AutomationRuleCreate) async throws(Datadog.Failure) -> Datadog.AutomationRuleResponse {
        try await self.contract.v2.casesValue.projects.rules.create(projectId: self.projectId, DatadogContracts5.V2.CasesValue.Projects.Rules.Request.Create(data: data))
    }
}
