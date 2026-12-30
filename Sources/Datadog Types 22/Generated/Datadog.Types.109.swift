public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsPrivateLocationCreationResponse: Hashable, Sendable, JSON.Coded {
        public var config: JSON?
        public var privateLocation: Datadog.SyntheticsPrivateLocation?
        public var resultEncryption: Datadog.SyntheticsPrivateLocationCreationResponseResultEncryption?

        public init(config: JSON? = nil, privateLocation: Datadog.SyntheticsPrivateLocation? = nil, resultEncryption: Datadog.SyntheticsPrivateLocationCreationResponseResultEncryption? = nil) {
            self.config = config
            self.privateLocation = privateLocation
            self.resultEncryption = resultEncryption
        }
    }
}
