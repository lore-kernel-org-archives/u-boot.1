Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EC31606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 10:27:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=eGwt2N2u;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=Lf5dhamJ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DB6AF81E60;
	Fri, 18 Dec 2026 10:27:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LcxFyKUYn39l; Fri, 18 Dec 2026 10:27:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D34F881E64
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797589657;
	b=JLj2CTg8P/5OOZqSOQo22lpyH+sN4AnD11bKbyAuawXSEut8DdzetVHURVJHOWVpir46
	 Ig4yjEjU0x+S+ttLm8PsVLmawaQoC1A34DsQLsTDCZXla1GlyD0lUVN9W6jKYfmRqnhbQ
	 PAuAwfoIo3tjr6NNnSmnIHsDDHSXLWt8EiooQq3jKwq2gLETr8LJB0l79fdIqE/7jeSjS
	 Z2+AppAjhEq4NH/H3Wdufj8uIRxM8Hc7HYPO/z94fhdOGajU9E9DTEubfzHgI5qEXoz10
	 /LNltuZbc6XzB6NhnwursNkXriDPa1Xc1eM6FBTh1M7UyeX1MDsxFJOjkTyDOO0m2Sw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797589657;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=gZ31ItqZaoYW4QFikM80A7Qq2O9VPaCKTu8qjfvGzRk=;
	b=C+4FBZ+LCiIIuFpAyVprcEqp5m8TXJZZXNjtXmMpTdwYsKbKQnMpNy/LoqDskEs6LduK
	 fVZfGc4Fs5o0LAbcDVdQ2DzVbXqQt0rBcHQwTfrAtwWjmJAYzA893bR+OXxNCDBe10UHF
	 3CGiJ3nM2qaSqT6eX0VXj2pGZajdPGe5aRvEE0qtOOQ2zTDmH08CqqZVkyDsPXm6Kb2aA
	 6FdQ6WKZfZcRbGO9MLOeFoeWeSVKeWNoGw1arPw485JcwB0uLq0Ocao9SRBmfQKHhMZKi
	 YeAneGblSWCKEHJTzc4RACfods4x9LPljv0wULT6jDm+yYjKQWMyPaUX/AJ5rkIorcw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797589657;
	bh=gZ31ItqZaoYW4QFikM80A7Qq2O9VPaCKTu8qjfvGzRk=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=eGwt2N2uK+lsUpD8RcCtGMBDWeCRlCXaHAnbwp+LPYVfMuVJfFTUlXNqacMarPeJL
	 s6KRYLS9leKufP5cHFLd0BHsNiHP15uUg6T+jLw7sM8ByVKmzxjVZpEB355vyYBZnN
	 3trzoV8vX+tGLYLXF3I+fVNdFOAYhiTnwoPMlHFCnyBsA4RZemaP4vx8FPpUtRV41U
	 X9Wcf2oasD+iRF/DxrxNAAQOYPfR3d4CA5y4bVEG3RpPhTa6qGSyvM7GSBK1joag7a
	 zGL1Y6V8eFMHQAJ7DyqGkUonAeYoh2q/AG5nyoO8VOhaMB0nHCjvvii7XVYdT6D80T
	 XfjrCUcmcR4HA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D34F881E64;
	Fri, 18 Dec 2026 10:27:36 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3E10A1BF
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 10:27:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2451640E0B
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 10:27:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M3eSYoq7ITYw for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 10:27:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B25BE40D7F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=80.241.56.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.151;
 helo=mout-p-101.mailbox.org; envelope-from=stefan.roese@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=Lf5dhamJ
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B25BE40D7F
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 10:27:33 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jrP3h2kPhz8vTn;
 Fri, 18 Dec 2026 11:27:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1797589648;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=gZ31ItqZaoYW4QFikM80A7Qq2O9VPaCKTu8qjfvGzRk=;
 b=Lf5dhamJ54cRVajcyu/MnYzKnNjk9OD3Gxv5vwjP3Ftdx1LGQOYOcwaMiTwLnbVEtgUo6R
 qUGVWiHFlQ79zVptQa/PFKAZW9CB+4AXJUOica4iiUuAV9I5FC7I1j3RQLPiSOiGcMycrk
 HdNVInVDrsD6SFjTDBGI39xEreuSPCFjsWPgPPHvAGuyrBp4vtkT2tkw3LEnuKfLK35NpC
 WJmAxOZBIoIjDKzPq+MVUiWWjwbcXDsxbbNLEOmJtmuZ845FbWZn2ZjYx9BNTkktRwujZS
 sNsDSzqnu94sjyNY+FzHXyRo7EejFcz1+XAiI16n6SGQVH9f7ZRRRhKI5hzmmw==
