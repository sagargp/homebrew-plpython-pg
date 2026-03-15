class PostgresqlPlpython < Formula
  desc "PostgreSQL 18 compiled from source with plpython3u support"
  homepage "https://www.postgresql.org/"
  url "https://ftp.postgresql.org/pub/source/v18.3/postgresql-18.3.tar.gz"
  sha256 "9e054ffd6e013da2c2c9a1bfd6e062c98875d340df080516551c96b9b0926a59"
  license "PostgreSQL"

  livecheck do
    url "https://ftp.postgresql.org/pub/source/"
    regex(%r{href=["']?v(18\.\d+)/}i)
  end

  depends_on "icu4c@78"
  depends_on "openssl@3"
  depends_on "python@3.13"

  # Conflicts with any Homebrew-managed PostgreSQL to avoid pg_config and bin/ collisions.
  conflicts_with "postgresql@17", because: "both install pg_config and PostgreSQL binaries"
  conflicts_with "postgresql@16", because: "both install pg_config and PostgreSQL binaries"
  conflicts_with "libpq",         because: "both install pg_config"

  def install
    ENV.prepend_path "PKG_CONFIG_PATH", Formula["icu4c@78"].opt_lib/"pkgconfig"
    ENV.prepend_path "PKG_CONFIG_PATH", Formula["openssl@3"].opt_lib/"pkgconfig"
    ENV.append "LDFLAGS",  "-L#{Formula["openssl@3"].opt_lib}"
    ENV.append "CPPFLAGS", "-I#{Formula["openssl@3"].opt_include}"

    system "./configure",
      "--prefix=#{prefix}",
      "--with-python",
      "PYTHON=#{Formula["python@3.13"].opt_libexec}/bin/python3",
      "--with-openssl",
      "--with-uuid=e2fs"

    system "make", "-j#{ENV.make_jobs}"
    system "make", "install"

    # Build and install contrib extensions: pgcrypto, pg_stat_statements, etc.
    cd "contrib" do
      system "make", "-j#{ENV.make_jobs}"
      system "make", "install"
    end
  end

  def caveats
    python = Formula["python@3.13"].opt_prefix
    <<~EOS
      Add to your ~/.zshenv:
        export PATH="#{opt_bin}:$PATH"

      plpython3u is compiled against #{python}.
      Ensure your plangraph virtualenv uses the same Python interpreter.

      To upgrade to a new 18.x release:
        brew livecheck sagargp/plpython-pg/postgresql-plpython
        brew upgrade postgresql-plpython
    EOS
  end

  test do
    assert_match "18.", shell_output("#{bin}/postgres --version")
  end
end
