public import Coder
public import Datadog_Calls_1
public import IETF_RFC_9562

extension Datadog.Path.V2.Oauth2 {
    public struct Client: Sendable {
        package let contract: DatadogContracts.API
        package let clientUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Oauth2 {
    public func client(_ clientUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Oauth2.Client { .init(contract: contract, clientUuid: clientUuid) }
}
