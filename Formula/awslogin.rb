class Awslogin < Formula
  desc "AWS Connection Manager"
  homepage "https://github.com/faustobranco/awslogin"
  url "https://github.com/faustobranco/awslogin/archive/refs/tags/v1.0.1.tar.gz"
  sha256 "ac210e63750a9ed19c22b857a8833e22ec65fbdd1f450e18cbedecf943868522"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", "-o", bin/"awslogin", "."
  end  


  test do
    system "#{bin}/awslogin", "--version"
  end
end