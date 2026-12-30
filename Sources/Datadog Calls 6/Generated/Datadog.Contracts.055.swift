public import Coder
public import Datadog_Calls_1
public import IETF_RFC_9562

extension Datadog.Path.V2.Page.Degradation {
    public struct Updates: Sendable {
        package let contract: DatadogContracts.API
        package let pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let degradationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Page.Degradation {
    public var updates: Datadog.Path.V2.Page.Degradation.Updates { .init(contract: contract, pageId: pageId, degradationId: degradationId) }
}
