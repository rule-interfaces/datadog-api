public import Datadog_Calls_1
public import Datadog_Contracts_14
public import Datadog_Types_15
public import Datadog_Types_19
public import Datadog_Types_23
public import Datadog_Types_24

extension Datadog.Path.V1.Synthetics.Tests {
    public struct Mobile: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Synthetics.Tests {
    public var mobile: Datadog.Path.V1.Synthetics.Tests.Mobile { .init(contract: contract) }
}

extension Datadog.Path.V1.Synthetics.Tests.Mobile {
    public func create(
        config: Datadog.SyntheticsMobileTestConfig,
        message: String,
        name: String,
        options: Datadog.SyntheticsMobileTestOptions,
        deviceIds: [String]? = nil,
        monitorId: Int64? = nil,
        publicId: String? = nil,
        status: DatadogContracts14.V1.Synthetics.Tests.Mobile.Request.Create.Status? = nil,
        steps: [Datadog.SyntheticsMobileStep]? = nil,
        tags: [String]? = nil
    ) async throws(Datadog.Failure) -> Datadog.SyntheticsMobileTest {
        try await self.contract.v1.synthetics.tests.mobile.create(
            DatadogContracts14.V1.Synthetics.Tests.Mobile.Request.Create(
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
