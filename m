Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88383606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 09:57:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qhidw5Bf;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=n69ZWoAq
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 43E68616FE;
	Thu,  3 Dec 2026 09:57:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dBRf6scLz-Nh; Thu,  3 Dec 2026 09:57:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8002E61728
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796291844;
	b=slje1qM05jTl4QFJjenmkJJcboYeVk5DBVWOhU345qGNVlXSf0ZFPw9v1Qr54/YGV6zr
	 jy5sjzMdkpIedytiFcoSDH74j+gsBn9uQxpM0kl6x6Ii95FAm58ZqgljaVv6zShmke5jn
	 rZ07BmDkgSVhDDU4d7xFqOyik/XBqwyCbZGRUryDnC3T4Fz7Y84cxx8s0ygQnDWn2wuAl
	 8hJUyZHl99Sr64FuteimWT0y6UU6nrRok7yXw6Rti9Strh3u+6fKhFFJZVM4vq5ciBgqG
	 DwSf1xBX7NxRWg/9ndRFsVHLLfFG716DGL46BGcuztV34LERl9tYNp1GLKabB52/8kw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796291844;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=AUKcuPZf99TiMZSkFbNYYR0Th7ax4t6Rs5jHlwPYm3g=;
	b=kaFsdA8mokCsElneK+DiZQq/PpdZUEbxqrcGB6E4SbYvs3X2zMhni++eVDh4or1WHp1S
	 NkoLpUfsOal8uRxHe/p9nfymnmNsp26yhyt9oGE09CndmUSlcDH6+jqyUZHK73WhEot0t
	 7CgzpyyzsF86+yEklScIRcyu+Q8v2Y9A2FifGbgUkeuCPUbJt6+jEL4FFLY7i/pDynC2l
	 Z6us/7v9pc9IsLf6Ya+F27DgEN7gDsgsJGRqsU9ZFmCneJ5DUrpLqrgQRzkkQW7x5ihM2
	 lfBfgm9c5vIAYRyOYJ1FrhAmeOyRw2eJoglgrpENPergMT6x28Ic7l5aTkk6g1wwv/w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=0leil.net;
	dkim=pass header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=n69ZWoAq;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796291844;
	bh=AUKcuPZf99TiMZSkFbNYYR0Th7ax4t6Rs5jHlwPYm3g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qhidw5BfRmepFmaQOHaGlKBOy/ZAYTvdBYkobPFoN8tyeiqUts6DqXtm8HkgVYoPi
	 HWNzUGAJwP1p8ytgDz2kTSfYCJxRX+DUyT4TqiQHO/MWaFkYx0W5NG+5bq9hB9eyFW
	 AsG9a3m79EnzWh2ieAYN3VovvRCmD2LoCzl9W8VZcSxIV9pTCjh9eYppQVtK/k8CZE
	 UNB/6uWl3W1x2If31w/BxBUVvOqkcKABRC9vgygocg5fSST392sTfpQf65VK4mXtcx
	 tScfywRehkimXb2/b3LbgWayGoTdDGp6uYuGtjh3Gn97wZCF8tOH0eVuHRW2edRh8q
	 yrbomnj0rQkNw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8002E61728;
	Thu,  3 Dec 2026 09:57:23 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4C36C9BA
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 09:57:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 31DCD616EA
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 09:57:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8z6aANMS13wl for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 09:57:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 25C54616D7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=45.157.188.8
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=45.157.188.8;
 helo=smtp-bc08.mail.infomaniak.ch; envelope-from=foss+uboot@0leil.net;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256
 header.s=20231125 header.b=n69ZWoAq
Received: from smtp-bc08.mail.infomaniak.ch (smtp-bc08.mail.infomaniak.ch
 [45.157.188.8])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 25C54616D7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 09:57:16 +0000 (UTC)
Received: from smtp-4-0000.mail.infomaniak.ch (unknown
 [IPv6:2001:1600:7:10::a6b])
 by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jg95k4ww4zdyX;
 Thu,  3 Dec 2026 10:57:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796291834;
 bh=AUKcuPZf99TiMZSkFbNYYR0Th7ax4t6Rs5jHlwPYm3g=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=n69ZWoAquB6zfb6lF1MCLAjPlu4K1gtET9ex4nmInoncA1CKJIdyV1hKPVj8kw2el
 +RnmVJ90DTCiYFF0L+2hzHuLA4b1pKzveAL88Ek7+NIgeqPM4gxEHO/3ftGAHH+/st
 690lCvk4U48pVCKNNjKPXJDYoz7HWE43uDHCIcuy/uBUg8XwctTGcZqItemV5QvOGT
 /1KQrm7yXZtF4AGwIJnu6Z7Au2xIWcqXXQFIxS/dnvB1gbfawvN0JrpouTPHqoP5qy
 El0pOVepNYEgk9rWeuAbo5wZBwGp/65AvcACBn16r4m5stHKY6WbMcGikb9+ztrmZQ
 gqQOa2Dbx0dBw==
