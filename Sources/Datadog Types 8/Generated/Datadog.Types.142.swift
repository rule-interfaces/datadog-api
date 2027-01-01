import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsBasicAuthSigv4: Hashable, Sendable, JSON.Coded {
        @Named("accessKey")
        public var accessKey: String
        @Named("secretKey")
        public var secretKey: String
        public let type: Datadog.SyntheticsBasicAuthSigv4.TypeValue
        public var region: String?
        @Named("serviceName")
        public var serviceName: String?
        @Named("sessionToken")
        public var sessionToken: String?

        public init(accessKey: String, secretKey: String, region: String? = nil, serviceName: String? = nil, sessionToken: String? = nil) {
            self.accessKey = accessKey
            self.secretKey = secretKey
            self.region = region
            self.serviceName = serviceName
            self.sessionToken = sessionToken
            self.type = .sigv4
        }

        private init(accessKey: String, secretKey: String, type: Datadog.SyntheticsBasicAuthSigv4.TypeValue, region: String?, serviceName: String?, sessionToken: String?) {
            self.accessKey = accessKey
            self.secretKey = secretKey
            self.type = type
            self.region = region
            self.serviceName = serviceName
            self.sessionToken = sessionToken
        }
    }
}

extension Datadog.SyntheticsBasicAuthSigv4.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SyntheticsBasicAuthSigv4 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sigv4
    }
}
