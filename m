Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 668EF606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 23:55:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=B05R1hit;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FwBk8Bw/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D4CAD40DBD;
	Thu,  3 Dec 2026 23:55:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Feuhm_9As9IR; Thu,  3 Dec 2026 23:55:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EE84140DA2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796342113;
	b=Os7QsARYlVfECznrgcc8h4oOud4JtXMaGLe2xh9hHXBpplCL0jkcLZREC21AC4Rk0kG/
	 IoqnLO4j6I2/3mMds7bRPYKx0do02Mlx3xlCE3VzYjogfsgAD3IG77vgjUNmOmETFpqQF
	 3HZMfiV7vl6iQ2SiKapz7qn5hku+Bz16WeSixSsS4F6LbDkgRvPGT7ENHQaMBe4Norgzo
	 KXRuwBeWUr75BjacaszfqbzHfi2a3sUReXFby/C+0QxiN/+lnFjZjmngOCDE9XXztfhBd
	 /NzgDEktOIRMLbG9hKze906YVvMQwVL+wgm6DExQtORnV0SL4c1aVzeSkD8OMgQ44pA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796342113;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=/HkX+gnunvWVcyRhnEtbHdzGBKesrT1WARHBr1FD8tw=;
	b=P1ARKeaZFIuJXFj/A7Ibc8j0M7AyQH7BcxROlVvJvMaSWVL3mB+oN68gXpqzect4VYRo
	 U7fzhhyc3+73axDQawCSOQdtpifqbCEeUdBVfQjn/qg8zAFHTBPqR1dp7H+qSKVzwSq0D
	 WOI0KkMK9aU20De7Ona98ihUlQ8ipGQE5MhYhnHg4hSQh102/7Zrp+GQwVZy4B0MKDDnm
	 4W7kzxIxc52ycq/0BVx5hNEXO6eUvxpPAFI///KCaT2hrm/RcSEPbZdVt5zojqi26Iz1i
	 pxptj/RK+GioMEM3V17kxSyTGTLV43KL8AQJk/TYFGlNHzAFN87lMAo6g9ew/WjHsIQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="FwBk8Bw/";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796342113;
	bh=/HkX+gnunvWVcyRhnEtbHdzGBKesrT1WARHBr1FD8tw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=B05R1hitZX+UNdHQ0OhEpxpfVDV+NvtgOPQheqB3H9pxsTvHMrEU+vSBl3WkKz7CI
	 oV7w+zewtJVB+UIK7Izp1RU1n+pyA1I0PYN7iHnHomO3pZFGaYLpV4OxjcBqyUCn2M
	 +9B7i+49RPD/B01pHvlgISVwkf6QBqUId4D+ikJTHdbg1Cj5przJ44T2B6wuHWti8t
	 q9aOANJ+eaShEvGTp2++jH1Wmj3GshSv7P4XbFvVBSm/8u6RMW6u3CZdO4s/WitCrh
	 W5XeoLuGIKtjJ05+nT8xagK3vijsUfO1+r+Q5p2ZiQPUgWhefDoi0zY5ECOEE4RZun
	 Dt5LEGGy7Cgkw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EE84140DA2;
	Thu,  3 Dec 2026 23:55:12 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id D07E6E0
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:55:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C115340DB9
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:55:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zblkuao_TJ8g for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 23:55:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A94A340D9D
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c34"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c34; helo=mail-oo1-xc34.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=FwBk8Bw/
Received: from mail-oo1-xc34.google.com (mail-oo1-xc34.google.com
 [IPv6:2607:f8b0:4864:20::c34])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A94A340D9D
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:55:09 +0000 (UTC)
Received: by mail-oo1-xc34.google.com with SMTP id
 006d021491bc7-70b875f6f13so285362eaf.0
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 15:55:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796342108; x=1796946908;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/HkX+gnunvWVcyRhnEtbHdzGBKesrT1WARHBr1FD8tw=;
 b=FwBk8Bw/2idVVtMZ2MXHkr3OjszXHz1awEMiHoKOCMv8nWr8cv5vp0/jMWFAxijizR
 722xkk4u9ausD5eDa5qEe749ZAWC7ooagCU+spfNfu1eUVnDBsQmmSLkMmZHFJuMSYLj
 evMuihjnw3lAnMsK66p7zqnfexgN3eID0Pg+5894h5hg2ouq0T4GplDt4kKxTu+QOHDF
 Jm+KPoQ9AwI4Szf2vjNr1QKVQNEsTLQy2KrpgOAqQtXWocwz7REC7DTLR0tOk3i4Pgo7
 92nh/SxlYMVpa0ihU6hZiSMlANc4jsnLbZ8GpHKh/YxWaEjBy5T5rvkXHw8ZoYYXqZ8F
 77iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796342108; x=1796946908;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/HkX+gnunvWVcyRhnEtbHdzGBKesrT1WARHBr1FD8tw=;
 b=TGkQDye/9VRFUpXxU3cLhO4gdOFX7W3DhKcC7V4mBQFmkK7srC3WhW++AuVN4RdsV/
 pl5B8JqimOmBjloTCxVus8p3C3VURRCJCCLNdhxsxbv4lCZ+HekbqDQIaLVaJWEB15Ty
 v1pMgSsu3Ml+5ybbB4KKvPvZarOmdnzX34WyDrR0+sTKYUXD9sZjGI7lD7Js2T3GXlUU
 eDVcS+m4jeyBYSipEoAbdf9VixthR0PQckwsm3AQF1J10jgg91O9eXKwavF0BHQ3s3eA
 BUxWw910UoPJ6mJcn8+1iojaL68sCc/SYIXm7WJcUNeEsr1HzorvJdTFRsHRRNDOePlh
 BR8g==