From: Stefan Roese <stefan.roese@mailbox.org>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com
Subject: [PATCH] MAINTAINERS: Update Stefan Roese's email address
Date: Fri, 18 Dec 2026 11:27:26 +0100
Message-ID: <20261218102726.1530380-1-stefan.roese@mailbox.org>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: 3be0e147af543ddc4dc
X-MBO-RS-META: hskrx8fdy4r8kc9sycy6ruo6ww689odx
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Switch the remaining board MAINTAINERS entries from my old DENX
address to my current one, and add a .mailmap entry for the old
address.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Stefan Roese <stefan.roese@mailbox.org>
---
 .mailmap                                           | 1 +
 board/Marvell/db-88f6720/MAINTAINERS               | 2 +-
 board/Marvell/db-88f6820-gp/MAINTAINERS            | 2 +-
 board/Marvell/db-mv784mp-gp/MAINTAINERS            | 2 +-
 board/Marvell/mvebu_armada-37xx/MAINTAINERS        | 2 +-
 board/Marvell/mvebu_armada-8k/MAINTAINERS          | 2 +-
 board/Marvell/openrd/MAINTAINERS                   | 2 +-
 board/altera/cyclone5-socdk/MAINTAINERS            | 2 +-
 board/congatec/conga-qeval20-qa3-e3845/MAINTAINERS | 2 +-
 board/dfi/dfi-bt700/MAINTAINERS                    | 2 +-
 board/ebv/socrates/MAINTAINERS                     | 2 +-
 board/gardena/smart-gateway-at91sam/MAINTAINERS    | 2 +-
 board/gardena/smart-gateway-mt7688/MAINTAINERS     | 2 +-
 board/maxbcm/MAINTAINERS                           | 2 +-
 board/seeed/linkit-smart-7688/MAINTAINERS          | 2 +-
 board/solidrun/clearfog/MAINTAINERS                | 2 +-
 board/sr1500/MAINTAINERS                           | 2 +-
 board/sunxi/MAINTAINERS                            | 2 +-
 board/theadorable/MAINTAINERS                      | 2 +-
 19 files changed, 19 insertions(+), 18 deletions(-)

diff --git a/.mailmap b/.mailmap
index 23179a5b9df1..9cd621840219 100644
--- a/.mailmap
+++ b/.mailmap
@@ -151,6 +151,7 @@ Siva Durga Prasad Paladugu <siva.durga.prasad.paladugu@amd.com> <siva.durga.pala
 Siva Durga Prasad Paladugu <siva.durga.prasad.paladugu@amd.com> <sivadur@xilinx.com>
 Srinivas Goud <srinivas.goud@amd.com> <srinivas.goud@xilinx.com>
 Srinivas Neeli <srinivas.neeli@amd.com> <srinivas.neeli@xilinx.com>
+Stefan Roese <stefan.roese@mailbox.org> <sr@denx.de>
 Stefan Roese <stefan.roese@mailbox.org> <stroese>
 Stefano Babic <sbabic@nabladev.com>
 Stefano Stabellini <stefano.stabellini@amd.com> <stefano.stabellini@xilinx.com>
