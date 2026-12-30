public import Datadog_Calls_1
public import Datadog_Contracts_23
public import Datadog_Types_19

extension Datadog.Path.V1.Synthetics.Tests {
    public struct Api: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Synthetics.Tests {
    public var api: Datadog.Path.V1.Synthetics.Tests.Api { .init(contract: contract) }
}

extension Datadog.Path.V1.Synthetics.Tests.Api {
    public func create(
        config: Datadog.SyntheticsAPITestConfig,
        locations: [String],
        message: String,
        name: String,
        options: Datadog.V1SyntheticsTestOptions,
        monitorId: Int64? = nil,
        publicId: String? = nil,
        status: DatadogContracts23.V1.Synthetics.Tests.Api.Request.Create.Status? = nil,
        subtype: DatadogContracts23.V1.Synthetics.Tests.Api.Request.Create.Subtype? = nil,
        tags: [String]? = nil
    ) async throws(Datadog.Failure) -> Datadog.SyntheticsAPITest {
        try await self.contract.v1.synthetics.tests.api.create(
            DatadogContracts23.V1.Synthetics.Tests.Api.Request.Create(
                config: config,
                locations: locations,
                message: message,
                name: name,
                options: options,
                monitorId: monitorId,
                publicId: publicId,
                status: status,
                subtype: subtype,
                tags: tags
            )
        )
    }
}