X-Gm-Message-State: APuU4Z/aUuWnPrkAfoAsTJmoXAKB37SqSPcRuJh3MjQRud3qeju+Gjjj
 /TwzxVSPlnhc7WWIllPUbmIl7pOUwyGSUd82Lqr3hRZLZ0gC8IWnvZ1Ghj9rN2iDKWw=
X-Gm-Gg: AZFdTZdQn+/1GlOu5MYUszRXXiTSUE5QhBU0/Aa1gulMIWjot5/Mc8JACgX7ghTBecY
 jKh+xzk2DLSrpX2o8klZi5LQxEN9Xb5nnNahPOtBqylfA3T8RmI4woNOoyrxXaXqgGUKjG+ivGs
 TCUu61JobXeTNc2qEmjSRYOK+aFbWnQSxy9nEepcJ04maVWbmSMHmzzCBkRkMzAko3YA9/Gjg6G
 cRvDFAL64R1NxSGXl86tWRqbtYVrwf3nDAFRe3AhTCDoWLZ4RcmXrUEPFuLO8RwE2P0zpqv9W6m
 T+mx+8OqpKwitclXeeb0X/qMUnzIrNgb9L5Xvc40BBO5sx3T5cJqKX7fj39cAPkYKWalwmLK+FH
 wZpSy9C1lfKF859EPOEK3YvH5c5Bn58eiCYfnb70Rr8Tx1uhxoivDdiu6FpCEe38UTSvyyxP8gD
 e9flYRoO8VseO2Kzv9ukQPZ3VBLqSY1sp0gmJRMcvt/oMeldHwN4gIF8QwIbiiHyy5h0XcOgVJI
 W3SwzlmZss/ngKHVXkSdTKIYGFuhz7U5wdX6l0Aj6oY/qLfvQZ5pjRrbkFesTCwj5n7AuE2c4er
 CJ+Qjy+jmD/aJ70S2GpMH8jan2DkVoR4+Q==
X-Received: by 2002:a05:6820:c612:10b0:702:d414:1d71 with SMTP id
 006d021491bc7-71bf21bdd1cmr146833eaf.87.1796342108299; 
 Thu, 03 Dec 2026 15:55:08 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:75a4:5ec2:6b52:a2b7])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863f81fbe50sm467104a34.12.2026.12.03.15.55.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 15:55:06 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
Date: Thu, 03 Dec 2026 17:54:27 -0600
Subject: [PATCH 4/5] board: mediatek: add a Genio 520/720 download agent
 config fragment
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-mtk-genio-720-spl-da-v1-4-f67db2e1ef11@baylibre.com>
References: <20261203-mtk-genio-720-spl-da-v1-0-f67db2e1ef11@baylibre.com>
In-Reply-To: <20261203-mtk-genio-720-spl-da-v1-0-f67db2e1ef11@baylibre.com>
To: Macpaul Lin <macpaul.lin@mediatek.com>, 
 Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 Julien Stephan <jstephan@baylibre.com>, 
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>, 
 Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Carlo Caione <ccaione@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, David Lechner <dlechner@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2760; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=JV5CvZQ1SyFsmo4SOT8GNme8Z0hfYxXOJZmxk8ywbps=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrEgFHqtkiJDhhf/hU/g1TgYnz+ydaoukswnepl
 v9P0AxLfhiJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxIBRxYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/ATzEH/3IDjD0f3HipVEBLjfI4aq+O22E4MY2KhU+ZGF/
 ZWV7Ff47q1OkBxo6Lit5bVuLkx/vvjbk7c8ya5QgX1o4Tn4+MjZxopLBeMKsUuCsGErlVy41sEr
 rSzbsnyeh7qrffMUSW2erUBdEKJ4vDkb4+zsJwhU0+oVDiDlsrmgiIlCsQy+AI1CohD0XsSxSgQ
 N9h5rnF9/Ce4DBG3XLoniX3WCYtoChtqmQKf+8bitWsIKBKCUQjaT1FkfIB74HqxT+atwq/t39S
 tYDadc2v2RHFZpmO0WL0Rynog7bc9BJ39ifvt05eOTfwi+c/7/7H20KRK6POLU2ck57wmsNNbEf
 tito=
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a configuration fragment that turns the Genio 520 and 720 EVK
configurations into a BootROM download agent running USB fastboot in
SPL, for provisioning the eMMC with genio-flash.

