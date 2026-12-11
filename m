Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21179606A31D
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 16:54:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=z7ciEwfy;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=f7FfYDwq
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EDA8B40C32;
	Fri, 11 Dec 2026 16:54:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0EgB-igL2POY; Fri, 11 Dec 2026 16:54:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 28B2040744
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797008045;
	b=Qj93OH+o4SsnOv4SINTnGVcnEDtLdeyhzb4MR/tlp7DH8N9rJldyfbGWymp0lo0894r4
	 Rinel2T1HBYDP/AFN7nXp4KD2c++env3UHV6BB2FsJwd7/c263oa0ZT6bzt4v0vPjKTZO
	 jAgqu0g3PplIjjgVUny8kYkBfMct+hiM1vRBzF4MNO7JPkHzUFzHj054eTA6MI/sPuuaw
	 J5rZbJQCQgsGXDPiE1kjaNaRsyEda+mjge/EFj0NFTcppEMbncMQ7pfEmeLxq0DHhufQG
	 vAjFlb3zZQTdTlW3jw2zaAwkZnZkcF1NG/DFiG/87KVw9TIryQEj29N3cdL9nYTS2sA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797008045;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=NM4cAMqD2v2Xr4dhydDMIOpS+ne+FIdLjUVkwpBCzlM=;
	b=cogmHWCKc/0/CZNtCkXSCKQtMHlfbkyxdOfk6whyEpC3D/j4zvmfb5hAUNoNgPihj+Iv
	 98Z1vMyI+pv3HjWnCHx1vZmtBQLtwMX1aoG96dvdQ7PVAGLcbtYenzF0vVQ9GCB3E0xHx
	 92uULtZ0x6d9C+rDaT5M5+O7a77qDdMJmWO/69i62P1EWcG1dAXU0Odb49lt4ZXl36A4s
	 lkaDhSaBRkNm8vIAGVmC0fdrHueRtlgzXJ2fe+SSlwOh5SuiCV5PP14aAjcXXV1ZDt6pt
	 13y1t6NywIJD0/Zy5x6uO2nd1Q71X3tr/pan6/lmZ4ZNKvNSU8Fw312DD4k/G5equJw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797008045;
	bh=NM4cAMqD2v2Xr4dhydDMIOpS+ne+FIdLjUVkwpBCzlM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=z7ciEwfyxoGjcp9yk3B9mc231tJ2iM0654rOVuqwVxY+sEZJTMQR6Y0j6hZDE3+nu
	 p60ajsqXWEdVROwLEfWh/eLWqtuSxRG/tMGGpjvN+rLO+Pw97EWyPsPHIFsI4h8AtG
	 wFxgDqGloH1yPqHEzWRl7/PJp3z2fdl7eIr5M9Zmnm43Pjnm+LfY9WWbD/tTXfkFPv
	 r00F0SiEXyFV67GRj30jI5ANCPW7+oNEsgc1lCBUI4YDD8mx5VpgaAwNvzfPk5LgqD
	 U4cMavHviDxwUKdtxR9Lh7sLj0Y5GXrIjVLOZe6xLawRDEOz8sQ99bas7/DW6wh0GY
	 28YaTvaBLzflQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 28B2040744;
	Fri, 11 Dec 2026 16:54:05 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 434BFCC4
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 16:53:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 27D22812C3
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 16:53:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n9eBPUB12j-x for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 16:53:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F1025812FA
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c33"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c33; helo=mail-oo1-xc33.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=f7FfYDwq
Received: from mail-oo1-xc33.google.com (mail-oo1-xc33.google.com
 [IPv6:2607:f8b0:4864:20::c33])
 by smtp1.osuosl.org (Postfix) with ESMTPS id F1025812FA
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 16:53:57 +0000 (UTC)
Received: by mail-oo1-xc33.google.com with SMTP id
 006d021491bc7-70b875f6f13so1276494eaf.0
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 08:53:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797008037; x=1797612837;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NM4cAMqD2v2Xr4dhydDMIOpS+ne+FIdLjUVkwpBCzlM=;
 b=f7FfYDwqVKmPahlAXRpPoyB6N540t+4iI/rQ/ffInbd8mKq0I5ysORVqeAF26Q1rIr
 13CO5XyJ8fSeW5KOUV9RFZnjgxeu0ph14zENHD1FgKVik5+Pq5piHOUC6PAnbH5pOE6q
 37aIS+fdRVDDpbzX9FGUzT128NuC0I54aJWJhmBn7HsOajjIACwOXw+akv3xo4RV9/dB
 EG6iXXF/Xd7qT8nFMdVDf0dha4MepkKrlB/dCg5jt4H1njwKC5MyLWKYeb2xx7iJP/AV
 I88Db94uU9om+asoy0f+OtxgIvgxoQzKhH1Exset2+5Kgwu84UNMwCHEFuB4K5NtJA4B
 v24A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797008037; x=1797612837;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=NM4cAMqD2v2Xr4dhydDMIOpS+ne+FIdLjUVkwpBCzlM=;
 b=tPHvYVt3BD8XPfp1lMZ/SAbdKcjEYM9dm33mz0Vfikmak8uZH+GxosagjKcVdbFxYw
 h+mvJbRwsydQ4mGP31/hVyYp68qj18sfVKq6MvF9gTIzBvAkPzTUDAfKpwA5ia/cdWQB
 FsLaJfqP8GLcnDWLFCnKvBxAZMEhxmsoypM02WPH5plU1zmP06DV4+HIOaaMtcbLe3SF
 J1Wf4TZn0Cy62UW/VSHxpTWSNWmkvprbKiG7TNLV3TKIzftMFEgFsFPxe7LZvHLjdM9I
 TD6s+VtNi9p/aMnl+zXD3NiQelJXMB+DMpr6S62+nzje+XHRoJ5eq48wXFPrlxQ0rDk9
 WDxg==
