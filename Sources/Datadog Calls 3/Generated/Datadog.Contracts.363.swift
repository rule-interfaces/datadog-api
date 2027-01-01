public import Datadog_Calls_1
public import Datadog_Contracts_12
public import Datadog_Types_15
public import Datadog_Types_8

extension Datadog.Path.V2.Synthetics.Test.Files {
    public struct MultipartPresignedUrls: Sendable {
        package let contract: DatadogContracts.API
        package let publicId: String
    }
}

extension Datadog.Path.V2.Synthetics.Test.Files {
    public var multipartPresignedUrls: Datadog.Path.V2.Synthetics.Test.Files.MultipartPresignedUrls { .init(contract: contract, publicId: publicId) }
}

extension Datadog.Path.V2.Synthetics.Test.Files.MultipartPresignedUrls {
    public func create(
        bucketKeyPrefix: DatadogContracts12.V2.Synthetics.Tests.Files.MultipartPresignedUrls.Request.Create.BucketKeyPrefix,
        parts: [Datadog.SyntheticsTestFileMultipartPresignedUrlsPart]
    ) async throws(Datadog.Failure) -> Datadog.SyntheticsTestFileMultipartPresignedUrlsResponse {
        try await self.contract.v2.synthetics.tests.files.multipartPresignedUrls.create(
            publicId: self.publicId,
            DatadogContracts12.V2.Synthetics.Tests.Files.MultipartPresignedUrls.Request.Create(bucketKeyPrefix: bucketKeyPrefix, parts: parts)
        )
    }
}
