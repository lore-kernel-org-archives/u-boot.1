Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF79606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 10:01:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=L9eQCaqK;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gyDdjXw/
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 63303606F6;
	Mon, 21 Dec 2026 10:01:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MNq8oLcQTYUn; Mon, 21 Dec 2026 10:01:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D1B636066F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797847303;
	b=O1LjPbEZi21MK7KZNdErgvyL/JggpbobsoYhU0+Y/vf/QLYQ7eTwil/uUTuu7DsVqSRn
	 UWMXGJGZX+e7Jk7jnC/Ef26+WBQsNvLzfIrcUzuNunuik30ES+52XfbDXde1yD/R+tQ6S
	 bBohWnoT62olL4O3aQDsQz2snvOaikVQR/JY0ZYj89F/eEDV+MAmNTUWitBi0334o9Q80
	 ZGa+xTapL7wASSQ59hNeSl44eoHX/viBy98ryVKT1OlRww4Jq2suqnfCVXcIAQG6qfayX
	 wpoN/y0JkxqrQ0rGjrDAloDqTSDCe5+ur/ZM3GJjrMlPJYX6TGA4g+IGff4pQHjRWtQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797847303;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=AK2toR0yRVUx4lT80S+/PjH6dAiLvnQxDHQ9mnQkTVM=;
	b=dS+2egAckDM00CZxeqbbDX7WuFHn4lYvb0cLdvAfejRbKAjkgVlyAYID+7P80nqJTSC7
	 iOP8/50OH2iLIrXo2qy4l7Vff6xzvYEs+DETVvzREjy9te9y1+E876rW2jWVV07PE4wLQ
	 awmibH6A0Lhoz7k0rhq9Yl3WXGLq9i/Uv+2vlLH0oLhamPcx1BhrBDSataAXGqnq99gFy
	 /rGg12nxoVRIxG4LzHHbX2KZC9mhLf0wwhMv8iqppbgwVlJaZWCaZwiCY813K25LRRMtx
	 ruHYnYG9Q4WeP9yfs0H5TxxYvi+usRzDi7avOaBARP5Q3umKSWKYCz9zvCHmQQ1o4JQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797847302;
	bh=AK2toR0yRVUx4lT80S+/PjH6dAiLvnQxDHQ9mnQkTVM=;
	h=From:To:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=L9eQCaqKETXOKPyesDYordp3KqYvTa5/9qn6JwU6A5xFI6GBK48znJ3ev2q+By4j9
	 CClJiPehkybrUlpGcGkRg51FkmRSK1nDfjSKdXB3jsqQ4RowxN3UabqJKBAj9mve4b
	 ybsuLNeHArl3YHjkH0jY71qrpqxF6i+qT/YOQrYS5P8qqyHoS6QX0tPlIO3Koz0OgX
	 SSlQGY2jkpZr9W5gl6aF898mM30CWH4dy1e2fyS0Ss4MWoHHoJznp9B0P2njDozMQ0
	 NOdXNSdwzb+688lqoUnW6zWB7/1EXC6RWKRyJubYJ7zEN1vFWtsBsXGVoOAsre397f
	 TuMtcaobPRgvg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D1B636066F;
	Mon, 21 Dec 2026 10:01:42 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D4DC4D3
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 08:30:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BAADB40560
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 08:30:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p729F7F4detF for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 08:30:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6937D405C9
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com;
 envelope-from=ansuelsmth@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=gyDdjXw/
