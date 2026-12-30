public import Datadog_Calls_1
import Datadog_Contracts_11
public import Datadog_Types_22
public import Datadog_Types_24

extension Datadog.Path.V2.IntegrationInterfaces.Twilio {
    public struct Accounts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.IntegrationInterfaces.Twilio {
    public var accounts: Datadog.Path.V2.IntegrationInterfaces.Twilio.Accounts { .init(contract: contract) }
}

extension Datadog.Path.V2.IntegrationInterfaces.Twilio.Accounts {
    public func list() async throws(Datadog.Failure) -> Datadog.TwilioIntegrationAccountsResponse { try await self.contract.v2.integrationInterfaces.twilio.accounts.list() }

    public func create(data: Datadog.TwilioIntegrationAccountCreateData) async throws(Datadog.Failure) -> Datadog.TwilioIntegrationAccountResponse {
        try await self.contract.v2.integrationInterfaces.twilio.accounts.create(DatadogContracts11.V2.IntegrationInterfaces.Twilio.Accounts.Request.Create(data: data))
    }
}
