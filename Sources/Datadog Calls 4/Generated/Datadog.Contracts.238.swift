public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_19
public import Datadog_Types_22
public import Datadog_Types_23
public import Datadog_Types_7

extension Datadog.Path.V2.SecurityMonitoring {
    public struct Rule: Sendable {
        package let contract: DatadogContracts.API
        package let ruleId: String
    }
}

extension Datadog.Path.V2.SecurityMonitoring {
    public func rule(_ ruleId: String) -> Datadog.Path.V2.SecurityMonitoring.Rule { .init(contract: contract, ruleId: ruleId) }
}

extension Datadog.Path.V2.SecurityMonitoring.Rule {
    public func get() async throws(Datadog.Failure) -> Datadog.SecurityMonitoringRuleResponse { try await self.contract.v2.securityMonitoring.rules.get(ruleId: self.ruleId) }

    public func update(
        calculatedFields: [Datadog.CalculatedField]? = nil,
        cases: [Datadog.SecurityMonitoringRuleCase]? = nil,
        complianceSignalOptions: Datadog.CloudConfigurationRuleComplianceSignalOptions? = nil,
        customMessage: String? = nil,
        customName: String? = nil,
        filters: [Datadog.SecurityMonitoringFilter]? = nil,
        groupSignalsBy: [String]? = nil,
        hasExtendedTitle: Bool? = nil,
        isEnabled: Bool? = nil,
        message: String? = nil,
        name: String? = nil,
        options: Datadog.SecurityMonitoringRuleOptions? = nil,
        queries: [Datadog.SecurityMonitoringRuleQuery]? = nil,
        referenceTables: [Datadog.SecurityMonitoringReferenceTable]? = nil,
        schedulingOptions: Datadog.SecurityMonitoringSchedulingOptions? = nil,
        tags: [String]? = nil,
        thirdPartyCases: [Datadog.SecurityMonitoringThirdPartyRuleCase]? = nil,
        version: Int32? = nil
    ) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringRuleResponse {
        try await self.contract.v2.securityMonitoring.rules.update(
            ruleId: self.ruleId,
            DatadogContracts2.V2.SecurityMonitoring.Rules.Request.Update(
                calculatedFields: calculatedFields,
                cases: cases,
                complianceSignalOptions: complianceSignalOptions,
                customMessage: customMessage,
                customName: customName,
                filters: filters,
                groupSignalsBy: groupSignalsBy,
                hasExtendedTitle: hasExtendedTitle,
                isEnabled: isEnabled,
                message: message,
                name: name,
                options: options,
                queries: queries,
                referenceTables: referenceTables,
                schedulingOptions: schedulingOptions,
                tags: tags,
                thirdPartyCases: thirdPartyCases,
                version: version
            )
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.securityMonitoring.rules.delete(ruleId: self.ruleId) }

    public func test(
        rule: Datadog.SecurityMonitoringStandardRuleTestPayload? = nil,
        ruleQueryPayloads: [Datadog.SecurityMonitoringRuleQueryPayload]? = nil
    ) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringRuleTestResponse {
        try await self.contract.v2.securityMonitoring.rules.testRuleId(
            ruleId: self.ruleId,
            DatadogContracts2.V2.SecurityMonitoring.Rules.Request.TestRuleId(rule: rule, ruleQueryPayloads: ruleQueryPayloads)
        )
    }
}
