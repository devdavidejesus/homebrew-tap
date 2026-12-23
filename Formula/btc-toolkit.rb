class BtcToolkit < Formula
  include Language::Python::Virtualenv

  desc "Bitcoin CLI: read OP_RETURN, decode and verify transactions, validate addresses"
  homepage "https://github.com/devdavidejesus/btc-toolkit"
  url "https://files.pythonhosted.org/packages/e0/7c/1d498b38c42ff5e70147dc39a957f6cd2be52de41a19f21e80fd1a5418b3/btc_toolkit-1.9.1.tar.gz"
  sha256 "7cbd297f33920cd38a8e08591b6a7a43def47df685ac870f9686aa5e7a536b51"
  license "MIT"

  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
    # The sdist ships the completion scripts since 1.8.2.
    bash_completion.install "completions/btc-toolkit.bash" => "btc-toolkit"
    zsh_completion.install "completions/btc-toolkit.zsh" => "_btc-toolkit"
    fish_completion.install "completions/btc-toolkit.fish"
  end

  test do
    assert_match "btc-toolkit #{version}", shell_output("#{bin}/btc-toolkit --version")
    assert_match "invalid", shell_output("#{bin}/btc-toolkit opreturn nothex 2>&1", 2).downcase
    # Offline address validation: checksum verified, nothing sent over the network.
    assert_match '"address_type": "P2WPKH"',
                 shell_output("#{bin}/btc-toolkit validate bc1qar0srrr7xfkvy5l643lydnw9re59gtzzwf5mdq --json")
    shell_output("#{bin}/btc-toolkit validate bc1qar0srrr7xfkvy5l643lydnw9re59gtzzwf5mdx --json", 2)
    assert_path_exists bash_completion/"btc-toolkit"
    assert_path_exists zsh_completion/"_btc-toolkit"
    assert_path_exists fish_completion/"btc-toolkit.fish"
  end
end
