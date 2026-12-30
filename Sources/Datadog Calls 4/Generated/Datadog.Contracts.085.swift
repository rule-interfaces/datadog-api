public import Datadog_Calls_1
import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_14
public import Datadog_Types_22

extension Datadog.Path.V2.Security.CodeSecurity.IacCustomRules {
    public struct Validate: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security.CodeSecurity.IacCustomRules {
    public var validate: Datadog.Path.V2.Security.CodeSecurity.IacCustomRules.Validate { .init(contract: contract) }
}

extension Datadog.Path.V2.Security.CodeSecurity.IacCustomRules.Validate {
    public func callAsFunction(data: Datadog.SecurityIaCCustomRuleValidationRequestData) async throws(Datadog.Failure) -> Datadog.SecurityIaCCustomRuleValidationResponse {
        try await self.contract.v2.security.codeSecurity.iacCustomRules.validate(DatadogContracts1.V2.Security.CodeSecurity.IacCustomRules.Validate.RequestValues.CallAsFunction(data: data))
    }
}
