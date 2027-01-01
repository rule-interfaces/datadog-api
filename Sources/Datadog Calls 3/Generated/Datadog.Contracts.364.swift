public import Datadog_Calls_1
import Datadog_Contracts_12

extension Datadog.Path.V2.Synthetics.Test.Files {
    public struct MultipartUploadAbort: Sendable {
        package let contract: DatadogContracts.API
        package let publicId: String
    }
}

extension Datadog.Path.V2.Synthetics.Test.Files {
    public var multipartUploadAbort: Datadog.Path.V2.Synthetics.Test.Files.MultipartUploadAbort { .init(contract: contract, publicId: publicId) }
}

extension Datadog.Path.V2.Synthetics.Test.Files.MultipartUploadAbort {
    public func callAsFunction(key: String, uploadId: String) async throws(Datadog.Failure) {
        try await self.contract.v2.synthetics.tests.files.multipartUploadAbort(
            publicId: self.publicId,
            DatadogContracts12.V2.Synthetics.Tests.Files.MultipartUploadAbort.RequestValues.CallAsFunction(key: key, uploadId: uploadId)
        )
    }
}