Received: from unknown by smtp-4-0000.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jg95j01mzzTMx; Thu,  3 Dec 2026 10:57:12 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Thu, 03 Dec 2026 10:56:51 +0100
Subject: [PATCH 3/4] binman: test: only run OpenSSL engine tests when
 engines are supported
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-openssl-no-engine-v1-3-bf7928ad90ac@cherry.de>
References: <20261203-openssl-no-engine-v1-0-bf7928ad90ac@cherry.de>
In-Reply-To: <20261203-openssl-no-engine-v1-0-bf7928ad90ac@cherry.de>
To: Philippe Reynes <philippe.reynes@softathome.com>, 
 u-boot@lists.u-boot-project.org
Cc: Eddie Kovsky <ekovsky@redhat.com>, 
 Sebastian Andrzej Siewior <sebastian@breakpoint.cc>, 
 Enric Balletbo i Serra <eballetb@redhat.com>, 
 Mark Kettenis <mark.kettenis@xs4all.nl>, Tom Rini <trini@konsulko.com>, 
 Aristo Chen <aristo.chen@canonical.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 Marek Vasut <marex@nabladev.com>, 
 =?utf-8?q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>
X-Mailer: b4 0.17-dev
X-Infomaniak-Routing: alpha
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Quentin Schulz <quentin.schulz@cherry.de>

We have tests making use of OpenSSL engines, and they depend on engines
being supported by OpenSSL at build time both for compiling our dummy
OpenSSL engine but also for mkimage to be able to make use of engines
(via lib/rsa/rsa-sign.c).

This is an issue because OpenSSL engine support has been deprecated in
OpenSSL 3.x and is removed in OpenSSL 4.x. This is an even bigger issue
because Fedora decided starting f41 it'll not ship openssl/engine.h
anymore by default (one needs to install openssl-devel-engine) so the
binman test suite will fail when attempting to compile our dummy engine
or when trying to sign with a PKCS11 OpenSSL engine.

There's a bit of a dependency issue because *technically* Fedora (41-44)
still supports engines even though it declares it does not, it just
discourages you to *build* software with engine support (you need to
install openssl-devel-engine to work around this). So you *could*
theoretically use engines for signing FIT images, provided you have a
lib/rsa/rsa-sign.c (via mkimage) compiled with support for engines.
Considering we build tools in CI just before running the binman test
suite and that I'm assuming people will follow this to run the test
suite (I do), I made the decision to have mkimage and binman come from
the same U-Boot tree and thus trust what Fedora tells us is possible or
not by having a small tool follow the same ifdefery we have in
lib/rsa/rsa-sign.c to gate engine support.

Note that I know binman tests isn't the right place to test mkimage, but
the signing infrastructure already exists so I'm abusing it right now
for that purpose, until we figure out a better way to test signing with
mkimage (without needing to run the binman test suite).

Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
---
 lib/rsa/rsa-sign.c                           |  1 +
 tools/binman/ftest.py                        | 30 +++++++++++++++++++++++++++-
 tools/binman/test/Makefile                   | 13 +++++++++---
 tools/binman/test/openssl-engine-supported.c | 12 +++++++++++
 4 files changed, 52 insertions(+), 4 deletions(-)

diff --git a/lib/rsa/rsa-sign.c b/lib/rsa/rsa-sign.c
index 82dd161155ee..c64344946ea3 100644
--- a/lib/rsa/rsa-sign.c
+++ b/lib/rsa/rsa-sign.c
@@ -19,6 +19,7 @@
 #include <openssl/err.h>
 #include <openssl/ssl.h>
 #include <openssl/evp.h>
+// Keep ifdefery in sync with tools/binman/test/openssl-engine-supported.c
 #if OPENSSL_VERSION_NUMBER < 0x40000000L && !defined(OPENSSL_NO_ENGINE) && !defined(OPENSSL_NO_DEPRECATED_3_0)
 # define OSSL_ENGINE_SUPPORTED
 # include <openssl/engine.h>
diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
index 567ffa96b2b4..73551929bc84 100644
--- a/tools/binman/ftest.py
+++ b/tools/binman/ftest.py
@@ -8472,6 +8472,13 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
            OpenSSL Engine"""
         if not elf.ELF_TOOLS:
             self.skipTest('Python elftools not available')
+
+        ossl_engines_path = TestFunctional._elf_testdir
+        try:
+            tools.run(ossl_engines_path + '/openssl-engine-supported')
+        except ValueError:
+            self.skipTest('OpenSSL does not support engines')
+
         entry_args = {
             'of-list': 'test-fdt1',
             'default-dt': 'test-fdt1',
@@ -8483,7 +8490,6 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
         self._MakeInputFile('dev.crt', data)
 
         test_subdir = os.path.join(self._indir, TEST_FDT_SUBDIR)
-        ossl_engines_path = TestFunctional._elf_testdir
         # Make OpenSSL find our dummy-rsa-engine engine
         with unittest.mock.patch.dict('os.environ',
                                       {'OPENSSL_ENGINES': ossl_engines_path}):
@@ -8545,6 +8551,17 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
         softhsm2_util = bintool.Bintool.create('softhsm2_util')
         self._CheckBintool(softhsm2_util)
 
+        # Technically, if we get an mkimage from the distro built with engine
+        # supported, instead of building it ourselves, and there's a pkcs11
+        # engine package available for that distro, this test should pass and
+        # not be skipped. This corner case is however difficult to detect so we
+        # just skip this test for now.
+        ossl_engines_path = TestFunctional._elf_testdir
+        try:
+            tools.run(ossl_engines_path + '/openssl-engine-supported')
+        except ValueError:
+            self.skipTest('OpenSSL does not support engines')
+
         try:
             tools.run('openssl', 'engine', 'dynamic', '-c', 'pkcs11')
         except ValueError:
@@ -8620,6 +8637,17 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
         softhsm2_util = bintool.Bintool.create('softhsm2_util')
         self._CheckBintool(softhsm2_util)
 
+        # Technically, if we get an mkimage from the distro built with engine
+        # supported, instead of building it ourselves, and there's a pkcs11
+        # engine package available for that distro, this test should pass and
+        # not be skipped. This corner case is however difficult to detect so we
+        # just skip this test for now.
+        ossl_engines_path = TestFunctional._elf_testdir
+        try:
+            tools.run(ossl_engines_path + '/openssl-engine-supported')
+        except ValueError:
+            self.skipTest('OpenSSL does not support engines')
+
         try:
             tools.run('openssl', 'engine', 'dynamic', '-c', 'pkcs11')
         except ValueError:
diff --git a/tools/binman/test/Makefile b/tools/binman/test/Makefile
index 783bb4f62cd0..81a303ad2434 100644
--- a/tools/binman/test/Makefile
+++ b/tools/binman/test/Makefile
@@ -37,7 +37,7 @@ TARGETS = u_boot_ucode_ptr u_boot_no_ucode_ptr bss_data bss_data_zero \
 	u_boot_binman_syms u_boot_binman_syms.bin u_boot_binman_syms_bad \
 	u_boot_binman_syms_size u_boot_binman_syms_x86 embed_data \
 	u_boot_binman_embed u_boot_binman_embed_sm elf_sections \
-	elf_sections_tee blob_syms.bin dummy-rsa-engine.so
+	elf_sections_tee blob_syms.bin dummy-rsa-engine.so openssl-engine-supported
 
 all: $(TARGETS)
 
@@ -89,8 +89,15 @@ elf_sections: elf_sections.c
 elf_sections_tee: CFLAGS += $(LDS_EFL_SECTIONS_TEE)
 elf_sections_tee: elf_sections_tee.c
 
-dummy-rsa-engine.so: $(SRC)fit/dummy-rsa-engine.c
-	$(CC) -fPIC -shared -lcrypto -lssl -o $@ $<
+openssl-engine-supported: $(SRC)openssl-engine-supported.c
+	$(CC) -fPIC -o $@ $<
+
+dummy-rsa-engine.so: $(SRC)fit/dummy-rsa-engine.c openssl-engine-supported
+	if ./openssl-engine-supported; then			\
+		$(CC) -fPIC -shared -lcrypto -lssl -o $@ $<;	\
+	else							\
+		touch $@;					\
+	fi
 
 clean:
 	rm -f $(TARGETS)
diff --git a/tools/binman/test/openssl-engine-supported.c b/tools/binman/test/openssl-engine-supported.c
new file mode 100644
index 000000000000..08527ca9cf88
--- /dev/null
+++ b/tools/binman/test/openssl-engine-supported.c
@@ -0,0 +1,12 @@
+// SPDX-License-Identifier: GPL-2.0+
+#include <openssl/opensslconf.h>
+
+int main(void)
+{
+// Keep ifdefery in sync with lib/rsa/rsa-sign.c
+#if OPENSSL_VERSION_NUMBER < 0x40000000L && !defined(OPENSSL_NO_ENGINE) && !defined(OPENSSL_NO_DEPRECATED_3_0)
+	return 0;
+#else
+	return 1;
+#endif
+}

-- 
2.56.1

