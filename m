Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E0A4606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 12:58:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0yVxZdxq;
	dkim=pass (2048-bit key) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=FbfBSdxH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4A5B781EDA;
	Thu, 10 Dec 2026 12:58:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d-MnaMHyr4UU; Thu, 10 Dec 2026 12:58:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 19A3E81EA1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796907487;
	b=QwRDVE/x6l2DJj4nZxu9FV2MlCM4NNJQwwFNqOSPUaknFxQ8DGMkQiM78QTrM2SmhErz
	 jutwFebB+7i9sDmZ6ElIMC2iFGMsE3xy+kfYHmQrw1VA5kQn7nrmeM4/B8JtjGTjTWTA+
	 tiA85mOU5RO01cfx8IUGoQCFScaoakj9D/D7tYyPh/F2kzUgjaomoXeIXyEtwVLsLEEZ1
	 wlo8lD64CJoetrh8ZXo4Npk29evm3wANkmkIVc61g9N7WLO+CKVIcV6tbxzXd7Bj7GZXJ
	 gSG5BP6NuKezBKvhxR2jg9EYOGIhFMz3W4zsZ5vejC0ybX/fooC+lezClUqdWlSH+yA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796907487;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Virus-Scanned:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=a/TZG4xb0WWJFB8X8VNCckCMfoxyJ00Nt4Gs/7cGfs0=;
	b=JS3Ss9FYgzeYO3EU9tRDGVFLjfL4Uqk2CgKU9SMZnK3ENgFWymKLl3/h3zxdFyroibfx
	 ZAxPCaGkl+66aF1pvujxEtnV9tYAq0KBqDe2lsPGkofJYw3/G5WXFgrJM88uI0qZ+aiOE
	 sodaKL5r5SrvU+4WhGBH7ROc3qgq+rSw1ZVHvXumdls1H16eYxggq02IpthXaImP6Fdmw
	 c8FkEq5pRX0F2/p0ReE+rPVBmGL8X7U+ASKWQFJHnLIb5HQJNNQtppTgnA5H9I+16Ouuq
	 B7WRqI/IwvPCFB3zUHihwttEeTS0xZYI/Uq8vS/MbFB5ZE4wIiLxe0ZN/O+hBhd8A4w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796907487;
	bh=a/TZG4xb0WWJFB8X8VNCckCMfoxyJ00Nt4Gs/7cGfs0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0yVxZdxq9fP06t9hB4BjMFRrCvCZcXmF8GUqygY+bdoJ7XSlHMEJF6lcyN/td9EWA
	 U3oJFZ1uDUJnq1A2eq8HTmSyzWPTF4gBbJc/9T1NNHhxU65WSXSwiaU4stEZpZQ/cf
	 MWJ+D/1q89i3yHdDqm4EK1mnVXg4rqAIrFkTORNht7PwjkJWT8F8yrkWLZKqI6p8m1
	 YUwdIV1zguZt0y2gR84jnXkzbjDPH35Lb7gTK5gVNOo0oePFglXkW2i1d5OpF6qPnx
	 FMRadl+lp+PcvP1xTEPAU8yh2owVBfLiXgWPsjwaZ0uILCq0/B2KEnAY9FDVPgLdhA
	 ct0qqM5w/LHFg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 19A3E81EA1;
	Thu, 10 Dec 2026 12:58:07 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id B7AE7478
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 12:58:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A937D40AF1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 12:58:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NNwlQNyEvDFk for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 12:58:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3EF1E40BBC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=188.40.3.216
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=188.40.3.216;
 helo=www537.your-server.de; envelope-from=max.merchel@ew.tq-group.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=ew.tq-group.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=ew.tq-group.com header.i=@ew.tq-group.com
 header.a=rsa-sha256 header.s=default2602 header.b=FbfBSdxH
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3EF1E40BBC
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 12:58:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=ew.tq-group.com; s=default2602; h=Cc:To:In-Reply-To:References:Message-Id:
 Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID;
 bh=a/TZG4xb0WWJFB8X8VNCckCMfoxyJ00Nt4Gs/7cGfs0=; b=FbfBSdxHt/+qDrxFsrrg5JupxU
 u8/NqbkL5pF7kGGDR+hPdjYID52BFTw/LuCzEX7Gq0MCMzYQvlEoBwYwxYGvtY9WuBEkZHbFiBTEP
 l/cSFFFiCn8zgxMMs0funjqiWREJ3mAurgJCsxv2SKbOWr1FVfkyeY2mf/WvrPJR1jnO4/3SYP1al
 090ng9spQrQ2y0GeIIYY3uZ40hj66QbmVNjR5qnmUbvM6W33OyUVLrdKACkBq4mmzTwECgIM1Y3pi
 Gck896h6uHxq+FPQlQTPQX0V39Ile42WZzryrN5S+PPXjI0tgvyRXvuY6YsQQfUJ70WZla4kTEVEU
 P5rtfEbQ==;
