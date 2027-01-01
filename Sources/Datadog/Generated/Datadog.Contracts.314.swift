public import Datadog_Calls_1
public import Datadog_Contracts_14
public import Datadog_Types_19
public import Datadog_Types_23
public import Datadog_Types_24
public import Datadog_Types_8

extension Datadog.Path.V1.Synthetics.Tests.Browser {
    public struct Item: Sendable {
        package let contract: DatadogContracts.API
        package let publicId: String
    }
}

extension Datadog.Path.V1.Synthetics.Tests.Browser {
    public func callAsFunction(_ publicId: String) -> Datadog.Path.V1.Synthetics.Tests.Browser.Item { .init(contract: contract, publicId: publicId) }
}

extension Datadog.Path.V1.Synthetics.Tests.Browser.Item {
    public func get() async throws(Datadog.Failure) -> Datadog.SyntheticsBrowserTest { try await self.contract.v1.synthetics.tests.browser.get(publicId: self.publicId) }

    public func replace(
        config: Datadog.SyntheticsBrowserTestConfig,
        locations: [String],
        message: String,
        name: String,
        options: Datadog.V1SyntheticsTestOptions,
        monitorId: Int64? = nil,
        publicId: String? = nil,
        status: DatadogContracts14.V1.Synthetics.Tests.Browser.Request.Replace.Status? = nil,
        steps: [Datadog.SyntheticsStep]? = nil,
        tags: [String]? = nil
    ) async throws(Datadog.Failure) -> Datadog.SyntheticsBrowserTest {
        try await self.contract.v1.synthetics.tests.browser.replace(
            publicId: self.publicId,
            DatadogContracts14.V1.Synthetics.Tests.Browser.Request.Replace(
                config: config,
                locations: locations,
                message: message,
                name: name,
                options: options,
                monitorId: monitorId,
                publicId: publicId,
                status: status,
                steps: steps,
                tags: tags
            )
        )
    }
}
