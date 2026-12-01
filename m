Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A89F606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 16:52:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VQwAhGWi;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BHgBl6D8
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3997B60E15;
	Tue,  1 Dec 2026 16:52:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q0odeSRLBMcp; Tue,  1 Dec 2026 16:52:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 13B6560DBC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796143946;
	b=lLlutgjxg1WpULC3hqIgbbyqNQjHeS552bON+8SUqUEdBivoHRi9nts/WY1bf4irgFjN
	 mRbjeeaPiI1DhlLykuxoGEcTnG3/yDKfTAeMBhSVh/JPgJZ7yzfyarlzuFuv9siWaee/E
	 /TVo71oEoq6UMly/KiBO4QAsJ3FxhnelsnrSAzDq2rBYjFmEh5jVN86pC1u3o3WVo1CK/
	 RARLMMyErzanmJ5VV9nngNo2K8U3W0wjNKm23nO1wHsibZx+8eeoDCHOP+A23tZdIP5O3
	 dWIUlv1C/h3zdOwhkd4XDqkIVoaICA37fO8+BzEKZoWzkQnRQP5rmpTJM9F6tP0GkAA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796143946;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=GzOht0hBJvH5plDWOvIzQwWctpV9We3a8xrQXZunBI4=;
	b=PzzzvXDVAZzG+MUizEOXPu7D64FTw/Z3Vxd0T1eXbmE5eIDhiYfUwUtpw7Bdp6msmXSL
	 /tAMQbUG57Dj66R765i/UlSCGdrwp4yM5Fr0trPY6de3fvewfU1DTcMiAN5x170l3mYkH
	 hvg8lnsYBQSDQmFQ0k3sVuDgfXX2itnZsUNYGrcwyMdpmiNuu4+h74AFJPP9WL9/WO+aX
	 QFCdCDiiNFmC5P7GjlJTAzDIzbk+HKxvdMH7Kz2fhl5cJtJvdk089yPO54j/3kmP+KPXP
	 7bLz+ApqjT9xWZgScsCS4OJzF5UwLVN/uODgfEYQJwnshIAlT8KaTr6PufLTVXtcJMA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796143946;
	bh=GzOht0hBJvH5plDWOvIzQwWctpV9We3a8xrQXZunBI4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VQwAhGWi54UBoZdfLGYPKIOwHtni/M1zAhQilgfgpPxtX4IRFVtFdUrZ70ygYYFoG
	 klGg/XAhh6MJDn0mAe2er5dO8duZcgQM7++U/NUfYro/Am5yzotBNUDXbN3rcweOpO
	 wC8qciANAAzhcpunpCzAq4/QnIB8IpYqKAC54X+tAQt7/jUb0ql/nQDGhOXj8sUURl
	 PrnCxflO0wqrYEtp5VPmj1GqJVxSQGcwOLOVk9aJwHQBSBy7Z5J2goyedPdjW5Pz1c
	 SC9zynEEGGuu6DwqXpXej48LNCYTdkcMr0FhRLDdihUVVE8N65s7mLfE4ouvISILQ7
	 pxhKDafaFS+MA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 13B6560DBC;
	Tue,  1 Dec 2026 16:52:26 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E65BD529
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 16:52:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CC72681141
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 16:52:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tQ0LynY-EKMZ for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 16:52:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2CAEF81139
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::432"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::432; helo=mail-wr1-x432.google.com;
 envelope-from=jpanis@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=BHgBl6D8
