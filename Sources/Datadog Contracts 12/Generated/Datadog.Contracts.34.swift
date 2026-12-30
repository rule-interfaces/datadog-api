import Coder_Macros
public import Datadog_Types
public import Datadog_Types_22
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts12.V2.Integration.Oci {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Products: Products.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts12.V2.Integration.Oci.Products.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.TenancyProductsList
        }
    }
}

extension DatadogContracts12.V2.Integration.Oci.Products: HTTP.Interface {}

extension DatadogContracts12.V2.Integration.Oci.Products.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration/oci/products"
        HTTP.Query.form(DatadogContracts12.V2.Integration.Oci.Products.Request.ListQuery.self)
    }
}

extension DatadogContracts12.V2.Integration.Oci.Products {
    public enum Request {}
}

extension DatadogContracts12.V2.Integration.Oci.Products.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("productKeys")
        public var productKeys: String

        public init(productKeys: String) {
            self.productKeys = productKeys
        }
    }
}
