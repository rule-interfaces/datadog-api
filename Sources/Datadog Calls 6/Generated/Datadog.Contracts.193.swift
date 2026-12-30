public import Datadog_Calls_1
public import Datadog_Contracts_23
public import Datadog_Types_19
public import Datadog_Types_23
public import Datadog_Types_24
public import Datadog_Types_8

extension Datadog.Path.V1.Synthetics.Tests {
    public struct Browser: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Synthetics.Tests {
    public var browser: Datadog.Path.V1.Synthetics.Tests.Browser { .init(contract: contract) }
}

extension Datadog.Path.V1.Synthetics.Tests.Browser {
    public func create(
        config: Datadog.SyntheticsBrowserTestConfig,
        locations: [String],
        message: String,
        name: String,
        options: Datadog.V1SyntheticsTestOptions,
        monitorId: Int64? = nil,
        publicId: String? = nil,
        status: DatadogContracts23.V1.Synthetics.Tests.Browser.Request.Create.Status? = nil,
        steps: [Datadog.SyntheticsStep]? = nil,
        tags: [String]? = nil
    ) async throws(Datadog.Failure) -> Datadog.SyntheticsBrowserTest {
        try await self.contract.v1.synthetics.tests.browser.create(
            DatadogContracts23.V1.Synthetics.Tests.Browser.Request.Create(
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
