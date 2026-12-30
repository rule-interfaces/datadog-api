public import Datadog_Calls_1
public import Datadog_Contracts_23
public import Datadog_Types_15
public import Datadog_Types_19
public import Datadog_Types_23
public import Datadog_Types_24

extension Datadog.Path.V1.Synthetics.Tests.Mobile {
    public struct Item: Sendable {
        package let contract: DatadogContracts.API
        package let publicId: String
    }
}

extension Datadog.Path.V1.Synthetics.Tests.Mobile {
    public func callAsFunction(_ publicId: String) -> Datadog.Path.V1.Synthetics.Tests.Mobile.Item { .init(contract: contract, publicId: publicId) }
}

extension Datadog.Path.V1.Synthetics.Tests.Mobile.Item {
    public func get() async throws(Datadog.Failure) -> Datadog.SyntheticsMobileTest { try await self.contract.v1.synthetics.tests.mobile.get(publicId: self.publicId) }

    public func replace(
        config: Datadog.SyntheticsMobileTestConfig,
        message: String,
        name: String,
        options: Datadog.SyntheticsMobileTestOptions,
        deviceIds: [String]? = nil,
        monitorId: Int64? = nil,
        publicId: String? = nil,
        status: DatadogContracts23.V1.Synthetics.Tests.Mobile.Request.Replace.Status? = nil,
        steps: [Datadog.SyntheticsMobileStep]? = nil,
        tags: [String]? = nil
    ) async throws(Datadog.Failure) -> Datadog.SyntheticsMobileTest {
        try await self.contract.v1.synthetics.tests.mobile.replace(
            publicId: self.publicId,
            DatadogContracts23.V1.Synthetics.Tests.Mobile.Request.Replace(
                config: config,
                message: message,
                name: name,
                options: options,
                deviceIds: deviceIds,
                monitorId: monitorId,
                publicId: publicId,
                status: status,
                steps: steps,
                tags: tags
            )
        )
    }
}