Received: from mail-wr1-x432.google.com (mail-wr1-x432.google.com
 [IPv6:2a00:1450:4864:20::432])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2CAEF81139
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 16:52:19 +0000 (UTC)
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-4c84abcb549so1539008f8f.1
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 08:52:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796143937; x=1796748737;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GzOht0hBJvH5plDWOvIzQwWctpV9We3a8xrQXZunBI4=;
 b=BHgBl6D8rZzKxGhQTAXQZvxcqquMTj1xclD5jCP51SgbCFr5os6LwGeZQYATxi9oNR
 szz9qwI9LxCEun860GylTedGaKVz/wgDongQeLTrpPM7cl3egPylk7BFJNEMIjMXA1ZP
 yCZn5KPDP1dc5eR8MGHmDhpsgBooY8e6g8ZcKj3+syjGNsvy+9Wmh1De59HAL0sgwVWz
 Pxzzuis6efddyq2RZx7+QxE8WvkM4sebFetxCQ7lBl8wcdR6QyShH3E4WbTDsoz8Nikc
 H/WoLy20tQ1yq0ddiVc8OBnokS9ImxE7gpCM0IpYzYxz6o49DrNfgSx0Mq9IPiPfEikT
 vxAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796143937; x=1796748737;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=GzOht0hBJvH5plDWOvIzQwWctpV9We3a8xrQXZunBI4=;
 b=IU85uaSdwZzyiInQ93tqButRnkpVyFOObxEpRMDcPGcJvPw60RwDl7yB1dEkbd5fEe
 +VLFE8OuS0Z9Qv/zJsfgQGZYMxqZUSPpLkfwVw6dY0WsD0mGAQI1WfO7KPBuN+eVrCHb
 qdaz52rZeBuZtefGsIoBMx3esyn7Vpg9vLP1+SH7f+M0DRtYsNvE+P/Ywo0K4HR1L6OP
 PVZ3yyfSaPuAt6JZ53gbuPTlvA5m4o7UHhd/8Du85PZ9D+GUSipJY3gkM870rUufT6Tu
 GW/PFVFB7rx9S2GX/3JSJ7O080zm8LRJqS8cuE/5CeO6V3oacwz9tB2OZHExCte2oYCH
 Ecag==
X-Forwarded-Encrypted: i=1;
 AL+hErFDeA9FxkheOcH19UVXMUlrLW2izfeaiDvaRQdpPgNqWuS8W3GGz+cequUfoeAZ/KdzpDwaA4s=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8SWhyvHzE9rYEVCquTmfEa5yfWCkrJAMzlI2vKllvZieZKHMeO
 pmlgD0AW3MD6zDHDbdqavuAAJMH57OgzHdCfd08n3unDM8xg9RoMKNU4AURMC3p5CXM=
X-Gm-Gg: AZFdTZdlp/wlT9jNhsvCWqdZ5KzV6cQxM+kem9RD/ZyCAVxtMURKRcvTQCjVS9n0avy
 YOmO5xOlFVDC8nIglZSAH3nronwWtgdMDnKpYy8U9XJfJdZeuWjnZB11ZTKsYBQR/6gTvqWl/HZ
 AEqugao8PHMEXdiaH/gLUN9Wyi3wb2LBGLArjM8JS2Xmn1cSzbcCRNUGlxHYtiSPsckG4jIAysD
 4fjzhUgA5zgiUcj2i7SLzdOwajx1Fh16icQhZGq6DuxzSTAeI1ekcoYRHtyFpyQQYhBY6ghnaWI
 03TY8hGArQmvYZ7pL1nqFbEB6Z+W9MJZ8wZtR6MQ79p0iB7rt2lCK3ieiKtY7GpVMWDO0AhubEs
 obYceSdkKL+wSTKquUk1wbuEp5Gb2cx/R9anZpeMAlKgT8JbEW7F3S39RT8m0whZvWjI01lX0MP
 qP1mUqNfW5nkslJi+mLWwPUvh+scVUh/P0LyxF/AAxO/BMubOa5Jzftj7CxjQqGvppkzWXZV2vv
 m/2aBWOsac+BWuZs7uVerjRVxFDVntHBdyTfEdEXM7E3fqMVnh3SwNCDjFlEAAMHARiP7LK4NG9
 q6iHBsKwE3fzaNVKDrUvSbBsfx6gXrEL670hDuv7O0IvB3j447S6amCeEn7bJ1fknGEBBzi615o
 HIMqv21pgJ0kZKF4=
