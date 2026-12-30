public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_23
public import Datadog_Types_24

extension Datadog.Path.V2.SecurityMonitoring {
    public struct Rules: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring {
    public var rules: Datadog.Path.V2.SecurityMonitoring.Rules { .init(contract: contract) }
}

extension Datadog.Path.V2.SecurityMonitoring.Rules {
    public func list(pageSize: Int64? = nil, pageNumber: Int64? = nil, query: String? = nil, sort: String? = nil) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringListRulesResponse {
        try await self.contract.v2.securityMonitoring.rules.list(DatadogContracts2.V2.SecurityMonitoring.Rules.Request.ListQuery(pageSize: pageSize, pageNumber: pageNumber, query: query, sort: sort))
    }

    public func create(_ request: Datadog.SecurityMonitoringRuleCreatePayload) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringRuleResponse {
        try await self.contract.v2.securityMonitoring.rules.create(request)
    }
}