X-Gm-Message-State: APuU4Z/0Yqk0AVcDLSh0A6jk82rEx2QuXn2LzZYEInKDYqEqeDWQgFZL
 IXA7A5j1UnbBlpwcLDEphPOA3xpYbbT2SH+SpWMALL1tEj1LXDUX1iOU8a21BLKCwRE=
X-Gm-Gg: AZFdTZcwpSFVHdjiLOC5f5TCKfu2vN86I2pvmzwJCam2ohjG9woCyi+OzMmWYyfzpzR
 DW33AZHvuH9+SjyK28JnyNSCi/WhjR2u0Lym36YaQp5w9BKUe67hYmWgSSxpjiBBu2GWRznm93Z
 7JyfliJKGniOoH1SmAVKEhf3BrqHKs2wPlP6dEng2Fnqbzt+8f+UDcs0QKdQwBtSF0FS7R+HB3g
 N5ss+nfWUfpi+iQLVVL9I3gudSDf3KmtmymykjhAvxwdku3q8x/j8Xc7WqLnYEsDX3ajIBX+Xub
 yJwoqE8Mqtg8mstnd682tSuhhJAV21HSiQlREkJi6P9Y4uFyWITBR41NFLw3Yz3D5BQyUxtg4oH
 f1uSpBruzPzJ9F8JIfloeVEabKqI1DKfisZAMDF/3Ge5uFjsKif+iWwxeCaAjuVLA4zYM8uz+vE
 CBLiyJohHfoyoDnegCdh+MpdJFEGv8HESedPIeNO/bcJ293nP2qg1ECnZKHkDVQBrlt8CEOe1Cw
 uqd3Cq343Z50g5dM+ZKZIZ5rLSO0s1RAvqzjfslEw/ONolhYeC2+LgvtG0S4FaxWsaU7lXhBocU
 fhgrOUS5xFQW0l0j3pApl+2ALGCiCm3WnVfARixFyi06q7Xte5coCho=
