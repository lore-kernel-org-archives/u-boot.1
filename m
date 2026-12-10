Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33318606A31D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 11:33:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=OxHTMdW3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=rBPh2L2p
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 105DF81221;
	Thu, 10 Dec 2026 11:33:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pN1TWxeb0p98; Thu, 10 Dec 2026 11:33:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 418DF81E86
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796902393;
	b=c2mzvaZDz8Ez0LdGczNd/RSogoQpSLPAvHvgKSwUA1jSKaS6aS9cd18M+YXjUW6ubX7o
	 K6L0Lv+kJUuKhQdm28+br3KOzY7K9oE7a1Xd6OjzpkQakzLkTEEzYZjQ+0oI2adSvb2qo
	 sfDqEBsbjI8mvV9wvwT1UL8wBP2BPtMdYrqTKqlh3e8pUK7evOM5opgjXbuioni9lqnRb
	 SuCBDEEL/IWjKlxEGlHDICpC/FvrMzpgXI+fSkOHHF0lbYCw60stGVoBlL4Si2TQp1Dy9
	 JxUVbo9vwbefl/ZH2mEUxPDvoLZcjg/io0SpPoxfj/+4b6zFISEZ5O2ch+euL4aaByw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796902393;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-ZohoMailClient:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=q25YOGYlFJz9DOKI0+2oSWbaI0oJbm8Q6XExE0RQF50=;
	b=WqJrAt9+e+xaELPZUSwx38kO5/A1UNP7+H35fWLEwNgrJbl2FAFZRQ9SZRvXdpykiDDF
	 4/sjcxjc1OFLpRbvvq9MWK3tkEaNPvxEqU4dBs9ZOvblf/6+iHA/bILY6FjwCEseBLYg+
	 BZu+p33ZYPJalvFSP3msJjNaKX/mROKNqo/UkUTGsTjIcirSxz+OBdv0daYvC6xQqrF34
	 L+bjyhy5u2vvXYgljSOK9sud2PCDU7s0frr4o3eC3hZgH7hW6L3f1j8fWO2e8gXiRJUmJ
	 mE4in6celRxDnZsRtT+1AGLnK1nem932r5kj/L/jYpl4TP/ae3Gy4103nGNSQ+ysRQA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796902393;
	bh=q25YOGYlFJz9DOKI0+2oSWbaI0oJbm8Q6XExE0RQF50=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OxHTMdW3wgoKPN5StKewZxMYJ1NhEdpCPRQXsJ4OwPFl2+3Yfdt9CVorC8P/tbYSu
	 /5iWFTvAjckuzBcGOb8pIY6eAQXhZfGw8NJCWsGmhZEsYyI7mGZdJYkxBwXzUwWmKa
	 PWAorKCOo7O8FiBYUGez54qtVCnJXmZ6OVQXjTvcI8QKMnlwuZgRIrhcCPP7IE9bhM
	 gFDvPDCEcWxDJln4rPDvm7uWmXEl5owgZk5YHdQQ1KZ0YgQVfSdrNmPiKZIv/UVGFX
	 tDDA8SktSWI7Mx0ZFSvQLNRxihjZw9n2VEFjai51ssMcveON96SGMiOIOxFKmVT5D7
	 GUTxu7zn3OJjQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 418DF81E86;
	Thu, 10 Dec 2026 11:33:13 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A70A047A
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:33:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 980E0608AE
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:33:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id u2AZKldNt5_b for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 11:33:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DCBA2607BE
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.182.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.182.15;
 helo=sender5-op-o15.zoho.com; envelope-from=junhui.liu@pigmoral.tech;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=pigmoral.tech
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=pigmoral.tech header.i=@pigmoral.tech
 header.a=rsa-sha256 header.s=zmail header.b=rBPh2L2p
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com
 [165.173.182.15])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DCBA2607BE
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:33:10 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=rBPh2L2pydpj5Rw8tZ01G7Kfa6GIPitB18fMa1dVc2kUYH8X+EVgCsRVD97VK2UJkRdAB1CQG43NWwkpWC8Z0VUrcfsKVdjVkZYEwoHmIByrJr+4+cD9kZ+UW1kxz80ynMDJefhu74MhRTAw5yo+X/RSyeE9OLORjj9m22yygiQ=;
 c=relaxed/relaxed; s=zmail; d=pigmoral.tech; v=1;
 bh=q25YOGYlFJz9DOKI0+2oSWbaI0oJbm8Q6XExE0RQF50=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796902375429745.6570336880109;
 Thu, 10 Dec 2026 03:32:55 -0800 (PST)
