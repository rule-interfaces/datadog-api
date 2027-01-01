public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_8

extension Datadog.Path.V2.Synthetics.Test.Files {
    public struct MultipartUploadComplete: Sendable {
        package let contract: DatadogContracts.API
        package let publicId: String
    }
}

extension Datadog.Path.V2.Synthetics.Test.Files {
    public var multipartUploadComplete: Datadog.Path.V2.Synthetics.Test.Files.MultipartUploadComplete { .init(contract: contract, publicId: publicId) }
}

extension Datadog.Path.V2.Synthetics.Test.Files.MultipartUploadComplete {
    public func callAsFunction(key: String, parts: [Datadog.SyntheticsTestFileCompleteMultipartUploadPart], uploadId: String) async throws(Datadog.Failure) {
        try await self.contract.v2.synthetics.tests.files.multipartUploadComplete(
            publicId: self.publicId,
            DatadogContracts12.V2.Synthetics.Tests.Files.MultipartUploadComplete.RequestValues.CallAsFunction(key: key, parts: parts, uploadId: uploadId)
        )
    }
}
