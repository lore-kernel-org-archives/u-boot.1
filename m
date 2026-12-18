Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4AAB606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 14:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=eFjIBzWX
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 425448237E;
	Fri, 18 Dec 2026 14:20:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SfHLx00ah-s3; Fri, 18 Dec 2026 14:20:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0494E823CB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797603604;
	b=LKl2lnsWaDgDlxSnf0s0r9p6DQOBivSi3cmp9H7drwpfEAaeVn+mGId4291VQsozb0gJ
	 pQir5LEAn8cNa9kEV0UAK5ydrPzTtlTn3f2l0KuEXONEyeBFsD5F3lULt7MuqK2vtep2/
	 Y4R5n5Yq5O67R1LsAyDBYe45Kz441NWOIEjK/TxR9FslsAV+ya0KEmo4qxqvVSiUBkKI4
	 SXAnAE/HRPiDsE8jQreKjNCYGdC85E+SBILV+atjEexB06LruaHQWFta2DnE9sWPo6OMe
	 j3POIPOdsPSnKGHKbZWeq33uJH6glWlXwQI5lYNCXmS3DeBa+cYWqNEoruFZZ53L38g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797603604;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:From:
	 To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=VgUJc6oBTOInGWz6sOlpbI40CrWa9dMYizpnPmd/WXs=;
	b=QZKW5Tj6HzNoXYMneNf9qfjQFlPMmgKB2V5dTWRHBAFwVzOceTUQvRfo63Cd4z2RC9zl
	 sW1LUHlqjU5cMeyaqrejhxFQk7il2JIrEpjhbRlhUqV7wR9eaD1APFIRhswcBLsCHIdze
	 sx+Xinv/Hdh8RXdf4PTPVvu0vBeCynKp0xVAhlmSpkeqy3zu0xlwW8CDbsjxR8JvQDxeW
	 POg04FdrVlqfXI4oUKUIqJOJOftpXcdOBePTJl6niY6hcWYE6o6Y80ADSmWi9omdIYJkf
	 7wXFpXLpPghB7WX1Il+gApQS7VOms73rKhO5opSMgQ2yz22FrNMq3lH6+DhQHWoCqZg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797603604;
	bh=VgUJc6oBTOInGWz6sOlpbI40CrWa9dMYizpnPmd/WXs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eFjIBzWXiIZyCpMGnXGoW3li/LJl3v3YIZvxcUHd29UdPAtC05u6paQx/dq+pXAYV
	 P9hTHkMHf0NTDPV0//fRQB4veOPJmljup8QmaTTC9qUmRlP3zRRgWPT53b/+9nTwz1
	 IMppgL0mTFMnQfDwksDzA74CaT9MBHlRFeWvU/Hw6hbexVkmZzZvY4N52Iy2VxIUHT
	 iIuS6DpiWzz9XWszhY1AIZ5DvuCtjKi7ZN+8S4gttDlPtLBtFgoIR9N6CBmhZl7iho
	 vPO6NkSM+fmRXjBIrgYH/3fpjgJeIDGoZOs6GamBmzTm0jFMwIISSJqirVeAN0jpR1
	 RSgjCpdhTk/Bw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0494E823CB;
	Fri, 18 Dec 2026 14:20:04 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id F00BD25C
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D62D2402F5
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B041j22WcwBZ for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 13:56:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1C26940128
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=46.4.11.11
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=46.4.11.11;
 helo=nbd.name; envelope-from=john@phrozen.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=phrozen.org
Received: from nbd.name (nbd.name [46.4.11.11])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1C26940128
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:56 +0000 (UTC)
Received: from [2a04:4540:1403:8cfc:d688:c316:b1ca:69e2] (helo=bertha10..)
 by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
 (Exim 4.96) (envelope-from <john@phrozen.org>) id 1xeY1N-00ASNf-1G;
 Fri, 18 Dec 2026 14:29:17 +0100
From: John Crispin <john@phrozen.org>
To: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Lukasz Majewski <lukma@nabladev.com>, Tom Rini <trini@konsulko.com>,
 Vignesh R <vigneshr@ti.com>
Cc: Adam Ford <aford173@gmail.com>, Alexey Charkov <alchark@flipper.net>,
 Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>,
 Andre Przywara <andre.przywara@arm.com>,
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 Anton Ivanov <anton@binarly.io>, Aristo Chen <aristo.chen@canonical.com>,
 Billy Tsai <billy_tsai@aspeedtech.com>,
 Carlo Caione <ccaione@baylibre.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Charles Perry <charles.perry@microchip.com>,
 Chen Huei Lok <chen.huei.lok@altera.com>,
 Daniel Golle <daniel@makrotopia.org>,
 David Lechner <dlechner@baylibre.com>,
 Felix Moessbauer <felix.moessbauer@siemens.com>,
 Guodong Xu <guodong@riscstar.com>, Heiko Schocher <hs@nabladev.com>,
 Honbo He <hehongbo918@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Johan Jonker <jbx6244@gmail.com>,
 Josef Schlehofer <pepe.schlehofer@gmail.com>,
 Junhui Liu <junhui.liu@pigmoral.tech>,
 Leo Yu-Chi Liang <leo.liang@sifive.com>, Linus Walleij <linusw@kernel.org>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Marek Vasut <marex@nabladev.com>, Michael Srba <Michael.Srba@seznam.cz>,
 Michal Simek <michal.simek@amd.com>,
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
 Patrice Chotard <patrice.chotard@foss.st.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Rayagonda Kokatanur <rayagonda.kokatanur@broadcom.com>,
 Ryan Chen <ryan_chen@aspeedtech.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>,
 Tomas Paukrt <tomaspaukrt@email.cz>, u-boot@lists.u-boot-project.org,
 Yao Zi <me@ziyao.cc>, Yixun Lan <dlan@kernel.org>,
 Zhuxu Ran <zhuxu_ran@zohomail.com>