From: Junhui Liu <junhui.liu@pigmoral.tech>
Date: Thu, 10 Dec 2026 19:31:07 +0800
Subject: [PATCH v3 4/5] configs: spacemit: k3: Enable SPL support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-k3-ddr-v3-4-291af23695f7@pigmoral.tech>
References: <20261210-k3-ddr-v3-0-291af23695f7@pigmoral.tech>
In-Reply-To: <20261210-k3-ddr-v3-0-291af23695f7@pigmoral.tech>
To: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>, 
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, u-boot-spacemit@groups.io
Cc: Tom Rini <trini@konsulko.com>, Yixun Lan <dlan@kernel.org>, 
 Junhui Liu <junhui.liu@pigmoral.tech>, 
 Guillaume La Roque <glaroque@baylibre.com>, Bin Liu <b-liu@ti.com>, 
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 E Shattow <e@freeshell.de>, Eric Chung <eric.chung@riscstar.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3650;
 i=junhui.liu@pigmoral.tech; h=from:subject:message-id;
 bh=1wa8fl7Y/ZggdC8n/bAV7NHPaRt022aVUz5n+bYEpso=;
 b=owGbwMvMwCWWvDb1VEXc8j+Mp9WSGLKlevdZL74z6ULohtipPfe5BGbwZ84WryoRK14wUynRw
 v3il/D9HaUsDGJcDLJiiixc/uL/rHV4vh0RaL0PM4eVCWQIAxenAEwko4mRYVdm56FTv19Z75rW
 qfGjr6E07Mr6uNXP43wrTiS9XaV34gzD/yT/68GFp9fntz8+mi1T+ikxeXbR3zXOYm6mndVsjxf
 XsgEA
X-Developer-Key: i=junhui.liu@pigmoral.tech; a=openpgp;
 fpr=15B30CC69C4BF0CC3C08F85A2A90CDC122DF37BF
X-ZohoMailClient: External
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
	UPPERCASE_50_75,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable the clock, reset, pinctrl, I2C and EEPROM support needed to read
the DDR part number, along with the K3 RAM driver for LPDDR5
initialization.

Place SPL at 0xc0801000, leaving 4 KiB at the start of SRAM for the boot
image header. Limit SPL to 256 KiB and allow another 64 KiB for the DDR
PMU firmware, placing BSS after this reserved area at 0xc0851000.
Reserve 4 KiB for BSS and set the initial stack top to the end of the
512 KiB SRAM window at 0xc0880000.

  0xc0800000 +-------------------------+
             | smtimage header         |   4 KiB
  0xc0801000 +-------------------------+
             | SPL + DDR PMU firmware  | 320 KiB budget
  0xc0851000 +-------------------------+
             | BSS                     |   4 KiB reserved
  0xc0852000 +-------------------------+
             | Free space              |
             | GD, early heap, stack   |
  0xc0880000 +-------------------------+ <- stack top

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
Tested-by: Guillaume La Roque <glaroque@baylibre.com>
Signed-off-by: Junhui Liu <junhui.liu@pigmoral.tech>
---
 configs/spacemit_k3_defconfig | 25 ++++++++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/configs/spacemit_k3_defconfig b/configs/spacemit_k3_defconfig
index 9bf582564d0..03fad17bc1a 100644
--- a/configs/spacemit_k3_defconfig
+++ b/configs/spacemit_k3_defconfig
@@ -8,8 +8,17 @@ CONFIG_ENV_SIZE=0x10000
 CONFIG_ENV_OFFSET=0xa0000
 CONFIG_DM_GPIO=y
 CONFIG_DEFAULT_DEVICE_TREE="spacemit/k3-pico-itx"