X-Received: by 2002:a05:6820:f027:b0:6fd:4277:16e7 with SMTP id
 006d021491bc7-71c4cf03896mr2528539eaf.23.1797008036625; 
 Fri, 11 Dec 2026 08:53:56 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:508b:5afc:8cc2:e618])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c507bcca3sm2137715eaf.9.2026.12.11.08.53.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 08:53:56 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
Date: Fri, 11 Dec 2026 10:51:57 -0600
Subject: [PATCH 7/8] board: mediatek: add Banana Pi BPI-R4
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-mt7988-bpi-r4-v1-7-92c9dd8019d9@baylibre.com>
References: <20261211-mt7988-bpi-r4-v1-0-92c9dd8019d9@baylibre.com>
In-Reply-To: <20261211-mt7988-bpi-r4-v1-0-92c9dd8019d9@baylibre.com>
To: Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 Julien Stephan <jstephan@baylibre.com>, 
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>, 
 Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>, 
 Tom Rini <trini@konsulko.com>, Stefan Roese <stefan.roese@mailbox.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Sam Shih <sam.shih@mediatek.com>
Cc: u-boot@lists.u-boot-project.org, David Lechner <dlechner@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3307; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=Ua8YKOxejSOXqrjqWHE9CccNr72T8Qlsut3PY7ZWr0E=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrHCqQsBcm4t6YvpafG1PRTh/fsdRv12ybIkpp5
 ZCvTFb07KWJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxwqkBYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AYlwH/3t+bj0RyGCTaE0BSWTdVUg5vvACwofQu7/d/Tc
 WZsAAQEI8y8/K6E6Whqd6/ifdk6hMsAzU7zmvw2K+e6nakIOufMUptPUusCFSFc9fCq7EmLPmTR
 amuXc8VJj58sgHYCOpWpNjBy3SeTWqm3aLXHQxGm2foLldex3nApP0hunuBoAOjj3fsJAl0b/vD
 rYUfxpZg3dlEXccdCRH8crGDkSH6JXVVQJoKX0nIJtppRF1EFT1XyagjjDHIAWbe5+NN0qSMZtz
 DEP3e3r9PqsT7ex3lkrjYqoPyL9ewt2A12Nqlt8h6Lh05HjFN9q+Jx4eqk0DiL8xaDVyPlEAmLZ
 +ZGs=
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a defconfig for the Banana Pi BPI-R4, using the upstream
devicetree. Add config fragments for the SD card and eMMC variants,
which apply the matching upstream overlay to the control devicetree:

  make mt7988a_bpi_r4_defconfig bpi-r4-sd.config

The defconfig alone is for booting from SPI-NAND, where the MMC
controller is not used.

The environment is not saved anywhere, so that the environment
partition of another U-Boot on the same media is left alone.

Ethernet is not enabled yet, since the driver does not support the
upstream devicetree binding.

Signed-off-by: David Lechner <dlechner@baylibre.com>
---
 board/mediatek/mt7988/MAINTAINERS        |  6 +++++
 board/mediatek/mt7988/bpi-r4-emmc.config |  1 +
 board/mediatek/mt7988/bpi-r4-sd.config   |  1 +
 configs/mt7988a_bpi_r4_defconfig         | 45 ++++++++++++++++++++++++++++++++
 4 files changed, 53 insertions(+)

diff --git a/board/mediatek/mt7988/MAINTAINERS b/board/mediatek/mt7988/MAINTAINERS
index c7e30342e5c..91317e4f776 100644
--- a/board/mediatek/mt7988/MAINTAINERS
+++ b/board/mediatek/mt7988/MAINTAINERS
@@ -4,3 +4,9 @@ S:	Maintained
 F:	board/mediatek/mt7988
 F:	configs/mt7988_rfb_defconfig
 F:	configs/mt7988_sd_rfb_defconfig