X-Received: by 2002:adf:e013:0:20b0:4aa:812f:4cc6 with SMTP id
 ffacd0b85a97d-4abb27274cfmr50656659f8f.22.1796143937611; 
 Tue, 01 Dec 2026 08:52:17 -0800 (PST)
Received: from [127.0.1.1]
 (2a02-842a-9e22-0101-cd64-f814-bce7-9eba.rev.sfr.net.
 [2a02:842a:9e22:101:cd64:f814:bce7:9eba])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4abbd84e661sm66881165f8f.18.2026.12.01.08.52.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:52:17 -0800 (PST)
From: "Julien Panis (TI)" <jpanis@baylibre.com>
Date: Tue, 01 Dec 2026 17:51:26 +0100
Subject: [PATCH 5/6] configs: am57xx: Switch to upstream devicetree
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-v2026-10-next-topic-am45-ofupstream-am5-of-upstream-v1-5-c4a23003593e@baylibre.com>
References: <20261201-v2026-10-next-topic-am45-ofupstream-am5-of-upstream-v1-0-c4a23003593e@baylibre.com>
In-Reply-To: <20261201-v2026-10-next-topic-am45-ofupstream-am5-of-upstream-v1-0-c4a23003593e@baylibre.com>
To: Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>, 
 Jagan Teki <jagan@openedev.com>, u-boot@lists.u-boot-project.org, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>
Cc: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 "Julien Panis (TI)" <jpanis@baylibre.com>, Stefan Roese <sr@denx.de>, 
 Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>, 
 Adam Ford <aford173@gmail.com>, "Andrew F. Davis" <afd@ti.com>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, 
 Chris Packham <judge.packham@gmail.com>, Judith Mendez <jm@ti.com>, 
 Sebin Francis <sebin.francis@ti.com>, 
 "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>, 
 Patrick Delaunay <patrick.delaunay@foss.st.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796143929; l=9205;
 i=jpanis@baylibre.com; s=20230526; h=from:subject:message-id;
 bh=S1vtUe3iCA8L9XZuK5H6AmCqF8GqnSaH2slEGwhSsuw=;
 b=EafwgyyQX7bGvSLqXFuEuyQ3+EfTII8umBtQIGVznzWyQVCSWWrYeatr97idwsR0lq7KTn/mD
 gIuQs0djqdwCWkDkYsU6nVX3WfVDe4jG6+pOgLNS3Qruq2ISbTJn/xs
X-Developer-Key: i=jpanis@baylibre.com; a=ed25519;
 pk=8eSM4/xkiHWz2M1Cw1U3m2/YfPbsUdEJPCWY3Mh9ekQ=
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>

Switch to OF_UPSTREAM using the upstream devicetrees instead of the
uboot ones.

Upstream has all devices below simple-pm-bus and ti,sysc nodes, so a
few more drivers are needed and omap5-u-boot.dtsi needs some fixups.
ipu1_rst and ipu2_rst don't exist upstream.

Signed-off-by: Markus Schneider-Pargmann (TI) <msp@baylibre.com>
Signed-off-by: Julien Panis (TI) <jpanis@baylibre.com>
---
 arch/arm/dts/dra7-ipu-common-early-boot.dtsi |  8 -----
 arch/arm/dts/omap5-u-boot.dtsi               | 49 ++++++++++++++++++++++++++++
 configs/am57xx_evm_defconfig                 | 13 ++++++--
 configs/am57xx_hs_evm_defconfig              | 13 ++++++--
 configs/am57xx_hs_evm_usb_defconfig          | 13 ++++++--
 5 files changed, 82 insertions(+), 14 deletions(-)

diff --git a/arch/arm/dts/dra7-ipu-common-early-boot.dtsi b/arch/arm/dts/dra7-ipu-common-early-boot.dtsi
index afa4595195b9..86afb598caec 100644
--- a/arch/arm/dts/dra7-ipu-common-early-boot.dtsi
+++ b/arch/arm/dts/dra7-ipu-common-early-boot.dtsi
@@ -103,11 +103,3 @@
 &prm {
 	bootph-pre-ram;
 };
