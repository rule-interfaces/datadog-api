public import Coder
public import Datadog_Calls_1
public import IETF_RFC_9562

extension Datadog.Path.V2.Page {
    public struct AccessPolicies: Sendable {
        package let contract: DatadogContracts.API
        package let pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Page {
    public var accessPolicies: Datadog.Path.V2.Page.AccessPolicies { .init(contract: contract, pageId: pageId) }
}
