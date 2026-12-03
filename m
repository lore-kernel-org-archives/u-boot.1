Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7CC4606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 17:20:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=c78qnO9+;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=BUQ5yhGv
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9FE7C8687F;
	Thu,  3 Dec 2026 17:20:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qNL6luLFbSNP; Thu,  3 Dec 2026 17:20:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 18BD1867EF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796318417;
	b=XXML4tLeMdB2bIBGHnhjn/wGGoiSifmseVrGlNeAuUEl4kLGJgzCoXHSAQvXdGXY3j7F
	 tlf+DnYI67XqGgWF8QCxEVjW53BRxMyx7IsNuOvN9YysUBCbO4bAKZaB9Jdt+fgCRet9/
	 IargUOtAU5qD7kvU9UdGQmvec1XRd1mnZ+y4eqWGppkiuFSQ0jIgh2Ml4UpIwCPWLeauW
	 IYbMeGqwYwDjzzKZLjGZwu9eN+z4EIwDL16V+rQsHHCbeBpDrTcJpiguKVSaw+gUUe/jp
	 FGTTBizy/3ptFTd8L8oqX9Dk4j0ZeYru12+CwKrU6SJmRQzD685WDiZwqx1PZ/M8RRg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796318417;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=uIZK+oKTGVGsSEyjMXmlj9kWIa9i2zvjmYGyIht6KrI=;
	b=LV/sAOVoohvvb/IpRbiUe9+PL4GrRdUz4mG3PTVjJfjPKBjYX4YF5E0pVAff+5qBRLw/
	 jT7WTFUeym1qa1RivT3F/D0Z9d+82I+9St00DNDMaPw4ndoxhuFPCSKSAYP3IawRahYNA
	 P4AUh/HI4iTebdgbs5Aq2KOCw2Te7O+bIZVtjaV4bK/Ro79ta+y8r6IgrtVpoDQL7GIoi
	 OrAUm0C7SgK+05+2ROpevkiF06XpjCcDv3ZRMXLgXHyaEVc3tb0QK4o6jMvF7cee7DMeT
	 BSDUMiuPDul1Knc8y/d66OesOhnDJFOzNKvtQCmtYoyEmtHOZjTe5O04u4nPtvQjWng==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=BUQ5yhGv;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796318417;
	bh=uIZK+oKTGVGsSEyjMXmlj9kWIa9i2zvjmYGyIht6KrI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=c78qnO9+ouIJ4wyi4cs3KEmNCm9ba+viDZEG8v+2q6e6oa7MrYHXcbAIDTLq8c6F6
	 2g34OG6L4dGlYyChfy0nL8jc6Z1reLiDuXcSMVDmR2XaisLgqZ8iBGT1i3sgJy5So+
	 ISPEC9aeEP7hIP1lQ1Sz5Jl0wwRVsE1NYLvuOBdpgZ/BeCR61vA6qvX3CylpyNog52
	 USKnthB9vLQZJ8q+T0dkBnwuRCX3npXN9eWTllHetwszEC5LIoyn7cMV0tQZSJ1efH
	 syh/ICGgwbSaJdEntQ+Tbz4x2AkfJQCRlEkpUtAJqmcwIn13d9xnwAf7O03KH25F30
	 fbDgdSGcAP7lg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 18BD1867EF;
	Thu,  3 Dec 2026 17:20:16 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 756549C7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5C0D88674A
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k3mXG5QJMnio for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 17:19:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F08C486704
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::431"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::431; helo=mail-wr1-x431.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=BUQ5yhGv
Received: from mail-wr1-x431.google.com (mail-wr1-x431.google.com
 [IPv6:2a00:1450:4864:20::431])
 by smtp1.osuosl.org (Postfix) with ESMTPS id F08C486704
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:47 +0000 (UTC)
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-4cf418d85bbso81184f8f.2
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 09:19:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796318386; x=1796923186;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uIZK+oKTGVGsSEyjMXmlj9kWIa9i2zvjmYGyIht6KrI=;
 b=BUQ5yhGvRyWB53B3JGwP6Y2nE5YgEYe3xByt7RdtpOWheW90ZVxdnmLaPWuVhm1xBj
 tMUcE+qwMDutz2wp7BGvpiwbnKvala05Fp/BHMgYybgxG8IO3CDlFNT9bIhaeO2lByvb
 aIWSiHHDMM+F0s4XCtqyYyv46wB0TZ+geO+Pw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796318386; x=1796923186;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=uIZK+oKTGVGsSEyjMXmlj9kWIa9i2zvjmYGyIht6KrI=;
 b=ilypFZNI9+itmsmbu79iaNC0lNlYsX/nyLP4w97+lKnRmYPnn3Uo360/izGgYIwjuM
 FNUdEBPN/7IZnks60y79jT9+1nwvYfqmL6wdqsPWs9IBTfUNXKPKW6mKWOTtn+2jXJ6u
 1TdAx2ZYQbbYR0fsNwVJPdbsVNs37QhdSHWvwJNCmFRaQlbnfnJIHffN4S0SDH9Yydug
 NSrModZYi5kwusBmRCO7kP8739A9gTsK4K89kfOPPSzGuaNW7gSdiEIvuiyz2PCzw2G7
 aEaOZSQz5WDn0QdPy1RiidMEBOIpOLlvyyyZCFpT+v8y2ng2FFLbnN7hFTem/37dDxVx
 U1xA==
