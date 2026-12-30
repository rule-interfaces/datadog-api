import Coder_Macros
public import Datadog_Types
public import Datadog_Types_8
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts20.V2.Synthetics.Tests.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MultipartUploadComplete: MultipartUploadComplete.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(publicId: String, _ request: DatadogContracts20.V2.Synthetics.Tests.Files.MultipartUploadComplete.RequestValues.CallAsFunction) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts20.V2.Synthetics.Tests.Files.MultipartUploadComplete: HTTP.Interface {}

extension DatadogContracts20.V2.Synthetics.Tests.Files.MultipartUploadComplete.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/synthetics/tests"
        \.publicId
        "files/multipart-upload-complete"
        HTTP.Body.json(DatadogContracts20.V2.Synthetics.Tests.Files.MultipartUploadComplete.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts20.V2.Synthetics.Tests.Files.MultipartUploadComplete {
    public enum RequestValues {}
}

extension DatadogContracts20.V2.Synthetics.Tests.Files.MultipartUploadComplete.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var parts: [Datadog.SyntheticsTestFileCompleteMultipartUploadPart]
        @Named("uploadId")
        public var uploadId: String

        public init(key: String, parts: [Datadog.SyntheticsTestFileCompleteMultipartUploadPart], uploadId: String) {
            self.key = key
            self.parts = parts
            self.uploadId = uploadId
        }
    }
}
