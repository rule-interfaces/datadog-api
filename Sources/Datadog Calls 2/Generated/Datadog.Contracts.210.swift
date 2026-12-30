public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_12
public import IETF_RFC_9562

extension Datadog.Path.V2.Integration.Jira {
    public struct Account: Sendable {
        package let contract: DatadogContracts.API
        package let accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Integration.Jira {
    public func account(_ accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Integration.Jira.Account { .init(contract: contract, accountId: accountId) }
}

extension Datadog.Path.V2.Integration.Jira.Account {
    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.integration.jira.accounts.delete(accountId: self.accountId) }
}
