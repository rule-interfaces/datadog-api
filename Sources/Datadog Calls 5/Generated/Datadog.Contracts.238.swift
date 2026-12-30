public import Coder
public import Datadog_Calls_1
public import IETF_RFC_9562

extension Datadog.Path.V2.FeatureFlag {
    public struct Environments: Sendable {
        package let contract: DatadogContracts.API
        package let featureFlagId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.FeatureFlag {
    public var environments: Datadog.Path.V2.FeatureFlag.Environments { .init(contract: contract, featureFlagId: featureFlagId) }
}
