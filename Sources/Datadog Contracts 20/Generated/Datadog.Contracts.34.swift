import Coder_Macros
public import Datadog_Types
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts20.V2.Synthetics.Tests.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MultipartUploadAbort: MultipartUploadAbort.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(publicId: String, _ request: DatadogContracts20.V2.Synthetics.Tests.Files.MultipartUploadAbort.RequestValues.CallAsFunction) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts20.V2.Synthetics.Tests.Files.MultipartUploadAbort: HTTP.Interface {}

extension DatadogContracts20.V2.Synthetics.Tests.Files.MultipartUploadAbort.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/synthetics/tests"
        \.publicId
        "files/multipart-upload-abort"
        HTTP.Body.json(DatadogContracts20.V2.Synthetics.Tests.Files.MultipartUploadAbort.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts20.V2.Synthetics.Tests.Files.MultipartUploadAbort {
    public enum RequestValues {}
}

extension DatadogContracts20.V2.Synthetics.Tests.Files.MultipartUploadAbort.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var key: String
        @Named("uploadId")
        public var uploadId: String

        public init(key: String, uploadId: String) {
            self.key = key
            self.uploadId = uploadId
        }
    }
}
