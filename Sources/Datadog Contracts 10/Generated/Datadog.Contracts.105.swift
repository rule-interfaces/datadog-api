import Coder_Macros
public import Datadog_Types
public import Datadog_Types_19
public import Datadog_Types_6
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts10.V2.Security.ThreatIntel {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stix: Stix.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: DatadogContracts10.V2.Security.ThreatIntel.Stix.Request.CreateHeaders,
                _ request: DatadogContracts10.V2.Security.ThreatIntel.Stix.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.STIXIngestResponse
        }
    }
}

extension DatadogContracts10.V2.Security.ThreatIntel.Stix: HTTP.Interface {}

extension DatadogContracts10.V2.Security.ThreatIntel.Stix.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security/threat-intel/stix"
        HTTP.Header.record(DatadogContracts10.V2.Security.ThreatIntel.Stix.Request.CreateHeaders.self)
        HTTP.Body.json(DatadogContracts10.V2.Security.ThreatIntel.Stix.Request.Create.self)
    }
}

extension DatadogContracts10.V2.Security.ThreatIntel.Stix {
    public enum Request {}
}

extension DatadogContracts10.V2.Security.ThreatIntel.Stix.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var tiVendor: String
        public var contentEncoding: String?

        public init(tiVendor: String, contentEncoding: String? = nil) {
            self.tiVendor = tiVendor
            self.contentEncoding = contentEncoding
        }
    }
}

extension DatadogContracts10.V2.Security.ThreatIntel.Stix.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var objects: [Datadog.STIXObject]
        public let type: DatadogContracts10.V2.Security.ThreatIntel.Stix.Request.Create.TypeValue
        public var specVersion: String?
        @Rest
        public var additional: [String: JSON]

        public init(id: String, objects: [Datadog.STIXObject], specVersion: String? = nil, additional: [String: JSON] = [:]) {
            self.id = id
            self.objects = objects
            self.specVersion = specVersion
            self.additional = additional
            self.type = .bundle
        }

        private init(id: String, objects: [Datadog.STIXObject], type: DatadogContracts10.V2.Security.ThreatIntel.Stix.Request.Create.TypeValue, specVersion: String?, additional: [String: JSON]) {
            self.id = id
            self.objects = objects
            self.type = type
            self.specVersion = specVersion
            self.additional = additional
        }
    }
}

extension DatadogContracts10.V2.Security.ThreatIntel.Stix.Request.CreateHeaders {
    public static var names: [String] { ["ti_vendor", "Content-Encoding"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(tiVendor: values.tiVendor, contentEncoding: values.contentEncoding)
    }

    public var values: Values { .init(tiVendor: tiVendor, contentEncoding: contentEncoding) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DatadogContracts10.V2.Security.ThreatIntel.Stix.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        public var tiVendor: String
        @Named("Content-Encoding")
        public var contentEncoding: String?

        public init(tiVendor: String, contentEncoding: String? = nil) {
            self.tiVendor = tiVendor
            self.contentEncoding = contentEncoding
        }
    }
}

extension DatadogContracts10.V2.Security.ThreatIntel.Stix.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension DatadogContracts10.V2.Security.ThreatIntel.Stix.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bundle
    }
}
