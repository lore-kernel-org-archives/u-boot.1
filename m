Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 674EB606A689
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 18:53:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qytC75DJ;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=cjJghTmC
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 44A9183BF4;
	Fri,  4 Dec 2026 18:53:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OenoD8L9iHZy; Fri,  4 Dec 2026 18:53:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A481983AE0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796410411;
	b=jFUlE5BnvMJr/9pRCksof95w+Z6JyawnEFZOdUwcHsDA0H8BIoFopg1MAw7PUL1oj5y+
	 V3q6BudLpLQXO5+/aBUtNQY1s1lQ/bed/dYwyLP7/WdD4WNaJXIJLid+m7N8AgZovcACK
	 lZGBKlLxVSMaS/a9rl35Mp6xTDxh6v5PMqDrF8NHMzlIRixdfgIYfPbs+4YMV5nmMMWBr
	 mwIrKTVdbOp6vE5QwNuawW7g6dQo2N67ysbxI228PgMhZkvvNAUKV4oxKsCF+T1Ed74Qn
	 8Ay9AFaQlFzNlLtSKiybGhBpO9JrjRQbU67tPSnABL0ul68q66bzSS7fs6LAdK0w6ZA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796410411;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=sQESevxg1GrV7qQH7VOH1iZY08toqRyQ6h+FBOdD4JI=;
	b=ZGg+oRvx9AqAvoQQ+xAmZpZN6Q9dB/+1emQcq4BrlBxvXDif8JYthaKyBJ1gsmXAbNy7
	 lDQCv1X8kSzl40pSPyfvaXvI1Z0pYJiv7r0QJFJhwucz6QDxk5OZ9jYweWYmPGmGy9Wp/
	 XG0YRuzHvbPNa/s1W78L2DTlTwVbXFPC1sz7SGdE3htfw8DOg0ZR70Z8I5Smu4TRw/LaB
	 4XOWj4b2OCzV2vniqMYr7AxvkoOKA7B3js7yPelFsE3b56hLAeKNjMLa1cn/owFcUCntf
	 GZ8ZzLGrouMitA3KygGdNY54HaLWHhYD6bZ1EmaWayK7pPg7q47jKKq1f5f9I8WDYxw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796410411;
	bh=sQESevxg1GrV7qQH7VOH1iZY08toqRyQ6h+FBOdD4JI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qytC75DJKqjNkAPPvk8uS4QIFVuD9wuOEm/HTL7iRYlPkESdzaIIWKbx4ExIqrPHt
	 PxhqU0crGqnt39Ok6Pgxw1H2fbWpMTT8Awn4qK4zfME3LbWUAX4DPfm898kzuPAC55
	 YNiIiC7GBEMSgaZoYqFdxKJksWpao/eXSYEk89VINWFTIyF834wGt86kdxMk1yUJPR
	 a8Kk4z2PT09szF1YufdhiCwkcwY2oYa43mJjcxwsjcUwgrGjQERWO4lT5sQdGZCzni
	 O5Mz284v0sP5s+iMUnYHbxAo4iudAzCZ71WjmiGAp0VApoalZUeEJPmb9ODMuAmQQm
	 uHVRhPr7lqApg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A481983AE0;
	Fri,  4 Dec 2026 18:53:31 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0B4BB158
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:53:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E4F39400AC
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:53:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id P5s9wYw0h5l7 for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 18:53:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A766440068
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=45.157.188.11
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=45.157.188.11;
 helo=smtp-bc0b.mail.infomaniak.ch; envelope-from=foss+uboot@0leil.net;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net
 header.a=rsa-sha256 header.s=20231125 header.b=cjJghTmC
Received: from smtp-bc0b.mail.infomaniak.ch (smtp-bc0b.mail.infomaniak.ch
 [45.157.188.11])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A766440068
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:53:22 +0000 (UTC)
Received: from smtp-4-0001.mail.infomaniak.ch (smtp-4-0001.mail.infomaniak.ch
 [10.7.10.108])
 by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jh0xr22BGzTyS;
 Fri,  4 Dec 2026 19:53:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796410399;
 bh=sQESevxg1GrV7qQH7VOH1iZY08toqRyQ6h+FBOdD4JI=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=cjJghTmCXpcJM7CrjhhSEYdpVMvk+bUILyy/JFtNc9933HxtIPdRaaFAkZhAqEi77
 P+7tz4ZKBrUQMexsHviP2gez/K1ruo/OE06HX+blkCoz5Dsjnud2dIrfnrafwy36PL
 cBhcBm5OgVly9B3w6/23wCb4RIoeCrOKIHjxTv03eWjUEMO/dPySn//aRI5DW0gW45
 uXgmB6SPMQSBJWfh1olADhe+EbLAAw8AdqWTVp0Qox9CXIAekk0RX4C4NNJSlRNGep
 4xYmZvkSyWjkZX9kilk3XyqZm7UA9YHG3dbHQbtObOlSvw5wlZx1A6Os599vSlhgCE
 l9bT0NAUMl1jw==
Received: from unknown by smtp-4-0001.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jh0xp48JgzsCS; Fri,  4 Dec 2026 19:53:18 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Fri, 04 Dec 2026 19:53:01 +0100
Subject: [PATCH v2 4/5] binman: test: only run OpenSSL engine tests when
 engines are supported
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-openssl-no-engine-v2-4-b93d0d3f1986@cherry.de>
References: <20261204-openssl-no-engine-v2-0-b93d0d3f1986@cherry.de>
In-Reply-To: <20261204-openssl-no-engine-v2-0-b93d0d3f1986@cherry.de>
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