Received: from sslproxy03.your-server.de ([88.198.220.132])
 by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (Exim 4.96.2) (envelope-from <Max.Merchel@ew.tq-group.com>)
 id 1xbdig-000Gvr-2A; Thu, 10 Dec 2026 13:57:57 +0100
Received: from localhost ([127.0.0.1])
 by sslproxy03.your-server.de with esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (Exim 4.96) (envelope-from <Max.Merchel@ew.tq-group.com>)
 id 1xbdif-000O7g-1N; Thu, 10 Dec 2026 13:57:57 +0100
From: Max Merchel <Max.Merchel@ew.tq-group.com>
Date: Thu, 10 Dec 2026 13:57:49 +0100
Subject: [PATCH v2 3/3] doc: board: Add TQMa6 README
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-tqma6-uuu-v2-3-611aaa9820cc@ew.tq-group.com>
References: <20261210-tqma6-uuu-v2-0-611aaa9820cc@ew.tq-group.com>
In-Reply-To: <20261210-tqma6-uuu-v2-0-611aaa9820cc@ew.tq-group.com>
To: u-boot@lists.u-boot-project.org, u-boot@ew.tq-group.com
Cc: Tom Rini <trini@konsulko.com>, Paul Gerber <Paul.Gerber@tq-group.com>, 
 Markus Niebel <Markus.Niebel@ew.tq-group.com>, 
 Max Merchel <max.merchel@ew.tq-group.com>, 
 Alexander Feilke <alexander.feilke@ew.tq-group.com>, 
 Max Merchel <Max.Merchel@ew.tq-group.com>
X-Mailer: b4 0.14.3
X-Virus-Scanned: Clear (ClamAV 1.4.7/28207/Thu Dec 10 07:26:00 2026)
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

- Convert the old documentation to RST format
- Add basic hardware information
- Add important notes on using USB Ethernet
- Add a link to the TQ Support Wiki for further information

Signed-off-by: Max Merchel <Max.Merchel@ew.tq-group.com>
---
 board/tq/tqma6/README  |  38 ------------------
 doc/board/tq/index.rst |   1 +
 doc/board/tq/tqma6.rst | 102 +++++++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 103 insertions(+), 38 deletions(-)

diff --git a/board/tq/tqma6/README b/board/tq/tqma6/README
deleted file mode 100644
index bd2466c60a2..00000000000
--- a/board/tq/tqma6/README
+++ /dev/null
@@ -1,38 +0,0 @@
-U-Boot for the TQ-Systems TQMa6 modules
-
-This file contains information for the port of
-U-Boot to the TQ-Systems TQMa6 modules.
-
-1. Boot source
---------------
-
-The following boot source is supported:
-
-- SD/eMMC
-- SPI NOR
-
-2. Building
-------------
-
-To build U-Boot for the TQ-Systems TQMa6 modules:
-
-	make tqma6<x>_<baseboard>_<boot>_config
-	make
-
-x is a placeholder for the CPU variant
-q - means i.MX6Q/D: TQMa6Q (i.MX6Q) and TQMa6D  (i.MX6D)
-dl - means i.MX6DL: TQMa6DL  (i.MX6DL)
-s - means i.MX6S: TQMa6S  (i.MX6S)
-
-baseboard is a placeholder for the boot device
-mmc - means eMMC
-spi - mean SPI NOR
-
-This gives the following configurations:
-
-tqma6q_mba6_mmc_config
-tqma6q_mba6_spi_config
-tqma6dl_mba6_mmc_config
-tqma6dl_mba6_spi_config
-tqma6s_mba6_mmc_config
-tqma6s_mba6_spi_config
diff --git a/doc/board/tq/index.rst b/doc/board/tq/index.rst
index 775957474e7..f1f60181fa5 100644
--- a/doc/board/tq/index.rst
+++ b/doc/board/tq/index.rst
@@ -9,5 +9,6 @@ TQ-Systems
 .. toctree::
    :maxdepth: 2
 