X-Forwarded-Encrypted: i=1;
 AL+hErF9wN+XEBXjViODpzUP8bSBQh3xVdvm+XyG10588qjvb6/QhoI9d6HJKG0lFLiMrf/QnOcscbc=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+jnIQMy+sRtc3tsNgnk/smlUTxNt0bFeDAAx27fMPYpLSagujF
 PBPiJITAsGlGKF2sjs2RW8WMdD+2ilS6+XcX9h3wiXzIA1orNgu5sHG+mhhLoEYN0i0Wh1G4SGg
 0c5dD
X-Gm-Gg: AZFdTZfFymm7uYZsVQqcB2eFndk9sDGYpFrxdDDiV6u7aj1pUynXqOndz49pvyvbzsQ
 YqB3TvxWTB24F7HBxW5QXO11X7U8ixrJGEQ4VUlLgiTF7+3SS91jbMuSz38IULTrZwqhwfikpSp
 hiomP8j/C1Z/lIio1JYtlsGgnNeDcooFOnnv4hTJyMP5xJgEvb9FlzcyNB8XlxBFPpCTXa2qovp
 /0Zk5R7GEZv3oXRG9EhBCSA+sdmK675gPkPfl2fWHhxW137eZhrn+TyaibxlXaK6tyiUb29t0WS
 J+u1xpeItzWOxgZg529Ij6JSchxDFe5iEJL4Ou4ArRp91Uw1NnF3hv+60Ny8jB22ccipAW35Xnc
 TJiMi5MxoQHb4If0pwfnHMSjIHJbXnDQsjHfukdM1wRU0XZ+JJodQp7cSh0ep+sTVOsqQBgA07c
 9fkoTWAEIVOkd9ihpAicN4+16YcnVKWsapCuvoRhjr0roWSJfRSM6F3o8amccHQLiTyXkXN0Z6M
 8Vod+MNOYwbwBarZceZdsMBrakXWneCw0WzQbb5TgmuKCH88NScjrsIFhnxUsiHInvWXnycKq7M
 CUrwlcu5SUiq0Xl3ftcRwfjWlt4Tj6QrOoW82NlMhXXkJFpZ4s6XHrVDfzjdNFx7vstbIA8D4rd
 L+wJspU3tN3eJX2RzvMRa5vjzrT7xt1tXZZZYYlBL1y7jDmQ7XUG+ltItgvJjvHWepSElP7y3kG
 kc0kCR6E2WS66oHmLRYrFSMUnpv4w=
X-Received: by 2002:a05:6000:4211:b0:4c3:c220:c1a0 with SMTP id
 ffacd0b85a97d-4c3c220c207mr30555256f8f.56.1796318385653; 
 Thu, 03 Dec 2026 09:19:45 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8e3fsm329012f8f.42.2026.12.03.09.19.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:19:45 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 Patrick Delaunay <patrick.delaunay@foss.st.com>
Cc: michael@amarulasolutions.com, Yannick Fertre <yannick.fertre@foss.st.com>,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Tom Rini <trini@konsulko.com>, u-boot@lists.u-boot-project.org (open list)
Subject: [PATCH v4 28/29] board: engicam: stm32mp2: support FWU A/B bank bootup
Date: Thu,  3 Dec 2026 18:18:13 +0100
Message-ID: <20261203171852.62649-29-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203171852.62649-1-dario.binacchi@amarulasolutions.com>
References: <20261203171852.62649-1-dario.binacchi@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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

Enable the FWU multi-bank update. The FWU metadata are stored in the
boot device, so point the "fwu-mdata-store" property to it at runtime.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Reviewed-by: Patrice Chotard <patrice.chotard@foss.st.com>

---

(no changes since v3)

Changes in v3:
- Add Reviewed-by tag

 ...m32mp257d-engicam-microgea-rmm-u-boot.dtsi |  6 +++
 board/engicam/stm32mp2/stm32mp2.c             | 40 +++++++++++++++++++
 configs/stm32mp25-microgea-rmm_defconfig      |  6 +++
 3 files changed, 52 insertions(+)

