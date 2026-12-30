public import Datadog_Calls_1
import Datadog_Contracts_11
public import Datadog_Types_22
public import Datadog_Types_24

extension Datadog.Path.V2.IntegrationInterfaces.Twilio {
    public struct Account: Sendable {
        package let contract: DatadogContracts.API
        package let accountId: String
    }
}

extension Datadog.Path.V2.IntegrationInterfaces.Twilio {
    public func account(_ accountId: String) -> Datadog.Path.V2.IntegrationInterfaces.Twilio.Account { .init(contract: contract, accountId: accountId) }
}

extension Datadog.Path.V2.IntegrationInterfaces.Twilio.Account {
    public func get() async throws(Datadog.Failure) -> Datadog.TwilioIntegrationAccountResponse { try await self.contract.v2.integrationInterfaces.twilio.accounts.get(accountId: self.accountId) }

    public func update(data: Datadog.TwilioIntegrationAccountUpdateData) async throws(Datadog.Failure) -> Datadog.TwilioIntegrationAccountResponse {
        try await self.contract.v2.integrationInterfaces.twilio.accounts.update(accountId: self.accountId, DatadogContracts11.V2.IntegrationInterfaces.Twilio.Accounts.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.integrationInterfaces.twilio.accounts.delete(accountId: self.accountId) }
}