+CONFIG_SPL_SYS_MALLOC_F_LEN=0x20000
+CONFIG_SPL_STACK=0xc0880000
+CONFIG_SPL_TEXT_BASE=0xc0801000
+CONFIG_SPL_BSS_START_ADDR=0xc0851000
+CONFIG_SPL_BSS_MAX_SIZE=0x1000
 CONFIG_SYS_BOOTM_LEN=0xa000000
 CONFIG_SYS_LOAD_ADDR=0x102000000
+# CONFIG_SPL_SHARES_INIT_SP_ADDR is not set
+CONFIG_SPL_HAVE_INIT_STACK=y
+CONFIG_SPL_SIZE_LIMIT=0x40000
+CONFIG_SPL=y
 CONFIG_DEBUG_UART_BASE=0xd4017000
 CONFIG_DEBUG_UART_CLOCK=14700000
 CONFIG_TARGET_SPACEMIT_K3=y
@@ -17,13 +26,19 @@ CONFIG_ARCH_RV64I=y
 CONFIG_CMODEL_MEDANY=y
 CONFIG_RISCV_SMODE=y
 CONFIG_RISCV_ISA_ZICBOM=y
+# CONFIG_SPL_SMP is not set
 CONFIG_STACK_SIZE=0x100000
 CONFIG_FIT=y
 CONFIG_BOOTSTD_FULL=y
 CONFIG_SYS_CBSIZE=256
 CONFIG_SYS_PBSIZE=276
 # CONFIG_BOARD_INIT is not set
+CONFIG_SPL_MAX_SIZE=0x40000
+# CONFIG_SPL_BINMAN_UBOOT_SYMBOLS is not set
+CONFIG_SPL_I2C=y
+CONFIG_SPL_DM_RESET=y
 CONFIG_CMD_TLV_EEPROM=y
+CONFIG_SPL_CMD_TLV_EEPROM=y
 CONFIG_CMD_GPIO=y
 CONFIG_CMD_I2C=y
 CONFIG_CMD_MTD=y
@@ -40,6 +55,8 @@ CONFIG_ENV_IS_IN_SPI_FLASH=y
 CONFIG_NET_LWIP=y
 CONFIG_NET_RANDOM_ETHADDR=y
 CONFIG_SYSCON=y
+CONFIG_SPL_CLK=y
+CONFIG_SPL_CLK_CCF=y
 CONFIG_CLK_SPACEMIT=y
 CONFIG_CLK_SPACEMIT_K3=y
 CONFIG_SPACEMIT_GPIO=y
@@ -47,6 +64,7 @@ CONFIG_DM_I2C=y
 CONFIG_SYS_I2C_SPACEMIT_K1=y
 CONFIG_MISC=y
 CONFIG_I2C_EEPROM=y
+CONFIG_SPL_I2C_EEPROM=y
 CONFIG_SPI_FLASH_GIGADEVICE=y
 CONFIG_SPI_FLASH_WINBOND=y
 CONFIG_SPI_FLASH_MTD=y
@@ -56,12 +74,16 @@ CONFIG_DWC_ETH_QOS_SPACEMIT=y
 CONFIG_PHY_REALTEK=y
 CONFIG_PHY=y
 CONFIG_PINCTRL=y
-CONFIG_PINCTRL_SPACEMIT_K1=y
+CONFIG_SPL_PINCTRL=y
+CONFIG_SPL_PINCTRL_SPACEMIT_K1=y
 CONFIG_DM_PMIC=y
 CONFIG_PMIC_SPACEMIT_P1=y
 CONFIG_DM_REGULATOR=y
 CONFIG_DM_REGULATOR_FIXED=y
 CONFIG_DM_REGULATOR_SPACEMIT_P1=y
+CONFIG_RAM=y
+CONFIG_SPL_RAM=y
+CONFIG_SPL_SPACEMIT_K3_DDR=y
 CONFIG_DEBUG_UART_NS16550=y
 CONFIG_DEBUG_UART_SHIFT=2
 CONFIG_DEBUG_UART_ANNOUNCE=y
@@ -70,3 +92,4 @@ CONFIG_SYS_NS16550_MEM32=y
 CONFIG_SPI=y
 CONFIG_FSL_QSPI=y
 CONFIG_TIMER_EARLY=y
+CONFIG_SPL_LIB_RATIONAL=y

-- 
2.56.1