diff --git a/board/Marvell/db-88f6720/MAINTAINERS b/board/Marvell/db-88f6720/MAINTAINERS
index a27d1c2d64ec..9b7f3131622f 100644
--- a/board/Marvell/db-88f6720/MAINTAINERS
+++ b/board/Marvell/db-88f6720/MAINTAINERS
@@ -1,5 +1,5 @@
 DB_88F6720 BOARD
-M:	Stefan Roese <sr@denx.de>
+M:	Stefan Roese <stefan.roese@mailbox.org>
 S:	Maintained
 F:	board/Marvell/db-88f6720/
 F:	include/configs/db-88f6720.h
diff --git a/board/Marvell/db-88f6820-gp/MAINTAINERS b/board/Marvell/db-88f6820-gp/MAINTAINERS
index f5649400ec6e..510b4ea006a3 100644
--- a/board/Marvell/db-88f6820-gp/MAINTAINERS
+++ b/board/Marvell/db-88f6820-gp/MAINTAINERS
@@ -1,5 +1,5 @@
 DB_88F6820_GP BOARD
-M:	Stefan Roese <sr@denx.de>
+M:	Stefan Roese <stefan.roese@mailbox.org>
 S:	Maintained
 F:	board/Marvell/db-88f6820-gp/
 F:	include/configs/db-88f6820-gp.h
diff --git a/board/Marvell/db-mv784mp-gp/MAINTAINERS b/board/Marvell/db-mv784mp-gp/MAINTAINERS
index a095f898d400..ea740b0afdb5 100644
--- a/board/Marvell/db-mv784mp-gp/MAINTAINERS
+++ b/board/Marvell/db-mv784mp-gp/MAINTAINERS
@@ -1,5 +1,5 @@
 DB_MV784MP_GP BOARD
-M:	Stefan Roese <sr@denx.de>
+M:	Stefan Roese <stefan.roese@mailbox.org>
 S:	Maintained
 F:	board/Marvell/db-mv784mp-gp/
 F:	include/configs/db-mv784mp-gp.h
diff --git a/board/Marvell/mvebu_armada-37xx/MAINTAINERS b/board/Marvell/mvebu_armada-37xx/MAINTAINERS
index e96499e1612d..51c6e47b664a 100644
--- a/board/Marvell/mvebu_armada-37xx/MAINTAINERS
+++ b/board/Marvell/mvebu_armada-37xx/MAINTAINERS
@@ -1,5 +1,5 @@
 MVEBU_DB_88F3720 BOARD
-M:	Stefan Roese <sr@denx.de>
+M:	Stefan Roese <stefan.roese@mailbox.org>
 S:	Maintained
 F:	board/Marvell/mvebu_armada-37xx/
 F:	include/configs/mvebu_armada-37xx.h
diff --git a/board/Marvell/mvebu_armada-8k/MAINTAINERS b/board/Marvell/mvebu_armada-8k/MAINTAINERS
index 15660cd17d4f..a5efed05c18d 100644
--- a/board/Marvell/mvebu_armada-8k/MAINTAINERS
+++ b/board/Marvell/mvebu_armada-8k/MAINTAINERS
@@ -1,5 +1,5 @@
 MVEBU_ARMADA_8K BOARD
-M:	Stefan Roese <sr@denx.de>
+M:	Stefan Roese <stefan.roese@mailbox.org>
 S:	Maintained
 F:	board/Marvell/mvebu_armada-8k/
 F:	include/configs/mvebu_armada-8k.h
diff --git a/board/Marvell/openrd/MAINTAINERS b/board/Marvell/openrd/MAINTAINERS
index 8170452b44aa..5a2de55eddab 100644
--- a/board/Marvell/openrd/MAINTAINERS
+++ b/board/Marvell/openrd/MAINTAINERS
@@ -1,5 +1,5 @@
 OPENRD / OPENRD_CLIENT BOARD
-M:	Stefan Roese <sr@denx.de>
+M:	Stefan Roese <stefan.roese@mailbox.org>
 S:	Maintained
 F:	board/Marvell/openrd/
 F:	include/configs/openrd.h