Subject: [PATCH 16/16] doc: board: add the Grandstream HT813
Date: Fri, 18 Dec 2026 14:28:59 +0100
Message-Id: <20261218132859.1113365-17-john@phrozen.org>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218132859.1113365-1-john@phrozen.org>
References: <20261218132859.1113365-1-john@phrozen.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 18 Dec 2026 14:19:24 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Describe the boot sequence of the DSP Group DVF99 mask ROM, the flash
layout, the build, the installation and the recovery over XMODEM.

Signed-off-by: John Crispin <john@phrozen.org>
---
 doc/board/grandstream/ht813.rst | 101 ++++++++++++++++++++++++++++++++
 doc/board/grandstream/index.rst |   9 +++
 doc/board/index.rst             |   1 +
 3 files changed, 111 insertions(+)
 create mode 100644 doc/board/grandstream/ht813.rst
 create mode 100644 doc/board/grandstream/index.rst

diff --git a/doc/board/grandstream/ht813.rst b/doc/board/grandstream/ht813.rst
new file mode 100644
index 00000000000..327250461a6
--- /dev/null
+++ b/doc/board/grandstream/ht813.rst
@@ -0,0 +1,101 @@
+.. SPDX-License-Identifier: GPL-2.0+
+
+Grandstream HT813
+=================
+
+The HT813 is an analogue telephone adapter with one FXS port and one FXO
+port.
+
+Hardware
+--------
+
+- SoC: DSP Group DVF99 (ARM926EJ-S)
+- RAM: 32 MiB SDR SDRAM at 0xc8000000
+- Flash: 16 MiB SPI NOR (Eon EN25QX128A) on the QSPI controller
+- Ethernet: Realtek RTL8304MB switch with two ports
+- Console: UART1, 115200 8N1
+
+Boot sequence
+-------------
+
+The mask ROM of the DVF99 reads a boot image from offset 0 of the SPI
+flash. The image has a DSP Group image header. The ROM loads the payload
+to the on-chip RAM at 0x08000000 and starts it. The on-chip RAM limits
+the payload to 15764 bytes.
+
+The ROM passes three values in the registers r0 to r2: a version, the
+address of a table of ROM functions and the boot selector. The table
+holds functions that read the boot device, compute a CRC32, receive an
+image on XMODEM and wait.
+
+The U-Boot SPL is that payload. It does these steps:
+
+1. It sets the core voltage and starts the PLLs.
+2. It starts the SDRAM controller.
+3. It reads the U-Boot image from flash offset 0x20000 through the ROM
+   function. The U-Boot image has the same header as the SPL image.
+4. It starts U-Boot at the load address of the header.
+
+If the U-Boot image in flash is not valid, the SPL waits for a U-Boot
+image on XMODEM.
+
+Flash layout
+------------
+
+========== ========== ===========================================
+Offset     Size       Content
+========== ========== ===========================================
+0x000000   0x004000   SPL with a DSP Group image header
+0x004000   0x00c000   factory data of the vendor
+0x010000   0x010000   configuration data of the vendor firmware
+0x020000   0x040000   U-Boot with a DSP Group image header
+0x060000   0xf5e000   firmware, a FIT image
+0xfbe000   0x002000   U-Boot environment
+========== ========== ===========================================
+
+Build
+-----
+
+.. code-block:: console
+
+   export CROSS_COMPILE=<arm toolchain prefix>
+   make grandstream_ht813_defconfig
+   make
+
+The build writes two files:
+
+- ``u-boot-spl-dspg.bin``: the SPL with its image header
+- ``u-boot-dspg.bin``: U-Boot with its image header
+
+binman makes both files with ``mkimage -T dspgimage``.
+
+Installation
+------------
+
+Write ``u-boot-spl-dspg.bin`` to flash offset 0 and ``u-boot-dspg.bin`` to
+flash offset 0x20000. From a U-Boot prompt with the two files in memory:
+
+.. code-block:: console
+
+   sf probe
+   sf update <address of the SPL file> 0x0 <size>
+   sf update <address of the U-Boot file> 0x20000 <size>
+
+Recovery
+--------
+
+If the ROM finds no valid image in flash, it waits for an image on
+XMODEM on UART1. The ROM does the same when its boot selector names the
+UART.
+
+1. Send ``u-boot-spl-dspg.bin`` with XMODEM. The ROM starts the SPL.
+2. The SPL prints ``send U-Boot with XMODEM``. Send ``u-boot-dspg.bin``
+   with XMODEM. The SPL starts U-Boot.
+3. Write both files to flash as the section Installation describes.
+
+Boot of the firmware
+--------------------
+
+The default boot command reads a FIT image from flash offset 0x60000 and
+starts it with ``bootm``. The board has no block device, so standard boot
+is not in use.
diff --git a/doc/board/grandstream/index.rst b/doc/board/grandstream/index.rst
new file mode 100644
index 00000000000..de7061bb5b7
--- /dev/null
+++ b/doc/board/grandstream/index.rst
@@ -0,0 +1,9 @@
+.. SPDX-License-Identifier: GPL-2.0+
+
+Grandstream
+===========
+
+.. toctree::
+   :maxdepth: 2
+
+   ht813
diff --git a/doc/board/index.rst b/doc/board/index.rst
index cc1d181a8e1..a54d039980c 100644
--- a/doc/board/index.rst
+++ b/doc/board/index.rst
@@ -31,6 +31,7 @@ Board-specific doc
    emulation/index
    gateworks/index
    google/index
+   grandstream/index
    highbank/index
    hisilicon/index
    htc/index
-- 
2.34.1