The settings follow the Genio 510 and 700 SPL download agent: eMMC user
area, boot partition and GPT targets, a 16 MiB SPL heap for sparse
images and the same USB IDs and download buffer. The buffer and heap
stay clear of the transfer list the DDR loader leaves in DRAM.

The DDR loader and SPL keep the normal boot layout, which is 896 KiB in
total and fits the BootROM USB download limit.

Signed-off-by: David Lechner <dlechner@baylibre.com>
---
 board/mediatek/MAINTAINERS                |  1 +
 board/mediatek/mt8189-genio-da-spl.config | 28 ++++++++++++++++++++++++++++
 2 files changed, 29 insertions(+)

diff --git a/board/mediatek/MAINTAINERS b/board/mediatek/MAINTAINERS
index 597dd4d7ef4..9a080d0e6e7 100644
--- a/board/mediatek/MAINTAINERS
+++ b/board/mediatek/MAINTAINERS
@@ -7,6 +7,7 @@ F:	arch/arm/dts/mt8391-genio-*
 F:	arch/arm/dts/mtk-genio-*-binman.dtsi
 F:	arch/arm/dts/mtk-genio-binman.dtsi
 F:	board/mediatek/genio-boot-images.config
+F:	board/mediatek/mt8189-genio-da-spl.config
 F:	board/mediatek/mt8189-genio-spl-nor.config
 F:	board/mediatek/mt8189-genio-spl-ufs.config
 F:	board/mediatek/mtk-ufs-rpmb.config
diff --git a/board/mediatek/mt8189-genio-da-spl.config b/board/mediatek/mt8189-genio-da-spl.config
new file mode 100644
index 00000000000..566dfd958dc
--- /dev/null
+++ b/board/mediatek/mt8189-genio-da-spl.config
@@ -0,0 +1,28 @@
+# Build the Genio 520 and 720 EVK BootROM download agent, which runs USB
+# fastboot in SPL to provision the eMMC. Use with the board defconfig, for
+# example:
+#   make mt8391_genio_720_evk_defconfig mt8189-genio-da-spl.config
+CONFIG_SPL_MTK_BROM_DOWNLOAD_AGENT_FASTBOOT=y
+CONFIG_SUPPORT_EMMC_BOOT=y
+# Resume from the user-area FIT after fastboot continue.
+CONFIG_SUPPORT_EMMC_BOOT_OVERRIDE_PART_CONFIG=y
+CONFIG_SYS_MMCSD_RAW_MODE_EMMC_BOOT_PARTITION=0
+# Sparse writes need an 8 MiB DMA buffer in addition to the fastboot state.
+CONFIG_SPL_SYS_MALLOC_SIZE=0x1000000
+# dlmalloc also caps individual SPL allocations at SYS_MALLOC_LEN.
+CONFIG_SYS_MALLOC_LEN=0x1000000
+CONFIG_SPL_PHY=y
+CONFIG_DM_USB_GADGET=y
+CONFIG_USB_GADGET=y
+CONFIG_USB_GADGET_VENDOR_NUM=0x0e8d
+CONFIG_USB_GADGET_PRODUCT_NUM=0x201c
+CONFIG_SPL_DM_USB_GADGET=y
+CONFIG_SPL_USB_GADGET=y
+CONFIG_SPL_USB_MTU3=y
+CONFIG_SPL_FASTBOOT=y
+CONFIG_SPL_FASTBOOT_REBOOT=y
+CONFIG_SPL_FASTBOOT_FLASH_MMC=y
+CONFIG_SPL_FASTBOOT_MMC_BOOT_SUPPORT=y
+CONFIG_SPL_FASTBOOT_MMC_USER_SUPPORT=y
+CONFIG_FASTBOOT_BUF_ADDR=0x65000000
+CONFIG_FASTBOOT_BUF_SIZE=0x15000000

-- 
2.53.0

