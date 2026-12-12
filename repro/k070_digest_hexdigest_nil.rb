# K-070: OpenSSL::Digest.hexdigest("SHA256", nil) raises TypeError in CRuby; Spinel returns the digest of the empty string
require "openssl"
def sum(data) = OpenSSL::Digest.hexdigest("SHA256", data)
def try(label)
  r = begin
    yield
  rescue => e
    e.class
  end
  puts "#{label}: #{r}"
end
try("string data") { sum("x") }
try("nil data through the parameter") { sum(nil) }
