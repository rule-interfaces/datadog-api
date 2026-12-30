public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceEmployee: Hashable, Sendable, JSON.Coded {
        public var city: String?
        public var country: String?
        public var department: String?
        public var email: String?
        public var name: String?
        public var office: String?
        public var team: String?

        public init(city: String? = nil, country: String? = nil, department: String? = nil, email: String? = nil, name: String? = nil, office: String? = nil, team: String? = nil) {
            self.city = city
            self.country = country
            self.department = department
            self.email = email
            self.name = name
            self.office = office
            self.team = team
        }
    }
}