diff --git a/board/altera/cyclone5-socdk/MAINTAINERS b/board/altera/cyclone5-socdk/MAINTAINERS
index ecf1d04f768a..87dd40e6159b 100644
--- a/board/altera/cyclone5-socdk/MAINTAINERS
+++ b/board/altera/cyclone5-socdk/MAINTAINERS
@@ -7,6 +7,6 @@ F:	include/configs/socfpga_cyclone5_socdk.h
 F:	configs/socfpga_cyclone5_defconfig
 
 SOCRATES BOARD
-M:	Stefan Roese <sr@denx.de>
+M:	Stefan Roese <stefan.roese@mailbox.org>
 S:	Maintained
 F:	configs/socfpga_socrates_defconfig
diff --git a/board/congatec/conga-qeval20-qa3-e3845/MAINTAINERS b/board/congatec/conga-qeval20-qa3-e3845/MAINTAINERS
index cceda4f49f90..53bf9d733320 100644
--- a/board/congatec/conga-qeval20-qa3-e3845/MAINTAINERS
+++ b/board/congatec/conga-qeval20-qa3-e3845/MAINTAINERS
@@ -1,5 +1,5 @@
 congatec EVAL20-QA3-E3845
-M:	Stefan Roese <sr@denx.de>
+M:	Stefan Roese <stefan.roese@mailbox.org>
 S:	Maintained
 F:	board/congatec/conga-qeval20-qa3-e3845
 F:	include/configs/conga-qeval20-qa3-e3845.h
diff --git a/board/dfi/dfi-bt700/MAINTAINERS b/board/dfi/dfi-bt700/MAINTAINERS
index a99a7250b8cc..3da94371c736 100644
--- a/board/dfi/dfi-bt700/MAINTAINERS
+++ b/board/dfi/dfi-bt700/MAINTAINERS
@@ -1,5 +1,5 @@
 congatec DFI-BT700
-M:	Stefan Roese <sr@denx.de>
+M:	Stefan Roese <stefan.roese@mailbox.org>
 S:	Maintained
 F:	board/dfi/dfi-bt700
 F:	include/configs/dfi-bt700.h
diff --git a/board/ebv/socrates/MAINTAINERS b/board/ebv/socrates/MAINTAINERS
index e48236fc8fc7..e316869bc3f4 100644
--- a/board/ebv/socrates/MAINTAINERS
+++ b/board/ebv/socrates/MAINTAINERS
@@ -1,5 +1,5 @@
 SOCRATES BOARD
-M:	Stefan Roese <sr@denx.de>
+M:	Stefan Roese <stefan.roese@mailbox.org>
 S:	Maintained
 F:	board/ebv/socrates/
 F:	include/configs/socfpga_socrates.h
diff --git a/board/gardena/smart-gateway-at91sam/MAINTAINERS b/board/gardena/smart-gateway-at91sam/MAINTAINERS
index b115999fda61..954d587ea00d 100644
--- a/board/gardena/smart-gateway-at91sam/MAINTAINERS
+++ b/board/gardena/smart-gateway-at91sam/MAINTAINERS
@@ -1,5 +1,5 @@
 GARDENA_SMART_GATEWAY_AT91SAM BOARD
-M:	Stefan Roese <sr@denx.de>
+M:	Stefan Roese <stefan.roese@mailbox.org>
 S:	Maintained
 F:	board/gardena/smart-gateway-at91sam/
 F:	include/configs/gardena-smart-gateway-at91sam.h
diff --git a/board/gardena/smart-gateway-mt7688/MAINTAINERS b/board/gardena/smart-gateway-mt7688/MAINTAINERS
index f241d5c3a5e5..16d1a5fccdd4 100644
--- a/board/gardena/smart-gateway-mt7688/MAINTAINERS
+++ b/board/gardena/smart-gateway-mt7688/MAINTAINERS
@@ -1,5 +1,5 @@
 GARDENA_SMART_GATEWAY_MT7688 BOARD
