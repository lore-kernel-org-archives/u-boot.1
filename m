Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 559DD606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 18:53:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=E7XypWyy;
	dkim=pass (2048-bit key) header.d=e-labworks-com.20260707.gappssmtp.com header.i=@e-labworks-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jfQ+aILU
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 090934029B;
	Wed, 30 Dec 2026 18:53:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BBmL3WfmDKVH; Wed, 30 Dec 2026 18:53:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 89FBF403C7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798656800;
	b=L6FU15GM7tgjQZmACvLp2beISGjpvf164owMs69fdU+xCAFDo2PgqPnZjt8YsKwiV980
	 E7SapNXc3Uph+okKQEczyVRooC8T57hvL9blrEQCo/E9xbglViFDhJyktt4W2eF61X/pa
	 /TMoRkRSMCLskIDiPUyjvoyxGht0Kt1Ji702+XdpQaD5O35SMU8Z12YNCQdho4w16GweJ
	 1tKjppluRi3cv02CXXT/xk590a+kE0ZkIGl/W8WF2qltAnDiMtuOKEvkVCCU2/Bg3rJPu
	 KB9iluGBp514YHIgtRtnb3jVJFpGgOj5Wp7lMIG+6ZlyDbgKsV5ObGWpNUs8bJcwhKA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798656800;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=xdGUJnJhiRuaVQ2djPF2UyHxAOBFBlb/NQDl8kkzSBc=;
	b=Uv63lQShwbejH6fWlTFzLpRjpIxJwUZr4CmMXdgfU8G9BIyQKYS7zczI+BCiM7nhvWtp
	 KRAw1iUqoNkSxfQBQUCWkUMHZweINM2b4zn6ETV8E57HG15TYps9iljL+3tBcjvDNRoz7
	 0OPvG/jRvQSWxeR1zNwAiKiHwhNnrhPdMPPH49OkrTrpjUJX+hUUO3j70Ecm/3mjv0O1+
	 TyLiYlq4vmlMpMiwQBrvFPTz7x4jzk+sfPGesOvhobCM5+yuRZ53Qv5gXSqPAltLzAyl2
	 mMD5KiJz+7UncmxaVku/c8tIAkJdJIBI1v+23skZSU3Hj33NknQeLP7Sd2w3FWk9B2Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=fail header.from=e-labworks.com;
	dkim=pass header.d=e-labworks-com.20260707.gappssmtp.com header.i=@e-labworks-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jfQ+aILU;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798656800;
	bh=xdGUJnJhiRuaVQ2djPF2UyHxAOBFBlb/NQDl8kkzSBc=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=E7XypWyyPz/9Kw9IJ3grSoCxZUwfsIWLHgV0vwU6xTrgWa0sgGlHDavnSsrXb7KXU
	 2oQnKnUfHq6Lsnh66gsTnsBkyEUGSZSZ7UkRBMRu+kdGhB0zM85c0eDHJhI89L1F9z
	 8RISJWfFru/yHzaLlbWxmK+kKWZ1tqBi40WG/6lBL9uyogasdpvayrqsZg5KKpLIIR
	 6xGTWqVZVhhBQJAngNAmqugjbVqMyAGvSRD92MXfsfc4C5yyqg5xneufFzdAGwQJwt
	 jKh0jSKEkrRAF3lMHKyACuT1+SJYaPGHw9WtVl1pfg9CfbHimZyKAeK67xurdYRTfD
	 RvTQn81yGUnyw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 89FBF403C7;
	Wed, 30 Dec 2026 18:53:20 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8B9E1760
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 18:53:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7D57C403C7
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 18:53:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id inhPguaQR20y for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 18:53:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 270D94029B
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::132a"
Received-SPF: None (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::132a; helo=mail-dy1-x132a.google.com;
 envelope-from=sergio.prado@e-labworks.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=fail (p=none dis=none)
 header.from=e-labworks.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=e-labworks-com.20260707.gappssmtp.com
 header.i=@e-labworks-com.20260707.gappssmtp.com header.a=rsa-sha256
 header.s=20260707 header.b=jfQ+aILU
Received: from mail-dy1-x132a.google.com (mail-dy1-x132a.google.com
 [IPv6:2607:f8b0:4864:20::132a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 270D94029B
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 18:53:17 +0000 (UTC)
Received: by mail-dy1-x132a.google.com with SMTP id
 5a478bee46e88-38af265f23cso16427998eec.1
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 10:53:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=e-labworks-com.20260707.gappssmtp.com; s=20260707; t=1798656797; x=1799261597;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=xdGUJnJhiRuaVQ2djPF2UyHxAOBFBlb/NQDl8kkzSBc=;
 b=jfQ+aILUr2QfVCD9izsKii8Cfp76/ZS44NXuPMKhQxuZL/56Xd3E+B320xKHH8nfhJ
 BNaGGchFBuHnVGvrUhfE3Bd3RZTqaZy84A0HEfSTn+KYgvExC/g8BgXomVJyhS7OoJVW
 19gZKF8OzwiegtCna8atUDCq0bC4NXAQrF1MK/QKKDxQfS04jILH2inHa4Mp3EL2ICKO
 lDXMGWchU72H3NZQv22ocQGXdlTJMv4pr0Imx+1acJxGo7iCNsO7DLYQUNcTm8pCvGlA
 On49aGSdwwNjgP4sB7wod44r4JWgAJOo8+r/EqEpFw3msD2fhnwInOitQydrt+e8oNLe
 D0eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798656797; x=1799261597;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xdGUJnJhiRuaVQ2djPF2UyHxAOBFBlb/NQDl8kkzSBc=;
 b=EF7LZ5+WUcLGpvvWzPg3VFsnd9RGCnj20LO+bJb2K3/s7CpxBp5pCst9HCV3BQXK0U
 pw+IfcW2eRhtxUGmIhedLgwdhDy3jnKH+lMWW/bJWqYya+/hdQMK4a51kQzbjnOmn/II
 lq/CR4sVdyX6NRxvNoxkwmQBjWJDr0KHKdZ9Rf/pSYHiNlvUwzBvoRpMXx0oL0orn8u6
 QxJU91A51bMju2SPQxoUpuuLA9efk4qjsnLDNMP95Sl/gqQ/qKRGnGMAwK95HtleKJil
 IuKRa/a+1VdsrkelwF1MLu/wzrLRON18k4oO0taV7+a99Gp9kFGXbSwVoT4havarDNLY
 D6yA==
X-Gm-Message-State: AB4q+uFLd/cf5GwJXMglLXxBCejQe5ZyCvSEj020nt8fIG8D90TjhNJi
 CCA5pEr54NHTJmnpxfB0yy/AYk4xPIC/hbqIvoibITDWXjzxbTwaC8k5/5XrP7lnxLCYv+AJejV
 a/NvZ
X-Gm-Gg: AZFdTZdcV5K/yqEv3SweQfOnwLj4Ew5XmnuqdzpuEIyMceQowLDM9ofxZTLt92egbbd
 4bUDU/GsJpwjlH9SLjfcZyVlt3JdAeWh3ClaAdGglMaqGu2AwdEOzW166Vw2HlggIIqfnUR6KH/
 lSKNdlv0B0LANHt3q3mhALtgqbddF4uoVvmPii2Aqi6IgbjHZ1YH8QD0IJtjc7GXFiblXfFWYbY
 u1a+9shFa7ax6r7c4TLIB4l8GJBfevxHeDzdsucyKBE5Q4CMLkbwMrE8GcV0XtIU3W8IXKRkA9H
 GeTOm3sAGXDGnGZedwvirTZ+HufP515lQzch84Rrul6tzU0MNCcoHgX0tavZH1jD0yusV8b0WUC
 +KTX9w+aoccOaFtN9/UzLddnGpGAmXPLkC3AlK8tteHgdbrFzAHUdfu9jfGSu/3bZ0ojL3cZnMw
 hs0Iic/18gpvFV6sIHIhqlkkJdYP4cy5uYlBDaIFyWsZxhBnLy9bXcONdeddIR3ry9S73rKsaOA
 UDi12J9ULHFwJpoVvynxep3zecc4cFyU8HtVV7SJoV/cUqQyzW2KI1ta607qTKOjRPMPGlFjq0n
 iPKu1aDqzGqGRqaCKTxjvoWFwEzr4kXfUe1mk/KmMw3jjZgwkFvgAZ3KpaKHMsdYIGmcyXgptYi
 GiQCR9cw1zs31bYtF4Q==
X-Received: by 2002:a05:7300:1888:b0:389:c27a:e550 with SMTP id
 5a478bee46e88-38b27835666mr40243729eec.25.1798656796769; 
 Wed, 30 Dec 2026 10:53:16 -0800 (PST)
Received: from desktop.. ([2804:7f0:6403:d0b7:dc17:2dff:6977:3545])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a393391sm129126950eec.24.2026.12.30.10.53.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 10:53:16 -0800 (PST)
From: Sergio Prado <sergio.prado@e-labworks.com>
To: u-boot@lists.u-boot-project.org
Cc: Sergio Prado <sergio.prado@e-labworks.com>, Tom Rini <trini@konsulko.com>,
 Simon Glass <sjg@chromium.org>,
 Alper Nebi Yasak <alpernebiyasak@gmail.com>,
 David Lechner <dlechner@baylibre.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Rasmus Villemoes <ravi@prevas.dk>, Neha Malcom Francis <n-francis@ti.com>
Subject: [PATCH v7 0/5] binman: add PKCS#11/HSM signing support for X509
 certificates
Date: Wed, 30 Dec 2026 15:52:44 -0300
Message-Id: <20261230185249.4128251-1-sergio.prado@e-labworks.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Motivation
----------

TI K3 secure boot requires X509 certificates to be signed with a private
key at build time. For production use, that key should never exist
unprotected on a build machine - it belongs inside a Hardware Security
Module (HSM) which enforces access control and keeps the key material
unexportable.

This series makes binman usable with any PKCS#11-capable HSM (YubiKey,
TPM, network HSM, SoftHSM2 for development, etc.) when signing X509
certificates.

Design
------

As Quentin pointed out during the v5 review, most of this already works:
the 'keyfile' entry argument is handed straight to 'openssl -key', which
on OpenSSL 3.x resolves it through the STORE API, so a PKCS#11 URI is
already accepted today. What was missing was documentation, tests, and a
convenient way to feed a build with a key and a PIN which do not live in
the source tree. The series is therefore split in five:

  1/5 documents the Entry_x509_cert properties

  2/5 documents the PKCS#11 URI support which already exists, together
      with the OpenSSL configuration it needs and the two ways of
      supplying the token PIN, and adds tests for it. No code change.

  3/5 drops a redundant re-read of the 'keyfile' entry argument from the
      two TI K3 subclasses of Entry_x509_cert, which would otherwise
      discard whatever the parent decided. No functional change on its
      own, but 4/5 depends on it.

  4/5 adds the PKCS11_PIN environment variable, so a CI job can pass the
      PIN as a secret instead of writing it into openssl.cnf or into the
      URI. It is a fallback: a URI which already names a PIN source is
      left untouched.

  5/5 adds the BINMAN_X509_KEYFILE make variable, which overrides the
      'keyfile' of every x509 certificate entry in the build::

          make BINMAN_X509_KEYFILE="pkcs11:token=mytk;object=mykey;type=private" \
               OPENSSL_CONF=/path/to/openssl.cnf

Two URI forms work on OpenSSL 3.x: the provider path (recommended, via
the pkcs11-provider package) and the engine path, prefixed with
org.openssl.engine:<engine>: so that the STORE API routes it to the
engine. OpenSSL 4.0 removed the ENGINE API altogether, so the engine form
is specific to 3.x. OpenSSL 1.x is not supported.

PIN precedence
--------------

When a PIN is configured both in openssl.cnf and in the URI, the pin-value
in the URI wins, with the provider and with the engine. This was measured
with SoftHSM2 on OpenSSL 3.4.1. 4/5 therefore leaves a URI which already
has a pin-value or pin-source attribute untouched, and this is documented.

Testing
-------

No code changed in binman since v6, which was tested on a Toradex Verdin
AM62 (verdin-am62_a53_defconfig) with both the engine path and the provider
path, using SoftHSM2 and a YubiKey 5 NFC.

For v7, I built verdin-am62_a53_defconfig with BINMAN_X509_KEYFILE and
PKCS11_PIN again, with a key in SoftHSM2, through the engine (OpenSSL 3.0.2)
and the provider (OpenSSL 3.4.1). I checked that the key in the token signed
every certificate in the build.

The binman test suite gains nine tests, including one with the engine for
each way to supply the PIN. The tests which sign with a token skip cleanly
when the pkcs11 provider or engine is not installed. The CI image has the
engine but not the provider, so the engine tests should run there already.
Each commit leaves the suite with the same result as the base commit.

Related series
--------------

- Quentin's RFC for OpenSSL providers [1] adds a _SetupSoftHSM() helper to
  the binman tests and converts the existing PKCS#11 tests to it. This
  series uses the same name and arguments, and leaves the existing tests
  alone, so that whichever goes in second is easy to rebase. Both also add
  tools/binman/test/fit/openssl_provider.conf.
- The unused 'cn' argument in Bintoolopenssl.x509_cert(), which I said I
  would fix separately, already has a fix in Rasmus' k3-binman ergonomics
  series [2].

[1] https://lore.kernel.org/u-boot/20261217-openssl-providers-v1-0-c507643fc201@cherry.de/
[2] https://lore.kernel.org/u-boot/20260723093830.3132465-1-ravi@prevas.dk/

Changes in v7:
- Rebase on next
- Move the provider and engine requirements after the examples in
  binman.rst, and explain why the engine form has 'pkcs11:' twice (Quentin)
- Add tests which sign through the pkcs11 engine, with the PIN in the URI
  and in PKCS11_PIN (Quentin)
- Generate a random key for the tests which sign with a token, and delete
  its file before signing (Quentin)
- Replace _SetupPkcs11Token() with _SetupSoftHSM(), see above, and move the
  common part of the signing tests to a helper
- Make the provider name an argument to the function which checks for it
  (Quentin)
- Use a different key label and PIN in each test which signs with a token
  (Quentin)
- Test a PIN with a '/' (Quentin)
- Replace -4 with -len(U_BOOT_DATA), and call _add_pkcs11_pin() directly in
  its test (Quentin)
- Carry the Reviewed-by tags. Patches 2 and 4 changed only in the
  documentation, tests and commit message, so I kept the ones from Simon
- Link to v6: https://lore.kernel.org/u-boot/20260728113535.128601-1-sergio.prado@e-labworks.com/

Changes in v6:
- Split the feature commit into three: documentation and tests for the
  PKCS#11 URI support which already works (no code change), the
  PKCS11_PIN environment variable, and the make variable (Quentin)
- Drop the redundant 'keyfile' re-read from Entry_ti_secure and
  Entry_ti_secure_rom, in a preparatory patch. Both re-read the entry
  argument straight after super().ReadNode() had already read it, which
  discarded the PIN and left every TI K3 entry - the whole point of the
  series - still prompting for it. Found by testing v6 on a Verdin AM62;
  v5 was unaffected because the rewrite happened in GetCertificate(),
  which the subclasses reach through super()
- Rename BINMAN_X509_KEY_URI to BINMAN_X509_KEYFILE; it is a generic
  keyfile override which happens to accept a URI, not a URI-only knob
  (Quentin)
- Move the PIN rewrite from GetCertificate() to ReadNode() so that it
  runs once per entry; the local-variable workaround for
  ProcessContents() calling GetCertificate() twice is gone (Quentin)
- Guard the rewrite with startswith(('pkcs11:',
  'org.openssl.engine:pkcs11:')) instead of testing for 'pkcs11:'
  anywhere in the value (Simon). The guard sits at the call site in
  ReadNode(), so that _add_pkcs11_pin() only ever sees a PKCS#11 URI and
  a plain key file is visibly left alone
- Leave a URI which already has a pin-value or pin-source attribute
  untouched, instead of appending a second pin-value which would
  override it; document the precedence, which was measured rather than
  assumed (Quentin)
- Reword the commit message: with a PIN appended the URI is no longer
  forwarded "as-is" (Simon)
- Give the PKCS#11 setup its own section in binman.rst and list all the
  forms 'keyfile' accepts, including a plain key file; the
  Entry_x509_cert docstring keeps a three-line description of the
  argument which references that section (Quentin)
- State plainly that OpenSSL 1.x is not supported, and note that OpenSSL
  4.0 removed the ENGINE API, so the engine form is 3.x-only (Quentin)
- Add a test for the engine-prefixed URI form which asserts the prefixed
  URI reaches the openssl invocation unchanged, without needing an
  engine installed (Simon)
- Add security/x509_cert_keyfile.dts, whose 'keyfile' property names a
  file which does not exist, and a test that the property is read and
  that the entry argument overrides it. This is a separate image
  description rather than a change to security/x509_cert.dts, so that a
  deliberately invalid key cannot trip up the tests which just want a
  signed certificate (Quentin)
- Add an integration test which puts the PIN in the URI directly, with
  no environment variable involved (Quentin)
- Clarify that PKCS11_PIN is read from the environment by binman itself,
  which is why it goes before 'make' rather than after it (Quentin)
- Carry the Reviewed-by tags from Simon and Quentin on patch 1

Changes in v5:
- Split the Entry_x509_cert docstring expansion into a separate
  preparatory commit (Simon)
- Unify URI support under the existing 'keyfile' entry argument
  rather than introducing a new 'x509-key-uri' arg; drop the
  Entry_x509_cert state and override logic that v4 added (Quentin)
- Percent-encode the PIN before appending to the URI using
  urllib.parse.quote(), per RFC 7512, and add a unit test
  covering PINs with reserved characters (Simon)
- Detect the OpenSSL pkcs11 provider via
  'openssl list -providers -provider pkcs11' rather than discovering
  the provider .so path manually; drops the 'openssl version -m'
  MODULESDIR lookup (Quentin)
- Drop the 'p11-kit print-config' / softhsm2 .so discovery from the
  test; the simpler openssl.cnf relies on softhsm2 being registered
  with p11-kit globally (Quentin). As a side effect this also fixes
  the test on Ubuntu 22.04, where 'p11-kit print-config' is not a
  valid subcommand
- Move the test openssl.cnf in-tree as
  tools/binman/test/fit/openssl_provider.conf and trim it to the
  minimum needed (no 'module = ', no 'pkcs11-module-path = ') (Quentin)
- Replace 'pkcs11-tool --keypairgen' with 'softhsm2-util --import' of
  tools/binman/test/fit/rsa2048.key so the test runs faster and drops
  the pkcs11-tool dependency (Quentin)
- Recommend pkcs11-module-token-pin in openssl.cnf as the primary
  way to deliver the PIN; PKCS11_PIN env var is now documented as
  the convenience fallback (Quentin)
- Drop the incorrect claim that PKCS11_PIN keeps the PIN out of
  shell history (Quentin)
- Rephrase the URI intro in binman.rst and clarify that
  'pkcs11-provider' is a Debian package name, not a path (Quentin)
- Drop the inheritance notes added to Entry_ti_secure and
  Entry_ti_secure_rom in v4; with the v5 keyfile unification the
  original motivation (an inherited x509-key-uri property) no
  longer applies

Changes in v4:
- Drop the v3 bintool extra_env commit entirely; binman no longer
  sets any PKCS#11-related environment variables (Quentin)
- Drop BINMAN_PKCS11_MODULE / pkcs11-module entry argument; the
  PKCS#11 module path must be configured externally via openssl.cnf
  (Quentin)
- Drop provider/engine auto-detection (_pkcs11_use_provider,
  _build_key_args, _run_cmd_pkcs11) along with the threading.Lock;
  the user selects provider or engine via OPENSSL_CONF and the URI
  form (Quentin)
- Rename the v3 BINMAN_PKCS11_URI / pkcs11-uri to BINMAN_X509_KEY_URI
  / x509-key-uri to scope the names to x509 certificate entries
  without locking them to a specific URI scheme (Quentin)
- Document that the engine path is supported on OpenSSL 3.x by
  prefixing the URI with org.openssl.engine:<engine_name>: (Quentin)
- Replace the mocked openssl test with a real SoftHSM2-based
  integration test using the provider path and OPENSSL_CONF (Quentin)
- Use 'p11-kit print-config' to locate the softhsm2 library at test
  time instead of hardcoding a distro-specific path (Quentin)
- Use 'openssl version -m' (MODULESDIR) to locate the OpenSSL pkcs11
  provider .so file, so multiarch paths like
  /usr/lib/x86_64-linux-gnu/ossl-modules on Debian/Ubuntu are handled
  correctly
- Generate the test RSA keypair with pkcs11-tool; softhsm2-util has
  no key-generation action (only --import) and silently exits 0 on an
  unknown --generate-keypair option, which would leave the token
  empty and make the openssl step fail with 'Could not read private
  key'
- Add self._CheckBintool() to all PKCS#11 test paths so tests skip
  cleanly when bintools are missing (Quentin)
- Extract the URI/PIN combiner into Entry_x509_cert._build_pkcs11_key()
  and add a unit test for it
- Document that PKCS11_PIN keeps the PIN out of the make command line
  but is still visible in 'ps' output via the openssl invocation; for
  improved isolation, configure the PIN in openssl.cnf
- Document all Entry_x509_cert properties (content, keyfile,
  x509-key-uri, cert-ca, cert-revision-int, sw-rev) in its docstring
  (Quentin)
- Add inheritance notes to Entry_ti_secure and Entry_ti_secure_rom
  docstrings, pointing out that they extend Entry_x509_cert via
  super() and therefore accept its properties (notably x509-key-uri)
  (Quentin)

Changes in v3:
- Split into two patches: bintool infrastructure (1/2) and x509_cert
  feature (2/2)
- Fix global environment mutation: _run_cmd_pkcs11() no longer writes
  to os.environ directly; it now uses the new extra_env parameter so
  module paths are scoped to the subprocess only, which is both
  cleaner and safe under concurrent execution
- Add module-level threading.Lock to serialise concurrent PKCS#11
  signing calls and fix intermittent login failures caused by binman's
  ThreadPoolExecutor
- Fix URI query string separator: use '&' when the URI already
  contains '?' (e.g. module-path already present), '?' otherwise
- Test cases updated

Changes in v2:
- Add tests for _build_key_args() (PEM path, PKCS#11 provider, PKCS#11
  engine, PIN appending), _pkcs11_use_provider() (caching),
  _run_cmd_pkcs11() (with and without module path), and end-to-end
  x509_cert signing with a PKCS#11 URI (testX509CertPkcs11), ensuring
  btool/openssl.py and etype/x509_cert.py have 100% test coverage

Sergio Prado (5):
  binman: x509_cert: document Entry_x509_cert properties
  binman: x509_cert: document PKCS#11 URI support in keyfile
  binman: ti_secure: drop the redundant keyfile re-read
  binman: x509_cert: support PKCS11_PIN environment variable
  binman: Add BINMAN_X509_KEYFILE to override the signing key

 Makefile                                      |   1 +
 tools/binman/binman.rst                       |  80 ++++++
 tools/binman/etype/ti_secure.py               |   3 -
 tools/binman/etype/ti_secure_rom.py           |   3 -
 tools/binman/etype/x509_cert.py               |  43 ++-
 tools/binman/ftest.py                         | 244 ++++++++++++++++++
 tools/binman/test/fit/openssl_provider.conf   |  14 +
 .../test/security/x509_cert_keyfile.dts       |  25 ++
 8 files changed, 406 insertions(+), 7 deletions(-)
 create mode 100644 tools/binman/test/fit/openssl_provider.conf
 create mode 100644 tools/binman/test/security/x509_cert_keyfile.dts


base-commit: 795bab282cd66764d395adf157932e26f12617a1
-- 
2.34.1

