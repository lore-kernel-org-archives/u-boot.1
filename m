Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64F11606A31F
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 22:24:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=If+P44yC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p25f7F8Y
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2996880DF6;
	Mon, 14 Dec 2026 22:24:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XkhbXjfnKta2; Mon, 14 Dec 2026 22:24:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9717680DD7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797287048;
	b=ZKfcxD+VzdwKoH7Fgms9/c36PQXvsGhXvZabddgvQtGwOCwc5nFwknOFuCfgfi9ghbE/
	 bk1mBZ7v9jdz5hTLLbIMvo/+E8myshchYe9AJGSvFJsU8pXy5+G41+Vz5A1sjaZD9/3Oi
	 vzZxc/SI2lrc1QSOJjLIvUhZOcZF+EwgghpB8oCdz1RtYLBn+5ktRbc2LxpJC0cIqu112
	 9lB88abvVYaInHxykG8KpRwueehTz8SirqqpStuOcGyw3uHUARPT29TAxW9MGGWbAB69X
	 5X4RayhUv8pXAiYfBOUV7Z4traZfy2V7zXtlqWCp5uXpU2Tjsgxa8nGGqNSagYiJ7ug==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797287048;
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
	b=DRg8jpL3+2GBQewiueYLQVQAhn5XBWbFtu1rsVHRRGRwRZJUfWU/BLx7lGiF23da45TN
	 og0X/4hxMxPNMvPsbUBXnKwY+PyM7u6Lak/5PezlY8MDkLMUH/dmjsRGIGAckaqMoxsuR
	 FaN6lrV2vuy8CSEdS2xAcS0A2AIO2MaVjCukKolNjNQSP3hr3nn8eRs26RbIg5N8lpR/d
	 phwyio5dszWanBucVQ0x4XPkbwWMgHUhBAGZfRxSsXbv+w67HDkzaxQKJOJvIuRHu5CYz
	 nmgwIsqEKRTpls1uUHDBL0IMx0gvRr5jSp9SVizw4TdzBcbDh6X3DtqUNzTocPvz1Aw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797287048;
	bh=AK2toR0yRVUx4lT80S+/PjH6dAiLvnQxDHQ9mnQkTVM=;
	h=From:To:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=If+P44yCbyONkMu98+yWFccD47VM3o3nP3f0PGcE6PyIUVMyWY+SqmoO//9SlaZSu
	 Qw0oBTdGPn6bF4W9Z1l55ywmsLz3E9d2rITnA9h9hTpcIRqyAAIRKqPrgN+9MBPkEU
	 w4qfUtOZEeIio5StLN2VvErWPJ76wS1ZW9Y/4LR9IWvhECzkBgmFWgtbQoc9rFJatb
	 RI94nsclsJKJQn90oOwbyUpIVAAW5uHFk6Bp9Ky35a343vZ7kyb8DsUEriYy/nK8kt
	 hBSGXYl2Q+WWb08+VGKgUboshPHgzHiWLZAXB0/QMKp1LNSagK1FdQhdw5EL049LQd
	 4UJNSYBSFnO6A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9717680DD7;
	Mon, 14 Dec 2026 22:24:08 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id AD907372
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 18:34:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id AB5C24050A
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 18:34:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tJP1yPcBFIUz for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 18:34:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 588BE40483
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com;
 envelope-from=ansuelsmth@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=p25f7F8Y
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com
 [IPv6:2a00:1450:4864:20::32a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 588BE40483
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 18:34:53 +0000 (UTC)
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4bd882d75dcso3290035e9.0
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:34:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797273292; x=1797878092;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=AK2toR0yRVUx4lT80S+/PjH6dAiLvnQxDHQ9mnQkTVM=;
 b=p25f7F8YGukHn4DSU7XqJ8F8uvCfdfwfwWZG9iIkFkphAQnvkTFBEQWKfNaKP0VyI5
 /G1IHcRqZNMqxQQVvAj99ERUuJoaJeFLp8JfoI9dJ4czcn5FeR/EzGq6f6jPQ0xPZgu1
 Q5ivTnCt2c4MJVfUC5E2kiJW4Cc/Nx9aSgwlwfwRxLRbLciuthC3N/4ZhhsW1hSk+HlC
 g/ENNf9GmOtko6iIlUGsPQwtnw7froBHUoVCoqaezXKSwUkB9QGvQwjbusbtr/b7xCCU
 icVM01oPfX/LmXhRbXmmzISqg697g9Xtp4H1Tz+KVIE7OSBqB1Wr0oummZReOdrN9L0M
 tUKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797273292; x=1797878092;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=AK2toR0yRVUx4lT80S+/PjH6dAiLvnQxDHQ9mnQkTVM=;
 b=SYcMYDbh4Wy4ar1bVm0MLYVOBZ7+ApZ9gSqARdr1jxY0MjJV7W0e8Q6B/iZf8R9yBm
 WPOpE2QFDf5/rjsSrVwBm4zc3Qt0u7xhz8OqIC5cwD0Sgkp3iPFyHdQjbc2micl4bgGX
 lf7Y8gJ9q4tfr1o0XFJeecrOPcRJQ5D7OUu639nCWeVVVcffsQAe7wVflNNuWxjOLKX/
 /O78bP3H4H853ue8AFKj2dmlzlU3KYXQeCY5SLLZR+Lbg5cET11dsJyftr2vzSBaVPUl
 B2rnPTEOIwCbtTc7JtsNqGabvu26ZZfi+/UCos35Ij1d79eXDk4fL6YhfFj1GGaNEkJb
 3qbg==
X-Forwarded-Encrypted: i=1;
 AL+hErHCbpN9uDbGuzmwK9rSjpTjEFAfSbHAmFBoaw2wMYuuzQcZTx/du7EPD5vuWWkvhTbrhMw1cBw=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+UlWLpfadPeDuGaKTTbH/GSR9uWON94NcYqqb+H5ZB5FDNtLbD
 UXPLf1Et0LSNs8RvTGyaYKgUrxdYu9WS7xB1R6xq270QXQdlEr1wxNQ4
X-Gm-Gg: AZFdTZeKFn44C5Ddw4PKf158bwsbZJJpQs3ny4oWefxZevTrhjnJf/VZv/Xec0SGv94
 P5Ib+jSyq4QxJ4XUup5nzLhLJIBvjKI22bBG0IBwKu5sNtPPzFVnRnkkppLm253r0dAkO6GVpH6
 49NOxC3XzLIFFQiSXaaooUeDgaaEFkY7N6cSDfKq/sViCOungd5eMRvEIu/rsttBHszOVCwMGH7
 32CuCICrw2QDXnuhEtth+iK1geOjz225vYnbgBgxBx17RE6p+KD973akTQ7idYXpXSpfHSvvihG
 tLg0CRiNlyL6PkMatt/lnfdPlKkqdmc8lzZnyJe2qVie+r9k5xSLVuaZn9gnTJjl6n2AYpDUaFY
 QpJR3tw9c5CRCSIxvIrF4XwK9oJOdJGTWJ2qPMmJ1RJnkps0ojrFnUdCE2L81Lghg4I+J4LXj4F
 bZ43Z51KVhDA3T3mZBi9+elF8nv+mFr9iahaCHn2hPhnuYJW2JPSSijXx3iDLcq3uLuOZ9Qj0VZ
 dI+Lruk5vkpaVAQU6dG6mC+m4Di8ZCZidwLiJqrnncEKX5g6l/hz9+DGNk2CiMoq4w/qdMvFP1e
 UxYskJX/FSoH79zvDMODC5kRWr2hCpptJnwaTovXvB+TUVK8DQtuRtzf3riW4Uu+ARC3BD4ChJl
 QT6hQqW5RjPB4Px1U6dM/00FR5d+dEWaQ0MOhpRcZ9sqxRkosvcDJ4+M=
X-Received: by 2002:a05:600c:848e:b0:4bc:1d2d:840a with SMTP id
 5b1f17b1804b1-4bd8963c611mr19092835e9.5.1797273292086; 
 Mon, 14 Dec 2026 10:34:52 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it.
 [93.34.92.103]) by smtp.googlemail.com with ESMTPSA id
 5b1f17b1804b1-4bc27bf1a3asm216081365e9.1.2026.12.14.10.34.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 10:34:51 -0800 (PST)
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
 =?UTF-8?q?Jo=C3=A3o=20Loureiro?= <joaofl@gmail.com>,
 Aristo Chen <aristo.chen@canonical.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Pranav Sanwal <pranav.sanwal@amd.com>,
 Mehmet Fide <mehmet.fide@screeningeagle.com>,
 Philippe Reynes <philippe.reynes@softathome.com>,
 Raymond Mao <raymondmaoca@gmail.com>, Vincent Jardin <vjardin@free.fr>,
 Ludwig Nussel <ludwig.nussel@siemens.com>,
 Carlo Caione <ccaione@baylibre.com>, Julien Masson <jmasson@baylibre.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Chen Huei Lok <chen.huei.lok@altera.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Anshul Dalal <anshuld@ti.com>, Johan Jonker <jbx6244@gmail.com>,
 Mateus Lima Alves <mateuslima.ti@gmail.com>,
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>,
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
 Tan Siewert <tan.siewert@9elements.com>,
 Neha Malcom Francis <n-francis@ti.com>,
 Patrice Chotard <patrice.chotard@foss.st.com>, Yao Zi <me@ziyao.cc>,
 Kuan-Wei Chiu <visitorckw@gmail.com>,
 Leo Yu-Chi Liang <leo.liang@sifive.com>,
 Sumit Garg <sumit.garg@oss.qualcomm.com>,
 Charles Perry <charles.perry@microchip.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Ana Bobillo <anabobillo3@gmail.com>,
 Guillaume La Roque <glaroque@baylibre.com>,
 Frieder Schrempf <frieder.schrempf@kontron.de>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Martin Schwan <m.schwan@phytec.de>, u-boot@lists.u-boot-project.org
Subject: [PATCH v13 08/10] doc: dtbinding: Update documentation for Generic
 Firmware loader
Date: Mon, 14 Dec 2026 19:34:09 +0100
Message-ID: <20261214183418.1308958-9-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214183418.1308958-1-ansuelsmth@gmail.com>
References: <20261214183418.1308958-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 22:23:49 +0000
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

