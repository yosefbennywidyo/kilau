# K-071: a nil salt in OpenSSL::PKCS5.pbkdf2_hmac or OpenSSL::KDF.hkdf raises TypeError in CRuby; Spinel raises NoMethodError
require "openssl"
def pb(salt) = OpenSSL::PKCS5.pbkdf2_hmac("p", salt, 1, 32, "SHA256")
def hk(salt) = OpenSSL::KDF.hkdf("i", salt: salt, info: "n", length: 32, hash: "SHA256")
def try(label)
  r = begin
    yield.bytesize
  rescue => e
    e.class
  end
  puts "#{label}: #{r}"
end
try("pbkdf2 string salt") { pb("s") }
try("pbkdf2 nil salt") { pb(nil) }
try("hkdf string salt") { hk("s") }
try("hkdf nil salt") { hk(nil) }