+   tqma6
    tqma6ul
    tqma7
diff --git a/doc/board/tq/tqma6.rst b/doc/board/tq/tqma6.rst
new file mode 100644
index 00000000000..cb4dc9e0146
--- /dev/null
+++ b/doc/board/tq/tqma6.rst
@@ -0,0 +1,102 @@
+.. SPDX-License-Identifier: GPL-2.0-or-later or CC-BY-4.0
+
+.. Copyright (c) 2014-2026 TQ-Systems GmbH <u-boot@ew.tq-group.com>,
+.. D-82229 Seefeld, Germany.
+
+########################################
+U-Boot for the TQ-Systems TQMa6x modules
+########################################
+
+The following hardware revisions are supported:
+
+Modules:
+
++--------+---------------------+
+| TQMa6x | REV.020x - Rev.040x |
++--------+---------------------+
+
+Mainboards:
+
++--------+----------+
+| MBa6x  | REV.020x |
++--------+----------+
+
+Hardware on TQMa6x SOM
+
+- eMMC (optional)
+- RTC (optional)
+- PMIC
+- SPI-NOR (optional)
+- EEPROM
+- Temperature sensor (optional)
+- RAM (512 MiB / 1 GiB /2 GiB)
+
+Supported hardware on Starterkit MBa6x:
+
+- 2 Ethernet PHY connected to FEC0 / USB
+- SD-card slot
+- UART
+- USB
+
+***************
+Important notes
+***************
+
+MBa6x:
+
+- USB Ethernet (LAN9500 / X12) is only usable after ``usb start`` and with valid MAC in ``eth1addr`` environment variable.
+  - The MAC address can be read from the EEPROM of the MBa6.
+
+***********
+Boot source
+***********
+
+- SD/eMMC
+- USB/SDP (with NXP UUU tool)
+- SPI NOR
+
+********
+Building
+********
+
+To build U-Boot for the TQ-Systems TQMa6 modules:
+
+.. code-block:: bash
+
+	make <som>_<baseboard>_[<boot>_]defconfig
+	make
+
+
+**som**  is a placeholder for the module base variant:
+
++---------+-------------------+------------+------------+
+| SOM     | TQ SOM            | CPU        | RAM size   |
++---------+-------------------+------------+------------+
+| tqma6qp | TQMa6QP / TQMa6DP | i.MX6QP/DP | 1 GiB      |
++---------+-------------------+------------+------------+
+| tqma6q  | TQMa6Q / TQMa6D   | i.MX6Q/D   | 1 / 2 GiB  |
++---------+-------------------+------------+------------+
+| tqma6dl | TQMa6U            | i.MX6DL    | 1 / 2 GiB  |
++---------+-------------------+------------+------------+
+| tqma6s  | TQMa6S            | i.MX6S     | 512 MiB    |
++---------+-------------------+------------+------------+
+
+**baseboard** is a placeholder for the mainboard to compile for:
+
++------+---------+
+| mba6 | MBa6x   |
++------+---------+
+
+**boot** is a optional placeholder for the boot device:
+
++------+-------------+
+|      | SD/eMMC/SPI |
++------+-------------+
+| uuu  | USB/SDP     |
++------+-------------+
+
+************
+Support Wiki
+************
+
+See `TQ Embedded Wiki for TQMa6x <https://support.tq-group.com/en/arm/tqma6x>`_.

-- 
2.53.0

