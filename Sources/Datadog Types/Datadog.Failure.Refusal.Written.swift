import JSON
import JSON_Macros

extension Datadog.Failure.Refusal {
    @Coded
    struct Written: JSON.Coded {
        var errors: [Datadog.Failure.Explanation]
    }
}
