import NIST_SP_800
import Testing

extension NIST.SP.`800` {
    @Suite
    struct Namespace {
        @Test
        func exists() {
            #expect(NIST.SP.`800`.self == NIST.SP.`800`.self)
        }

        @Test
        func `importing NIST SP 800 also imports NIST SP`() {
            #expect(NIST.SP.self == NIST.SP.self)
        }
    }
}