Received: from mail-wr1-x42f.google.com (mail-wr1-x42f.google.com
 [IPv6:2a00:1450:4864:20::42f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6937D405C9
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 08:30:00 +0000 (UTC)
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4ed488691d9so1843144f8f.1
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 00:30:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797841798; x=1798446598;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=AK2toR0yRVUx4lT80S+/PjH6dAiLvnQxDHQ9mnQkTVM=;
 b=gyDdjXw/tAZ+StdvvzKxvW6KweN4fcI0eL7cgIhk1m1PrOQTTLZWJuwN9KOE046jE8
 DXHSjxAC4Hy92rvF6oGyQ7JvZjjqsfs7Gcuueu79aLsdRY+UEitSeIiuW7WjB0irgGe7
 I4eBKcdd8D2KkjwkcT4ZJrlr4BPSwjrBzddwVJanFI/iJPIo/j48nmCKcqoOIGdPK/xx
 e7HKs7tDNyaqVP6sp07/8c1co9vqR714zlzsEHxGqyTII1vu1dWVeJZst2+ICiP3d9VL
 QlW5AVA0E8eMA0xaZWBb3qlokUlD+bB5e45QGWPJaTU4wfnBgWaPgJrj1G1IfpAEYUnh
 pufg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797841798; x=1798446598;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=AK2toR0yRVUx4lT80S+/PjH6dAiLvnQxDHQ9mnQkTVM=;
 b=lrDWWXgOcUuyqGcbpObZlAoUjNG/4o1uSMw+jQa925ff5ymHW2BVnttJTA3PKQQuDJ
 If6FsHKgPVrma+Bu/oEEF0gRKwM32kzyG0HNhe41KRwJ846CBA+hYcjt43lPPmMfYpV5
 azILAw/TvnR4+IVKE8Z24VotAqiLkIlfsMsW/IHtVUT9eEanfqJtibVG8l5YRGMUiV9F
 ydFXmQbO2jLB3QgSkaoWpPI+pjzaVg0p//3bneL3zG764GF7UQk2dBg/U5U8J0sjxm1X
 9uB4vOp/jsK4kUWxASceANJ3qWo000aadVOvMLQ7fqn8t6tvBR6L9VeuqoFVj+WWZrGd
 0bcw==
X-Forwarded-Encrypted: i=1;
 AL+hErGGYz5+kv7ntit/CNDO8GV8r3WsCdKnXXDYCj/VCFM8dcL7ENaHu1U8Xprio4n4Q5V7pDY/hTs=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGz0jGkh53S6m1RiQDaxVF6xSvQm1jOz7ab5IthExsD985/K52O
 NKEouwWsldbxulCiWRyEt15ESlm0loGwfVSiUgYXPbeHsGQy1DmHXxOP
X-Gm-Gg: AZFdTZfF/V1pQKP4GsJCk8dWtw+8gFwH3jn4Kx7tCnPbZQvrkgPfzcmZmFxQ9c7VcBO
 ikx//PY2nUGtPdpxOlR7fSuNwhfYk7TxcCF1btSGMv7nk4pU7fDgl0DwYFKzJX1cz7g4JphAv3p
 /4BTGoOBCpkKgLKvp0Gd3bNjar+HoslUQauS+kFaDUYB9BBrYoadaPQGR9Iyqb1wNSe/Jsruibg
 2mW+U8PLA1/vuenERGPE6b20pD3ZHonnwPbtB2Ge7D04AGAWBmJj/DZ3LP1Y7ey8zDRU4bIJEAc
 qbmVc96+xRAiNXyPb1+x3gMHx62WuKElizSHv7StszYGarJUm3zuXcCg8msmeEoDIVsUk8GCBHq
 1kGv//XF8BAsMxRimeOBecib94O5R0WxNY3RMkfAtdPz72p3yHBJuMmVE18oh0UpOaEKXHUzHXE
 389sOaP9MBUa7mwVx5nBY1gRyjlsAMe1XK/T97zyPsbTDT8ahkGesw9WRWVjEC8P83b0BTFFXuT
 eI5v87XOLcbj/SVKZzgV+Fv8nIkjSKD/VfSAqenxzIOUrVAk1OJnKx6pOejTIlLhKpNj2ckr+sC
 vH1x5pxrSx8TnSoZo63Pp3ebFmrEgC/X3woziGHU+jfMQMx/Dl77egK8Ab3Ua9UrYEkeYaMOScP
 2+Nl3TXrcDTuc0Wp1nd5cTHlOA1+bez5vyTLx7sHLvJRr3fT6bpgfi+Vtdp7lmb22kpf2Iebmdy
 dzBeiFZD2NEXJvvbry5VuQMps=
X-Received: by 2002:adf:ed48:0:b0:4eb:79c2:7d85 with SMTP id
 ffacd0b85a97d-4eee46257c0mr8535704f8f.46.1797841798213; 
 Mon, 21 Dec 2026 00:29:58 -0800 (PST)
Received: from Ansuel-XPS24.localdomain
 (host-80-180-234-241.pool80180.interbusiness.it. [80.180.234.241])
 by smtp.googlemail.com with ESMTPSA id
 ffacd0b85a97d-4efe6eb15bbsm3733564f8f.42.2026.12.21.00.29.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 00:29:57 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Tom Rini <trini@konsulko.com>,
 Marek Vasut <marek.vasut+socfpga@mailbox.org>,
 Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>, Peng Fan <peng.fan@nxp.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Alexey Charkov <alchark@flipper.net>, Michal Simek <michal.simek@amd.com>,
 "Lucien.Jheng" <lucienzx159@gmail.com>,
 Christian Marangi <ansuelsmth@gmail.com>, Ye Li <ye.li@nxp.com>,
 Daniel Golle <daniel@makrotopia.org>,
 Padmarao Begari <padmarao.begari@amd.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Aristo Chen <aristo.chen@canonical.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 "Maxin B. John" <maxin.john@gmail.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Mehmet Fide <mehmet.fide@screeningeagle.com>,
 Philippe Reynes <philippe.reynes@softathome.com>,
 Vincent Jardin <vjardin@free.fr>,
 Ludwig Nussel <ludwig.nussel@siemens.com>,
 Carlo Caione <ccaione@baylibre.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Chen Huei Lok <chen.huei.lok@altera.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Anshul Dalal <anshuld@ti.com>, Johan Jonker <jbx6244@gmail.com>,
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
 =?UTF-8?q?Jo=C3=A3o=20Loureiro?= <joaofl@gmail.com>,
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>,
 Mateus Lima Alves <mateuslima.ti@gmail.com>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>,
 Tan Siewert <tan.siewert@9elements.com>,
 Neha Malcom Francis <n-francis@ti.com>,
 Charles Perry <charles.perry@microchip.com>,
 Sumit Garg <sumit.garg@oss.qualcomm.com>,
 Kuan-Wei Chiu <visitorckw@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Ana Bobillo <anabobillo3@gmail.com>,
 Frieder Schrempf <frieder.schrempf@kontron.de>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Martin Schwan <m.schwan@phytec.de>, u-boot@lists.u-boot-project.org
Subject: [PATCH v14 08/10] doc: dtbinding: Update documentation for Generic
 Firmware loader
Date: Mon, 21 Dec 2026 09:29:17 +0100
Message-ID: <20261221082921.77478-9-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261221082921.77478-1-ansuelsmth@gmail.com>
References: <20261221082921.77478-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 21 Dec 2026 10:01:21 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Update documentation for Generic Firmware loader to YAML schema,
generalize it from FS specific and add new property and example
for FIP loader.

Also add details on the usage of 'phandlepart', 'mtdpart' and 'ubivol'
property.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 doc/device-tree-bindings/misc/fs_loader.txt  |  56 -------
 doc/device-tree-bindings/misc/fw_loader.yaml | 155 +++++++++++++++++++
 2 files changed, 155 insertions(+), 56 deletions(-)
 delete mode 100644 doc/device-tree-bindings/misc/fs_loader.txt
 create mode 100644 doc/device-tree-bindings/misc/fw_loader.yaml

diff --git a/doc/device-tree-bindings/misc/fs_loader.txt b/doc/device-tree-bindings/misc/fs_loader.txt
deleted file mode 100644
index ca0551d1f2bb..000000000000
--- a/doc/device-tree-bindings/misc/fs_loader.txt
+++ /dev/null
@@ -1,56 +0,0 @@
-* File system firmware loader
-
-Required properties:
---------------------
-
-- compatible: should contain "u-boot,fs-loader" or "u-boot,spi-loader"
-- phandlepart: which block storage device and partition the image loading from,
-	       this property is required for mmc, usb and sata. This is unsigned
-	       32-bit array. For example phandlepart=<&mmc_0 1>, meaning use
-	       that MMC0 node pointer, partition 1.
-- mdtpart: which partition of ubi the image loading from, this property is
-	   required for ubi and mounting.
-- ubivol: which volume of ubi the image loading from, this property is required
-	  for ubi and mounting.
-- sfconfig: should only contain "bus number" and "chip selection".
-
-Example of storage device and partition search set for mmc, usb, sata and
-ubi in device tree source as shown in below:
-
-	Example of storage type and device partition search set for mmc, usb,
-	sata and ubi as shown in below:
-	Example for mmc:
-	fs_loader0: fs-loader@0 {
-		bootph-all;
-		compatible = "u-boot,fs-loader";
-		phandlepart = <&mmc_0 1>;
-	};
-
-	Example for usb:
-	fs_loader1: fs-loader@1 {
-		bootph-all;
-		compatible = "u-boot,fs-loader";
-		phandlepart = <&usb0 1>;
-	};
-
-	Example for sata:
-	fs_loader2: fs-loader@2 {
-		bootph-all;
-		compatible = "u-boot,fs-loader";
-		phandlepart = <&sata0 1>;
-	};
-
-	Example for ubi:
-	fs_loader3: fs-loader@3 {
-		bootph-all;
-		compatible = "u-boot,fs-loader";
-		mtdpart = "UBI",
-		ubivol = "ubi0";
-	};
-
-	Example for qspi:
-	fs_loader4: spi-loader@4 {
-		bootph-all;
-		compatible = "u-boot,spi-loader";
-		sfconfig = <0 0>;
-	};
diff --git a/doc/device-tree-bindings/misc/fw_loader.yaml b/doc/device-tree-bindings/misc/fw_loader.yaml
new file mode 100644
index 000000000000..5e8ef710b9fe
--- /dev/null
+++ b/doc/device-tree-bindings/misc/fw_loader.yaml
@@ -0,0 +1,155 @@
+# SPDX-License-Identifier: GPL-2.0+
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/misc/fw_loader.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: U-Boot Generic Firmware Loader
+
+maintainers:
+  - Christian Marangi <ansuelsmth@gmail.com>
+
+description: |
+  Generic firmware loader for loading images from block storage devices
+  (MMC, USB, SATA) and UBI storage.
+
+  The fs-loader loads firmware images, while the fip-loader locates a
+  Firmware Image Package (FIP), optionally at a specified byte offset
+  within the selected partition. The spi-loader instead loads binary
+  at specific offset from raw SPI.
+
+properties:
+  compatible:
+    enum:
+      - u-boot,fs-loader
+      - u-boot,fip-loader
+      - u-boot,spi-loader
+
+  phandlepart:
+    $ref: /schemas/types.yaml#/definitions/uint32-array
+    description: |
+      Specifies the block storage device and partition from which the
+      image is loaded. Required for MMC, USB, and SATA devices.
+
+      The first cell is a phandle to the storage device, and the second
+      cell is the partition number.
+
+  mtdpart:
+    $ref: /schemas/types.yaml#/definitions/string
+    description: |
+      Specifies the MTD partition from which the image is loaded.
+      Required for UBI devices.
+
+  ubivol:
+    $ref: /schemas/types.yaml#/definitions/string
+    description: |
+      Specifies the UBI volume from which the image is loaded.
+      Required when loading from a UBI device.
+
+  partoffset:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    description: |
+      Byte offset within the selected partition where the FIP header
+      is located.
+
+  sfconfig:
+    $ref: /schemas/types.yaml#/definitions/uint32-array
+    description: |
+      Specifies the raw SPI config to acces it.
+
+      The first cell describe the "bus number" and the second the
+      "chip selection".
+
+required:
+  - compatible
+
+oneOf:
+  - required:
+      - phandlepart
+
+    properties:
+      mtdpart: false
+      ubivol: false
+
+  - required:
+      - mtdpart
+      - ubivol
+
+    properties:
+      phandlepart: false
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          enum:
+            - u-boot,fs-loader
+            - u-boot,spi-loader
+    then:
+      properties:
+        partoffset: false
+
+  - if:
+      properties:
+        compatible:
+          enum:
+            - u-boot,fs-loader
+            - u-boot,fip-loader
+    then:
+      properties:
+        sfconfig: false
+
+additionalProperties: false
+
+examples:
+  - |
+    fw_loader0: fs-loader@0 {
+        bootph-all;
+        compatible = "u-boot,fs-loader";
+        phandlepart = <&mmc_0 1>;
+    };
+
+  - |
+    fw_loader1: fs-loader@1 {
+        bootph-all;
+        compatible = "u-boot,fs-loader";
+        phandlepart = <&usb0 1>;
+    };
+
+  - |
+    fw_loader2: fs-loader@2 {
+        bootph-all;
+        compatible = "u-boot,fs-loader";
+        phandlepart = <&sata0 1>;
+    };
+
+  - |
+    fw_loader3: fs-loader@3 {
+        bootph-all;
+        compatible = "u-boot,fs-loader";
+        mtdpart = "UBI";
+        ubivol = "ubi0";
+    };
+
+  - |
+    fw_loader4: spi-loader@0 {
+        bootph-all;
+        compatible = "u-boot,spi-loader";
+        sfconfig = <0 0>;
+    };
+
+  - |
+    fw_loader5: fip-loader@0 {
+        bootph-all;
+        compatible = "u-boot,fip-loader";
+        phandlepart = <&mmc0 0>;
+        partoffset = <0x100>;
+    };
+
+  - |
+    fw_loader6: fip-loader@1 {
+        bootph-all;
+        compatible = "u-boot,fip-loader";
+        mtdpart = "ubi";
+        ubivol = "bl31";
+    };
-- 
2.55.0

