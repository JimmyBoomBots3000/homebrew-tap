class Portcall < Formula
  desc "Find and stop TCP listeners by port"
  homepage "https://github.com/JimmyBoomBots3000/portcall"
  url "https://raw.githubusercontent.com/JimmyBoomBots3000/portcall/47489a85a2e17090abb9acb7bfb301c34675cbe6/portcall"
  version "1.0.0"
  sha256 "a07a1321e12a43f6c82d327dbc272fc840a50b550da5335c8b1f5bc148af1af0"

  depends_on "lsof"

  resource "_portcall" do
    url "https://raw.githubusercontent.com/JimmyBoomBots3000/portcall/47489a85a2e17090abb9acb7bfb301c34675cbe6/_portcall"
    sha256 "8b31e602a448db5a8d2db2be8540b9dfcd8b0d0f340c23ad0ef219886a394d3d"
  end

  resource "portcall.bash" do
    url "https://raw.githubusercontent.com/JimmyBoomBots3000/portcall/47489a85a2e17090abb9acb7bfb301c34675cbe6/portcall.bash"
    sha256 "a203e67f5e95e550b31cb7f226b4837cb7486609da3b1cd1ab02dbf4e0c2566d"
  end

  resource "portcall.fish" do
    url "https://raw.githubusercontent.com/JimmyBoomBots3000/portcall/47489a85a2e17090abb9acb7bfb301c34675cbe6/portcall.fish"
    sha256 "9219d77cf9f0f01e3b7cf704499c9ca6ca5db96d6769d6f01eebf68a3a15a77d"
  end

  def install
    bin.install "portcall"
    resource("_portcall").stage { zsh_completion.install "_portcall" }
    resource("portcall.bash").stage { bash_completion.install "portcall.bash" => "portcall" }
    resource("portcall.fish").stage { fish_completion.install "portcall.fish" }
  end

  test do
    assert_match "portcall 1.0.0", shell_output("#{bin}/portcall --version")
    assert_match "Usage:", shell_output("#{bin}/portcall --help")
    assert_match "port must be", shell_output("#{bin}/portcall who 0 2>&1", 2)
  end
end