diff --git a/arch/arm/dts/stm32mp257d-engicam-microgea-rmm-u-boot.dtsi b/arch/arm/dts/stm32mp257d-engicam-microgea-rmm-u-boot.dtsi
index 8a3723baa116..3055d661d849 100644
--- a/arch/arm/dts/stm32mp257d-engicam-microgea-rmm-u-boot.dtsi
+++ b/arch/arm/dts/stm32mp257d-engicam-microgea-rmm-u-boot.dtsi
@@ -10,6 +10,12 @@
 	config {
 		u-boot,mmc-env-partition = "u-boot-env";
 	};
+
+	/* moved to the eMMC, when booting from it, by board_fix_fdt() */
+	fwu-mdata {
+		compatible = "u-boot,fwu-mdata-gpt";
+		fwu-mdata-store = <&sdmmc1>;
+	};
 };
 
 &ltdc {
diff --git a/board/engicam/stm32mp2/stm32mp2.c b/board/engicam/stm32mp2/stm32mp2.c
index 64317f271ed7..e15141677775 100644
--- a/board/engicam/stm32mp2/stm32mp2.c
+++ b/board/engicam/stm32mp2/stm32mp2.c
@@ -12,6 +12,7 @@
 #include <env.h>
 #include <event.h>
 #include <extension_board.h>
+#include <fdt_support.h>
 #include <log.h>
 #include <splash.h>
 #include <asm/arch/stm32.h>
@@ -217,6 +218,45 @@ int splash_screen_prepare(void)
 }
 #endif
 
+#if CONFIG_IS_ENABLED(OF_BOARD_FIXUP)
+/*
+ * The FWU metadata are stored in the boot device, the SD card or the
+ * eMMC, so point the "fwu-mdata-store" property to it. The phandle is
+ * replaced in place, since the devicetree is already in use.
+ */
+int board_fix_fdt(void *blob)
+{
+	u32 bootmode = get_bootmode();
+	unsigned int instance = (bootmode & TAMP_BOOT_INSTANCE_MASK) - 1;
+	int node, store;
+	char alias[8];
+	u32 phandle;
+
+	node = fdt_node_offset_by_compatible(blob, -1, "u-boot,fwu-mdata-gpt");
+	if (node < 0)
+		return 0;
+
+	switch (bootmode & TAMP_BOOT_DEVICE_MASK) {
+	case BOOT_FLASH_SD:
+	case BOOT_FLASH_EMMC:
+		break;
+	default:
+		return 0;
+	}
+
+	snprintf(alias, sizeof(alias), "mmc%u", instance);
+	store = fdt_path_offset(blob, alias);
+	if (store < 0)
+		return store;
+
+	phandle = fdt_get_phandle(blob, store);
+	if (!phandle)
+		return -ENOENT;
+
+	return fdt_setprop_inplace_u32(blob, node, "fwu-mdata-store", phandle);
+}
+#endif
+
 int board_late_init(void)
 {
 	const char *fdt_compat;
diff --git a/configs/stm32mp25-microgea-rmm_defconfig b/configs/stm32mp25-microgea-rmm_defconfig
index 0f1b7db7abc8..73f8f7cf96b6 100644
--- a/configs/stm32mp25-microgea-rmm_defconfig
+++ b/configs/stm32mp25-microgea-rmm_defconfig
@@ -14,10 +14,13 @@ CONFIG_CMD_STM32KEY=y
 CONFIG_MFD_STM32_TIMERS=y
 CONFIG_ENV_OFFSET_REDUND=0x940000
 CONFIG_TARGET_MICROGEA_STM32MP257=y
+CONFIG_FWU_NUM_IMAGES_PER_BANK=3
+CONFIG_OF_BOARD_FIXUP=y
 CONFIG_SYS_MEMTEST_START=0x84000000
 CONFIG_SYS_MEMTEST_END=0x88000000
 CONFIG_API=y
 CONFIG_SYS_MMC_MAX_DEVICE=3
+CONFIG_EFI_CAPSULE_ON_DISK=y
 CONFIG_FIT=y
 CONFIG_DISTRO_DEFAULTS=y
 CONFIG_BOOTDELAY=1
@@ -25,6 +28,7 @@ CONFIG_BOOTCOMMAND="run bootcmd_stm32mp"
 # CONFIG_BOARD_INIT is not set
 CONFIG_SYS_PROMPT="STM32MP> "
 # CONFIG_CMD_BDI is not set
+CONFIG_CMD_FWU_METADATA=y
 CONFIG_CMD_BOOTZ=y
 CONFIG_CMD_ADTIMG=y
 # CONFIG_CMD_ELF is not set
@@ -119,3 +123,5 @@ CONFIG_WDT_STM32MP=y
 CONFIG_WDT_ARM_SMC=y
 # CONFIG_UBIFS_SILENCE_DEBUG_DUMP is not set
 CONFIG_ERRNO_STR=y
+CONFIG_FWU_MULTI_BANK_UPDATE=y
+CONFIG_FWU_MDATA_V2=y
-- 
2.43.0