-
-&ipu1_rst {
-	bootph-pre-ram;
-};
-
-&ipu2_rst {
-	bootph-pre-ram;
-};
diff --git a/arch/arm/dts/omap5-u-boot.dtsi b/arch/arm/dts/omap5-u-boot.dtsi
index f9c42d1f6321..1589d9f19658 100644
--- a/arch/arm/dts/omap5-u-boot.dtsi
+++ b/arch/arm/dts/omap5-u-boot.dtsi
@@ -21,6 +21,7 @@
 	ocp {
 		bootph-pre-ram;
 
+#ifndef CONFIG_OF_UPSTREAM
 		ocp2scp@4a080000 {
 			compatible = "ti,omap-ocp2scp", "simple-bus";
 			bootph-pre-ram;
@@ -29,6 +30,7 @@
 		ocp2scp@4a090000 {
 			compatible = "ti,omap-ocp2scp", "simple-bus";
 		};
+#endif
 
 		bandgap@4a0021e0 {
 			bootph-pre-ram;
@@ -108,6 +110,53 @@
 	bootph-pre-ram;
 };
 
+#ifdef CONFIG_OF_UPSTREAM
+&prm_core {
+	bootph-pre-ram;
+};
+
+&prm_coreaon {
+	bootph-pre-ram;
+};
+
+&prm_l4per {
+	bootph-pre-ram;
+};
+
+&prm_wkupaon {
+	bootph-pre-ram;
+};
+
+/*
+ * The parent abe_24m_fclk is a ti,divider-clock fed by DPLLs which have no
+ * U-Boot driver. Setting the default parent fails which in turn fails the
+ * probe of l4_per1 and all of its children.
+ */
+&l4per_clkctrl {
+	/delete-property/ assigned-clocks;
+	/delete-property/ assigned-clock-parents;
+};
+
+&l4_cfg {
+	segment@0 {
+		/* OCP2SCP1 */
+		target-module@80000 {
+			ocp2scp@0 {
+				compatible = "ti,omap-ocp2scp", "simple-bus";
+				bootph-pre-ram;
+			};
+		};
+
+		/* OCP2SCP3 */
+		target-module@90000 {
+			ocp2scp@0 {
+				compatible = "ti,omap-ocp2scp", "simple-bus";
+			};
+		};
+	};
+};
+#endif
+
 #else /* OMAP54XX */
 &l4_cfg {
 	segment@0 {
diff --git a/configs/am57xx_evm_defconfig b/configs/am57xx_evm_defconfig
index c94563f7605b..200de4d5c873 100644
--- a/configs/am57xx_evm_defconfig
+++ b/configs/am57xx_evm_defconfig
@@ -4,7 +4,7 @@ CONFIG_TI_COMMON_CMD_OPTIONS=y
 CONFIG_SF_DEFAULT_SPEED=76800000
 CONFIG_DM_GPIO=y
 CONFIG_SPL_DM_SPI=y
-CONFIG_DEFAULT_DEVICE_TREE="am572x-idk"
+CONFIG_DEFAULT_DEVICE_TREE="ti/omap/am572x-idk"
 CONFIG_OMAP54XX=y
 CONFIG_TARGET_AM57XX_EVM=y
 CONFIG_SPL_TEXT_BASE=0x40300000
@@ -13,6 +13,7 @@ CONFIG_SPL=y
 CONFIG_SPL_SPI_FLASH_SUPPORT=y
 CONFIG_SPL_SPI=y
 CONFIG_ARMV7_LPAE=y
+CONFIG_SPL_OPTIMIZE_INLINING=y
 CONFIG_SPL_LOAD_FIT=y
 CONFIG_DISTRO_DEFAULTS=y
 CONFIG_OF_BOARD_SETUP=y
@@ -37,6 +38,7 @@ CONFIG_SPL_FALCON_BOOT_MMCSD=y
 CONFIG_SYS_MMCSD_RAW_MODE_KERNEL_SECTOR=0x1700
 CONFIG_SYS_MMCSD_RAW_MODE_ARGS_SECTOR=0x1500
 CONFIG_SYS_MMCSD_RAW_MODE_ARGS_SECTORS=0x200
+CONFIG_SPL_POWER_DOMAIN=y
 CONFIG_SPL_SPI_LOAD=y
 CONFIG_SYS_SPI_U_BOOT_OFFS=0x40000
 CONFIG_SYS_SPI_KERNEL_OFFS=0x1E0000
@@ -53,7 +55,8 @@ CONFIG_BOOTP_DNS2=y
 CONFIG_CMD_AVB=y
 CONFIG_OF_CONTROL=y
 CONFIG_SPL_OF_CONTROL=y
-CONFIG_OF_LIST="am57xx-beagle-x15 am57xx-beagle-x15-revb1 am57xx-beagle-x15-revc am5729-beagleboneai am572x-idk am571x-idk am574x-idk"
+CONFIG_OF_UPSTREAM=y
+CONFIG_OF_LIST="ti/omap/am57xx-beagle-x15 ti/omap/am57xx-beagle-x15-revb1 ti/omap/am57xx-beagle-x15-revc ti/omap/am572x-idk ti/omap/am574x-idk ti/omap/am571x-idk ti/omap/am5729-beagleboneai"
 # CONFIG_ENV_IS_IN_FAT is not set
 CONFIG_ENV_REDUNDANT=y
 CONFIG_ENV_RELOC_GD_ENV_ADDR=y
@@ -64,10 +67,14 @@ CONFIG_BOOTP_SEND_HOSTNAME=y
 CONFIG_SPL_DM=y
 CONFIG_SPL_DM_SEQ_ALIAS=y
 CONFIG_SPL_SYSCON=y
+CONFIG_SIMPLE_PM_BUS=y
+CONFIG_SPL_SIMPLE_PM_BUS=y
 CONFIG_SPL_OF_TRANSLATE=y
 CONFIG_AHCI=y
 CONFIG_DWC_AHCI=y
+CONFIG_SPL_TI_SYSC=y
 CONFIG_CLK_CDCE9XX=y
+CONFIG_CLK_TI_CTRL=y
 CONFIG_DFU_MMC=y
 CONFIG_DFU_RAM=y
 CONFIG_DFU_SF=y
@@ -94,6 +101,8 @@ CONFIG_PHY_MICREL=y
 CONFIG_PHY_MICREL_KSZ90X1=y
 CONFIG_PIPE3_PHY=y
 CONFIG_OMAP_USB2_PHY=y
+CONFIG_POWER_DOMAIN=y
+CONFIG_TI_OMAP_PRM_POWER_DOMAIN=y
 CONFIG_DM_PMIC=y
 CONFIG_PMIC_PALMAS=y
 CONFIG_DM_REGULATOR=y
diff --git a/configs/am57xx_hs_evm_defconfig b/configs/am57xx_hs_evm_defconfig
index 1429391c0f00..f3faec7ba401 100644
--- a/configs/am57xx_hs_evm_defconfig
+++ b/configs/am57xx_hs_evm_defconfig
@@ -5,7 +5,7 @@ CONFIG_TI_COMMON_CMD_OPTIONS=y
 CONFIG_SF_DEFAULT_SPEED=76800000
 CONFIG_DM_GPIO=y
 CONFIG_SPL_DM_SPI=y
-CONFIG_DEFAULT_DEVICE_TREE="am572x-idk"
+CONFIG_DEFAULT_DEVICE_TREE="ti/omap/am572x-idk"
 CONFIG_OMAP54XX=y
 CONFIG_TI_SECURE_EMIF_REGION_START=0xbdb00000
 CONFIG_TI_SECURE_EMIF_TOTAL_REGION_SIZE=0x02000000
@@ -17,6 +17,7 @@ CONFIG_SPL_SPI_FLASH_SUPPORT=y
 CONFIG_SPL_SPI=y
 CONFIG_ARMV7_LPAE=y
 CONFIG_SYS_MEM_TOP_HIDE=0x2600000
+CONFIG_SPL_OPTIMIZE_INLINING=y
 CONFIG_SPL_LOAD_FIT=y
 CONFIG_DISTRO_DEFAULTS=y
 CONFIG_OF_BOARD_SETUP=y
@@ -36,6 +37,7 @@ CONFIG_SPL_DMA=y
 CONFIG_SPL_FS_LOAD_PAYLOAD_NAME="u-boot.img"
 # CONFIG_SPL_NAND_SUPPORT is not set
 CONFIG_SPL_DM_SPI_FLASH=y
+CONFIG_SPL_POWER_DOMAIN=y
 CONFIG_SPL_SPI_LOAD=y
 CONFIG_SYS_SPI_U_BOOT_OFFS=0x40000
 CONFIG_SPL_YMODEM_SUPPORT=y
@@ -48,7 +50,8 @@ CONFIG_BOOTP_DNS2=y
 CONFIG_CMD_AVB=y
 CONFIG_OF_CONTROL=y
 CONFIG_SPL_OF_CONTROL=y
-CONFIG_OF_LIST="am57xx-beagle-x15 am57xx-beagle-x15-revb1 am57xx-beagle-x15-revc am5729-beagleboneai am572x-idk am571x-idk am574x-idk"
+CONFIG_OF_UPSTREAM=y
+CONFIG_OF_LIST="ti/omap/am57xx-beagle-x15 ti/omap/am57xx-beagle-x15-revb1 ti/omap/am57xx-beagle-x15-revc ti/omap/am572x-idk ti/omap/am574x-idk ti/omap/am571x-idk ti/omap/am5729-beagleboneai"
 # CONFIG_ENV_IS_IN_FAT is not set
 CONFIG_ENV_REDUNDANT=y
 CONFIG_ENV_RELOC_GD_ENV_ADDR=y
@@ -59,10 +62,14 @@ CONFIG_BOOTP_SEND_HOSTNAME=y
 CONFIG_SPL_DM=y
 CONFIG_SPL_DM_SEQ_ALIAS=y
 CONFIG_SPL_SYSCON=y
+CONFIG_SIMPLE_PM_BUS=y
+CONFIG_SPL_SIMPLE_PM_BUS=y
 CONFIG_SPL_OF_TRANSLATE=y
 CONFIG_AHCI=y
 CONFIG_DWC_AHCI=y
+CONFIG_SPL_TI_SYSC=y
 CONFIG_CLK_CDCE9XX=y
+CONFIG_CLK_TI_CTRL=y
 CONFIG_DFU_MMC=y
 CONFIG_DFU_RAM=y
 CONFIG_DFU_SF=y
@@ -89,6 +96,8 @@ CONFIG_PHY_MICREL=y
 CONFIG_PHY_MICREL_KSZ90X1=y
 CONFIG_PIPE3_PHY=y
 CONFIG_OMAP_USB2_PHY=y
+CONFIG_POWER_DOMAIN=y
+CONFIG_TI_OMAP_PRM_POWER_DOMAIN=y
 CONFIG_DM_PMIC=y
 CONFIG_PMIC_PALMAS=y
 CONFIG_DM_REGULATOR=y
diff --git a/configs/am57xx_hs_evm_usb_defconfig b/configs/am57xx_hs_evm_usb_defconfig
index 630b8edc5776..3715e367d6ea 100644
--- a/configs/am57xx_hs_evm_usb_defconfig
+++ b/configs/am57xx_hs_evm_usb_defconfig
@@ -5,7 +5,7 @@ CONFIG_TI_COMMON_CMD_OPTIONS=y
 CONFIG_SF_DEFAULT_SPEED=76800000
 CONFIG_DM_GPIO=y
 CONFIG_SPL_DM_SPI=y
-CONFIG_DEFAULT_DEVICE_TREE="am57xx-beagle-x15"
+CONFIG_DEFAULT_DEVICE_TREE="ti/omap/am57xx-beagle-x15"
 CONFIG_OMAP54XX=y
 CONFIG_TI_SECURE_EMIF_REGION_START=0xbdb00000
 CONFIG_TI_SECURE_EMIF_TOTAL_REGION_SIZE=0x02000000
@@ -18,6 +18,7 @@ CONFIG_ENV_OFFSET_REDUND=0x280000
 CONFIG_SPL_SPI_FLASH_SUPPORT=y
 CONFIG_SPL_SPI=y
 CONFIG_ARMV7_LPAE=y
+CONFIG_SPL_OPTIMIZE_INLINING=y
 CONFIG_SPL_LOAD_FIT=y
 CONFIG_SPL_LOAD_FIT_ADDRESS=0x80200000
 CONFIG_DISTRO_DEFAULTS=y
@@ -38,6 +39,7 @@ CONFIG_SPL_DMA=y
 CONFIG_SPL_FS_LOAD_PAYLOAD_NAME="u-boot.img"
 # CONFIG_SPL_NAND_SUPPORT is not set
 CONFIG_SPL_DM_SPI_FLASH=y
+CONFIG_SPL_POWER_DOMAIN=y
 CONFIG_SPL_SPI_LOAD=y
 CONFIG_SYS_SPI_U_BOOT_OFFS=0x40000
 CONFIG_SPL_YMODEM_SUPPORT=y
@@ -50,7 +52,8 @@ CONFIG_BOOTP_DNS2=y
 CONFIG_CMD_AVB=y
 CONFIG_OF_CONTROL=y
 CONFIG_SPL_OF_CONTROL=y
-CONFIG_OF_LIST="am57xx-beagle-x15 am57xx-beagle-x15-revb1 am57xx-beagle-x15-revc am572x-idk am571x-idk am574x-idk"
+CONFIG_OF_UPSTREAM=y
+CONFIG_OF_LIST="ti/omap/am57xx-beagle-x15 ti/omap/am57xx-beagle-x15-revb1 ti/omap/am57xx-beagle-x15-revc ti/omap/am572x-idk ti/omap/am574x-idk ti/omap/am571x-idk ti/omap/am5729-beagleboneai"
 CONFIG_ENV_OVERWRITE=y
 CONFIG_ENV_IS_IN_MMC=y
 CONFIG_ENV_REDUNDANT=y
@@ -62,8 +65,12 @@ CONFIG_NET_RETRY_COUNT=10
 CONFIG_BOOTP_SEND_HOSTNAME=y
 CONFIG_SPL_DM=y
 CONFIG_SPL_DM_SEQ_ALIAS=y
+CONFIG_SIMPLE_PM_BUS=y
+CONFIG_SPL_SIMPLE_PM_BUS=y
 CONFIG_AHCI=y
 CONFIG_DWC_AHCI=y
+CONFIG_SPL_TI_SYSC=y
+CONFIG_CLK_TI_CTRL=y
 CONFIG_DFU_MMC=y
 CONFIG_DFU_RAM=y
 CONFIG_USB_FUNCTION_FASTBOOT=y
@@ -90,6 +97,8 @@ CONFIG_PHY_MICREL=y
 CONFIG_PHY_MICREL_KSZ90X1=y
 CONFIG_PIPE3_PHY=y
 CONFIG_OMAP_USB2_PHY=y
+CONFIG_POWER_DOMAIN=y
+CONFIG_TI_OMAP_PRM_POWER_DOMAIN=y
 CONFIG_DM_PMIC=y
 CONFIG_PMIC_PALMAS=y
 CONFIG_DM_REGULATOR=y

-- 
2.43.0

