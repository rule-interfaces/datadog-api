public import Datadog_Calls_1
public import Datadog_Contracts_14
public import Datadog_Types_19

extension Datadog.Path.V1.Synthetics.Tests.Api {
    public struct Item: Sendable {
        package let contract: DatadogContracts.API
        package let publicId: String
    }
}

extension Datadog.Path.V1.Synthetics.Tests.Api {
    public func callAsFunction(_ publicId: String) -> Datadog.Path.V1.Synthetics.Tests.Api.Item { .init(contract: contract, publicId: publicId) }
}

extension Datadog.Path.V1.Synthetics.Tests.Api.Item {
    public func get() async throws(Datadog.Failure) -> Datadog.SyntheticsAPITest { try await self.contract.v1.synthetics.tests.api.get(publicId: self.publicId) }

    public func replace(
        config: Datadog.SyntheticsAPITestConfig,
        locations: [String],
        message: String,
        name: String,
        options: Datadog.V1SyntheticsTestOptions,
        monitorId: Int64? = nil,
        publicId: String? = nil,
        status: DatadogContracts14.V1.Synthetics.Tests.Api.Request.Replace.Status? = nil,
        subtype: DatadogContracts14.V1.Synthetics.Tests.Api.Request.Replace.Subtype? = nil,
        tags: [String]? = nil
    ) async throws(Datadog.Failure) -> Datadog.SyntheticsAPITest {
        try await self.contract.v1.synthetics.tests.api.replace(
            publicId: self.publicId,
            DatadogContracts14.V1.Synthetics.Tests.Api.Request.Replace(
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
