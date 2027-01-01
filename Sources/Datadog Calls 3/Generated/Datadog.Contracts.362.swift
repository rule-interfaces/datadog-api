public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_8

extension Datadog.Path.V2.Synthetics.Test.Files {
    public struct Download: Sendable {
        package let contract: DatadogContracts.API
        package let publicId: String
    }
}

extension Datadog.Path.V2.Synthetics.Test.Files {
    public var download: Datadog.Path.V2.Synthetics.Test.Files.Download { .init(contract: contract, publicId: publicId) }
}

extension Datadog.Path.V2.Synthetics.Test.Files.Download {
    public func callAsFunction(bucketKey: String) async throws(Datadog.Failure) -> Datadog.SyntheticsTestFileDownloadResponse {
        try await self.contract.v2.synthetics.tests.files.download(publicId: self.publicId, DatadogContracts12.V2.Synthetics.Tests.Files.Download.RequestValues.CallAsFunction(bucketKey: bucketKey))
    }
}
