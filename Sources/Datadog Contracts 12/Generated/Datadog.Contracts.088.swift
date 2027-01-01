public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts12.V2.Synthetics.Tests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Files: Files.Interface, Sendable {
        public protocol Interface {
            var download: DatadogContracts12.V2.Synthetics.Tests.Files.Download { get }
            var multipartPresignedUrls: DatadogContracts12.V2.Synthetics.Tests.Files.MultipartPresignedUrls { get }
            var multipartUploadAbort: DatadogContracts12.V2.Synthetics.Tests.Files.MultipartUploadAbort { get }
            var multipartUploadComplete: DatadogContracts12.V2.Synthetics.Tests.Files.MultipartUploadComplete { get }
        }
    }
}

extension DatadogContracts12.V2.Synthetics.Tests.Files: HTTP.Interface {}