+
+BANANA PI BPI-R4
+M:	David Lechner <dlechner@baylibre.com>
+S:	Maintained
+F:	board/mediatek/mt7988/bpi-r4-*.config
+F:	configs/mt7988a_bpi_r4_defconfig
diff --git a/board/mediatek/mt7988/bpi-r4-emmc.config b/board/mediatek/mt7988/bpi-r4-emmc.config
new file mode 100644
index 00000000000..54ebbfb90be
--- /dev/null
+++ b/board/mediatek/mt7988/bpi-r4-emmc.config
@@ -0,0 +1 @@
+CONFIG_OF_UPSTREAM_CONTROL_DT_OVERLAYS="mediatek/mt7988a-bananapi-bpi-r4-emmc"
diff --git a/board/mediatek/mt7988/bpi-r4-sd.config b/board/mediatek/mt7988/bpi-r4-sd.config
new file mode 100644
index 00000000000..fdba49b7ce7
--- /dev/null
+++ b/board/mediatek/mt7988/bpi-r4-sd.config
@@ -0,0 +1 @@
+CONFIG_OF_UPSTREAM_CONTROL_DT_OVERLAYS="mediatek/mt7988a-bananapi-bpi-r4-sd"
diff --git a/configs/mt7988a_bpi_r4_defconfig b/configs/mt7988a_bpi_r4_defconfig
new file mode 100644
index 00000000000..5b3a9e6d79f
--- /dev/null
+++ b/configs/mt7988a_bpi_r4_defconfig
@@ -0,0 +1,45 @@
+CONFIG_ARM=y
+CONFIG_POSITION_INDEPENDENT=y
+CONFIG_ARCH_MEDIATEK=y
+CONFIG_TEXT_BASE=0x41e00000
+CONFIG_SYS_MALLOC_F_LEN=0x4000
+CONFIG_NR_DRAM_BANKS=1
+CONFIG_DM_GPIO=y
+CONFIG_DEFAULT_DEVICE_TREE="mediatek/mt7988a-bananapi-bpi-r4"
+CONFIG_TARGET_MT7988=y
+CONFIG_SYS_LOAD_ADDR=0x46000000
+CONFIG_DEBUG_UART_BASE=0x11000000
+CONFIG_DEBUG_UART_CLOCK=40000000
+CONFIG_DEBUG_UART=y
+CONFIG_SYS_CBSIZE=512
+CONFIG_SYS_PBSIZE=1049
+# CONFIG_BOARD_INIT is not set
+CONFIG_SYS_PROMPT="MT7988> "
+CONFIG_CMD_CLK=y
+CONFIG_CMD_DM=y
+CONFIG_CMD_GPIO=y
+CONFIG_CMD_PWM=y
+CONFIG_CMD_MMC=y
+CONFIG_CMD_MTD=y
+CONFIG_CMD_WDT=y
+CONFIG_DOS_PARTITION=y
+CONFIG_EFI_PARTITION=y
+CONFIG_PARTITION_TYPE_GUID=y
+CONFIG_OF_UPSTREAM=y
+CONFIG_CLK=y
+CONFIG_MMC_HS200_SUPPORT=y
+CONFIG_MMC_MTK=y
+CONFIG_MTD=y
+CONFIG_DM_MTD=y
+CONFIG_MTD_SPI_NAND=y
+CONFIG_PINCTRL=y
+CONFIG_DM_PWM=y
+CONFIG_PWM_MTK=y
+CONFIG_RAM=y
+CONFIG_DM_SERIAL=y
+CONFIG_MTK_SERIAL=y
+CONFIG_SPI=y
+CONFIG_DM_SPI=y
+CONFIG_MTK_SPIM=y
+CONFIG_WDT=y
+CONFIG_WDT_MTK=y

-- 
2.53.0

