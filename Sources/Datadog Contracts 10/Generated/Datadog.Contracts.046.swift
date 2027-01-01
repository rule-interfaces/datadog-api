public import Datadog_Types
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface

extension DatadogContracts10.V2.SamlConfigurations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IdpMetadata: IdpMetadata.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts10.V2.SamlConfigurations.IdpMetadata.Request.Create) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts10.V2.SamlConfigurations.IdpMetadata: HTTP.Interface {}

extension DatadogContracts10.V2.SamlConfigurations.IdpMetadata.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/saml_configurations/idp_metadata"
        HTTP.Body.multipart(DatadogContracts10.V2.SamlConfigurations.IdpMetadata.Request.Create.self)
    }
}

extension DatadogContracts10.V2.SamlConfigurations.IdpMetadata {
    public enum Request {}
}

extension DatadogContracts10.V2.SamlConfigurations.IdpMetadata.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var idpFile: HTTP.Body.Multipart.File?

        public init(idpFile: HTTP.Body.Multipart.File? = nil) {
            self.idpFile = idpFile
        }
    }
}

extension DatadogContracts10.V2.SamlConfigurations.IdpMetadata.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(idpFile: files["idp_file"]?.first)
    }

    public var values: Values { .init() }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["idp_file"] = idpFile.map { [$0] }
        return parts
    }
}

extension DatadogContracts10.V2.SamlConfigurations.IdpMetadata.Request.Create {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {

        public init() {
        }
    }
}
