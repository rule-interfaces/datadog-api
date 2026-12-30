public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_14
public import IETF_RFC_9562

extension Datadog.Path.V2.Integration.Slack {
    public struct UserBindings: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration.Slack {
    public var userBindings: Datadog.Path.V2.Integration.Slack.UserBindings { .init(contract: contract) }
}

extension Datadog.Path.V2.Integration.Slack.UserBindings {
    public func list(userUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.SlackUserBindingsResponse {
        try await self.contract.v2.integration.slack.userBindings.list(DatadogContracts12.V2.Integration.Slack.UserBindings.Request.ListQuery(userUuid: userUuid))
    }
}
