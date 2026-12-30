public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts20.V2.Synthetics.Tests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Files: Files.Interface, Sendable {
        public protocol Interface {
            var download: DatadogContracts20.V2.Synthetics.Tests.Files.Download { get }
            var multipartPresignedUrls: DatadogContracts20.V2.Synthetics.Tests.Files.MultipartPresignedUrls { get }
            var multipartUploadAbort: DatadogContracts20.V2.Synthetics.Tests.Files.MultipartUploadAbort { get }
            var multipartUploadComplete: DatadogContracts20.V2.Synthetics.Tests.Files.MultipartUploadComplete { get }
        }
    }
}

extension DatadogContracts20.V2.Synthetics.Tests.Files: HTTP.Interface {}
