Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4043606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 21:54:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KyHAKAnR;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=a4pFNA0Z
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5D16340D74;
	Thu, 10 Dec 2026 21:54:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OzvcZTAybvBa; Thu, 10 Dec 2026 21:54:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BD7D740D4E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796939684;
	b=FtTadVg2tSR1L5cH1Zf23oOw9Eur2uieA85ENIU4kqd3meG/OCWdlqYD7MYEjmDgZncZ
	 K8WBQK4t7PMI3IvFzBhFS5WNAgrDrsEZQRhXwLvhmvrJre1MNi2GmMkdhs/gl7NvNVLT1
	 jXp5q3v2MGD8+QUR3XgtslfaOJlCabDC/adWMCa1Fwf0hmzsoFfCwbUqMektg9mC5U2RG
	 qET9HBI+XLgU7ZElJ0j7Eusxd80p12+6vhrWF6PxlvPzBn779iOdX1RvcJS3p7702AmzJ
	 gXF4eps51S5UYY2+AdDPZ946CKHyEieF1d2GZbWl2VBqYP8ft5g7oRmMpgFtVmo0YUw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796939684;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=sQESevxg1GrV7qQH7VOH1iZY08toqRyQ6h+FBOdD4JI=;
	b=IkBYiF0cZ/EYkDqcnbpNw56rJoGnpvSANuTMIZbCtQrF7BSemrgE/nMG8zqLsFLv5ZJ7
	 7z1ekKiBZVs0K8TUuKVA6fXKHXQErxZSuRRyRD1OSZmUOyPP8XwYyzzQWspKJmFE/n1j2
	 MCf6X9RDLFCEMZ+JeisDIGSOjDhLFrQcaMaUFC+vGU64bAavb94rLWl/veqmadLY9rCwh
	 l+kFpXddUT+4aKPG3pU089Bbm4Lz/9oZyHc+3NTaLEaTE6GGIhCBaMvxdAOxMv7ydFym6
	 cmfB8SnTjBOW/ljHH68hcpbwIq7k4XWgfokoJ2uBL2mkn73cGNR8GnMZXVm/3WOHXXw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796939684;
	bh=sQESevxg1GrV7qQH7VOH1iZY08toqRyQ6h+FBOdD4JI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KyHAKAnRu+5T0BpWyeJJz3AjWS3kWm0Nr3eqIQdmz2wCgi0oJaoh1AWPVLbHk41EJ
	 EoTcgHZknGt0JLjUkdHiRwsiJEj3Be9AaTTLjsw3ollIPm5ghEsncGX3latq0qW2VI
	 dMFR2mg6Q6jw6RSekzizeoiMxK+Tqiy7Tns175uun/gkhluGDKHVJWKXdal1f0nASp
	 HGLo0IoQxIIlGyCaepafoAN7g1sHJhnY4NvCXYVMcc5jNoF8U5QsVzi5+xURzeWXG/
	 dTtoYLmd1ONN/RRifteO3wg/Mg3wRy2SiwUOn0dN0d/ipgnDWCqwOIdMowqYXf1qdQ
	 V65ABsYb3EQ9Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BD7D740D4E;
	Thu, 10 Dec 2026 21:54:43 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id BBC88426
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 21:54:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id ACB7D81EC0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 21:54:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kLs1T99l0SvN for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 21:54:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E64E181EB1
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:1600:19:b8b8::42ab"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:1600:19:b8b8::42ab; helo=smtp-42ab.mail.infomaniak.ch;
 envelope-from=foss+uboot@0leil.net; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256
 header.s=20231125 header.b=a4pFNA0Z
Received: from smtp-42ab.mail.infomaniak.ch (smtp-42ab.mail.infomaniak.ch
 [IPv6:2001:1600:19:b8b8::42ab])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E64E181EB1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 21:54:38 +0000 (UTC)