-M:	Stefan Roese <sr@denx.de>
+M:	Stefan Roese <stefan.roese@mailbox.org>
 S:	Maintained
 F:	board/gardena/smart-gateway-mt7688
 F:	include/configs/gardena-smart-gateway-mt7688.h
diff --git a/board/maxbcm/MAINTAINERS b/board/maxbcm/MAINTAINERS
index 3c8af2121606..eb3c1fd5d912 100644
--- a/board/maxbcm/MAINTAINERS
+++ b/board/maxbcm/MAINTAINERS
@@ -1,5 +1,5 @@
 MAXBCM BOARD
-M:	Stefan Roese <sr@denx.de>
+M:	Stefan Roese <stefan.roese@mailbox.org>
 S:	Maintained
 F:	board/maxbcm/
 F:	include/configs/maxbcm.h
diff --git a/board/seeed/linkit-smart-7688/MAINTAINERS b/board/seeed/linkit-smart-7688/MAINTAINERS
index 5f24c9cecb57..7bcc1a949c80 100644
--- a/board/seeed/linkit-smart-7688/MAINTAINERS
+++ b/board/seeed/linkit-smart-7688/MAINTAINERS
@@ -1,5 +1,5 @@
 LINKIT_SMART_7688 BOARD
-M:	Stefan Roese <sr@denx.de>
+M:	Stefan Roese <stefan.roese@mailbox.org>
 S:	Maintained
 F:	board/seeed/linkit-smart-7688
 F:	include/configs/linkit-smart-7688.h
diff --git a/board/solidrun/clearfog/MAINTAINERS b/board/solidrun/clearfog/MAINTAINERS
index 6b2d5d1146ea..a26f4c51f69d 100644
--- a/board/solidrun/clearfog/MAINTAINERS
+++ b/board/solidrun/clearfog/MAINTAINERS
@@ -1,5 +1,5 @@
 CLEARFOG BOARD
-M:	Stefan Roese <sr@denx.de>
+M:	Stefan Roese <stefan.roese@mailbox.org>
 S:	Maintained
 F:	board/solidrun/clearfog/
 F:	include/configs/clearfog.h
diff --git a/board/sr1500/MAINTAINERS b/board/sr1500/MAINTAINERS
index ed013a852431..4ec0e47330cb 100644
--- a/board/sr1500/MAINTAINERS
+++ b/board/sr1500/MAINTAINERS
@@ -1,5 +1,5 @@
 SOCFPGA SR1500 BOARD
-M:	Stefan Roese <sr@denx.de>
+M:	Stefan Roese <stefan.roese@mailbox.org>
 S:	Maintained
 F:	board/sr1500/
 F:	include/configs/socfpga_sr1500.h
diff --git a/board/sunxi/MAINTAINERS b/board/sunxi/MAINTAINERS
index 344f52ea3258..27b127ade847 100644
--- a/board/sunxi/MAINTAINERS
+++ b/board/sunxi/MAINTAINERS
@@ -240,7 +240,7 @@ S:	Maintained
 F:	configs/Hummingbird_A31_defconfig
 
 ICnova-A20-SWAC BOARD
-M:	Stefan Roese <sr@denx.de>
+M:	Stefan Roese <stefan.roese@mailbox.org>
 S:	Maintained
 F:	configs/icnova-a20-swac_defconfig
 
diff --git a/board/theadorable/MAINTAINERS b/board/theadorable/MAINTAINERS
index 1e8df93d3799..71981a08c9e6 100644
--- a/board/theadorable/MAINTAINERS
+++ b/board/theadorable/MAINTAINERS
@@ -1,5 +1,5 @@
 THEADORABLE BOARD
-M:	Stefan Roese <sr@denx.de>
+M:	Stefan Roese <stefan.roese@mailbox.org>
 S:	Maintained
 F:	board/theadorable/
 F:	include/configs/theadorable.h
-- 
2.56.1