Received: from smtp-4-0001.mail.infomaniak.ch (smtp-4-0001.mail.infomaniak.ch
 [10.7.10.108])
 by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jlmhC597bzjRj;
 Thu, 10 Dec 2026 22:54:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796939675;
 bh=sQESevxg1GrV7qQH7VOH1iZY08toqRyQ6h+FBOdD4JI=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=a4pFNA0ZgaMWPvb6JKeKy0FuhvOHYnyFBt5AsMVZlbAtbmryBbZKf4FcWvpbjV1Wh
 cN68Ko3BvcWcsAuFRxIuIzbwLMCe3D0QpBYgTfJ2tjPKSD3A7yS1HRbvK3rDd3WZEs
 erXeF504RIKc0Vd1gA1iQZllBRLaymhBQdzd/aNifB9hoc41XjIjZeIGl2yv6p7GA6
 GixId1lKgd0trGTN3pD26aA7kmCcoaDXVszOqtd7foyKwEGTgaimRoTCxwddor7EQk
 L0V5HgloJWAWT7lV4xrB3Bq69Z5F5eAbc1+42XImdwdP5b/ktkwGuhkGqQoDlNkhfs
 MQvGgtJinHxNA==
Received: from unknown by smtp-4-0001.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jlmhB0jDXzdrt; Thu, 10 Dec 2026 22:54:34 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Thu, 10 Dec 2026 22:54:22 +0100
Subject: [PATCH v3 4/5] binman: test: only run OpenSSL engine tests when
 engines are supported
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-openssl-no-engine-v3-4-8c7778864ed3@cherry.de>
References: <20261210-openssl-no-engine-v3-0-8c7778864ed3@cherry.de>
In-Reply-To: <20261210-openssl-no-engine-v3-0-8c7778864ed3@cherry.de>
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
 tools/binman/ftest.py                        | 30 +++++++++++++++++++++++++++-
 tools/binman/test/Makefile                   |  5 ++++-
 tools/binman/test/openssl-engine-supported.c | 11 ++++++++++
 3 files changed, 44 insertions(+), 2 deletions(-)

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
index 783bb4f62cd0..338d02c092e4 100644
--- a/tools/binman/test/Makefile
+++ b/tools/binman/test/Makefile
@@ -37,7 +37,7 @@ TARGETS = u_boot_ucode_ptr u_boot_no_ucode_ptr bss_data bss_data_zero \
 	u_boot_binman_syms u_boot_binman_syms.bin u_boot_binman_syms_bad \
 	u_boot_binman_syms_size u_boot_binman_syms_x86 embed_data \
 	u_boot_binman_embed u_boot_binman_embed_sm elf_sections \
-	elf_sections_tee blob_syms.bin dummy-rsa-engine.so
+	elf_sections_tee blob_syms.bin dummy-rsa-engine.so openssl-engine-supported
 
 all: $(TARGETS)
 
@@ -89,6 +89,9 @@ elf_sections: elf_sections.c
 elf_sections_tee: CFLAGS += $(LDS_EFL_SECTIONS_TEE)
 elf_sections_tee: elf_sections_tee.c
 
+openssl-engine-supported: $(SRC)openssl-engine-supported.c
+	$(CC) -fPIC -o $@ $<
+
 dummy-rsa-engine.so: $(SRC)fit/dummy-rsa-engine.c
 	$(CC) -fPIC -shared -lcrypto -lssl -o $@ $<
 
diff --git a/tools/binman/test/openssl-engine-supported.c b/tools/binman/test/openssl-engine-supported.c
new file mode 100644
index 000000000000..5be677fdead9
--- /dev/null
+++ b/tools/binman/test/openssl-engine-supported.c
@@ -0,0 +1,11 @@
+// SPDX-License-Identifier: GPL-2.0+
+#include "../../../include/u-boot/openssl-engine.h"
+
+int main(void)
+{
+#ifdef OSSL_ENGINE_SUPPORTED
+	return 0;
+#else
+	return 1;
+#endif
+}

-- 
2.56.1

