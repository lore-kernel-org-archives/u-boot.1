Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7772A606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 13:44:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XW6u0bPu;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=W1Ry5Qi2
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A66D160B73;
	Wed, 23 Dec 2026 13:44:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3KbElg55tuQw; Wed, 23 Dec 2026 13:44:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BB2B460B74
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798033453;
	b=FBk0nl9HK8j4J1jhTUAiBnP8sLxUuUnG5BsoXEeduXhMe37jcLblYKdt4NfCtPP26TEk
	 bno6TLH9YmBXZRxnP6ii1Tm6+95Zsuhz14ZCt1/bzdORaNqUuXUwi+bzh3qkDrmShNau8
	 fAjRGiYs5xbGd/q2Sk6Yqu/UI73hJMffjMqe9KhoVboM5hzmjWgn6/xOru7NUwNKOSnif
	 3k8RxEI2mXWPHjbY8eC6Ly9UBAjk4MyIaXI195GD8603JEfxfViA6ZVW1fvSGAKAxcog7
	 n8KFqVFg+/BR236RFUGG0jo5OI2Bbb/a0cJq8nXRZS+wBfsqRSg42O95IHpfTYnBvYw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798033453;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=puzyxAuDp/AqfPFMTtrMFOilJR5WI23FppfdkTjbcFg=;
	b=pIAGa+LBXftbClg9jmlFkjLQZGNyEw/7q8ByNYggz+euBVRTMMXYduE7DpcuNbpUZCCa
	 vLSggMSl0SdYOpCl3PVt4JU9iYQRRxkVFieilzl5sHDBXSu/FSks6yZsfKEtFIZOCQP8O
	 /i2rkSXixMQ1z7ihsceL9Ay3Y+33Wa/2/QU9egXL4azBca/bTWT11nHRUpNsNJUQvsF9I
	 aOMFEWCUzmqjcUtCKVk+Wgr0a0NqhEFbgAVjsIQHo0oeozk3WHXGS5ZQJe4/YcRojEOXt
	 W8OrpgvTLQXZNANdxftVox7DRg8Im38VVhV+rzUIX6j6LGS1SOU6Bc3qmDoPsQotsAA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798033452;
	bh=puzyxAuDp/AqfPFMTtrMFOilJR5WI23FppfdkTjbcFg=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=XW6u0bPusw/rNSFyRtloKKCsJo7z4RFrfWCMfMPvsr91itd3V8/+o8taDmSc3CoQm
	 6ZP71fnhD4Vn4eBBSoWuM7+FSFw39oJYKxX+ZMYVYjRUxi4+tYR8tImx43cXEHE1jH
	 Aoib9kS17ZbigyVBTvoIBUebpUhkMz6CfJj/cK6OcBAeycuwKDiURwMy0KG4Iyfq1B
	 4dP7euYuk43bLBnrmzhPgZYcWLmhJsHAbyH0IsJVtoMj2t+IofQMbf8bHrIinHSiPU
	 b3Jq5IUFBGUEFmm/T7rZyEhE2dIPCBFau8ksvu58xdFjv9CBvwueOZ12l8Z33283Bz
	 o4pX4xLti5XWg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BB2B460B74;
	Wed, 23 Dec 2026 13:44:12 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 40FBF2F5
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:39:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 26BE980F1C
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:39:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pJNlS51CohVH for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 11:39:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 55C3A80F07
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::52d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::52d; helo=mail-pg1-x52d.google.com;
 envelope-from=jjc@jclark.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=jclark-com.20260707.gappssmtp.com
 header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256
 header.s=20260707 header.b=W1Ry5Qi2
Received: from mail-pg1-x52d.google.com (mail-pg1-x52d.google.com
 [IPv6:2607:f8b0:4864:20::52d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 55C3A80F07
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:39:02 +0000 (UTC)
Received: by mail-pg1-x52d.google.com with SMTP id
 41be03b00d2f7-ce1b6a65227so811645a12.1
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 03:39:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1798025941; x=1798630741;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=puzyxAuDp/AqfPFMTtrMFOilJR5WI23FppfdkTjbcFg=;
 b=W1Ry5Qi2gr5GhikqA7jIU/uF8cSEHiPe5pl5QNDgaJif5nMB49bgbFjbwYmkAcBo1K
 SP37y1HdgzJnvaxU8C2JnS/Sg7nEl9AtN6xN4c7w4ahohEtNW0icajIFT18zq/obSyKu
 6tXRBvVqJF/ZyVzje+IjMol0PzNVNt9xxWOwxzbpGfBnyvMxClS07hLEiyv+YF+pCk0I
 E2+mmBf/bDJhXS1e+gdMXUX8s26dlPqcmvZNE9/T6uhXG/jK/6wkOGiHImJuGwWIMejw
 bMqk+SQjE0evf9g9/X672Y3nmdrktp3R5TaV3hZhxHfR36yQI/+tKvNOS3DojJZofOd6
 YUbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798025941; x=1798630741;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=puzyxAuDp/AqfPFMTtrMFOilJR5WI23FppfdkTjbcFg=;
 b=WuRoaGzFSWZKCJaISuwi8XUNKhHgfQx16tcK6tbLlQakvZ6XVyYrN9PrAddpOP2Dkq
 bSJKL7htfdb1hgjcZol4s3+MBnZ/xJgM/B6G1hum4TO3BaY0stgn8ScAGhxDSDPIrqOZ
 gyQ3dhvvlKE5BwMs9aQRXuQmNzxm9GbU/lNWH9dvGrF4DYafyBCrRRR2whgL4OV1auGG
 VnydbVI3sj9Uyg/JshHB/zwkkdAsEP/h38WhDFUAOtPp2kUBIJznUcRuDL2qRRK60U4b
 PuqfChnX4Ejue1OR+HsC/iTlNHwTYWYoLGYmldDM1FMyJH/P5Zv+YAdvXgzUbTdxLUGR
 aDxw==
X-Forwarded-Encrypted: i=1;
 AL+hErHN3D9Kx284hy29nlgxJd/GGsCSrKwbQHhS6ncwWrVdpDJmyDrwpdUv5v10au8LBXBtQl/I9hQ=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uF8LD83s6ah2bPgcL+Cy9LHoWO7wqKuKj0WsuBTIniHTIRK7p0E
 8777I0UDLVBhFqmgi5/SzOi+Huh2jO1RGF8FdURiNvuqg1DHJAHDlfllNJZ/RAd6Mg==
X-Gm-Gg: AZFdTZddKmZQundKr8M9nIxxUdoys8uDVoMiw7/zt8nA0i3XrRQJVNN/76LDxfKlujG
 Bpjl29fVZoeECKdmcYir55SoVJOC7wH02CdAobZUPm8mjzf1TR+3BgO6UwmHe1UQLn1aqjZtwzy
 pUoghx/l79ZQBteGPwSGv6mFqAy2gHF5N8Qa/+s3vjDnE4uSYO9lF1axq+Ih6X/qPh0w+zJjrX1
 SQLk70brDjTqGkuwx9LsC9IwmWQY/Fc6FHVV/XNamw2b4Bj1IRG0zqLzJ7phMkTiVtsUUiTkjNh
 VZjCSMRwAsUG610CmmwUi1vgAc7WiPzf4o6ygL273zHTa9gfjcyEqS6XviMuvtwP3gLYi9ZhayK
 zjINB81Zm/OFpdz2A8JtR4c+BDITtPnMRfizVF9jUT0KXax8Sp6u7YIh4OmDc9Kx7oqTugmZo5w
 vCVeAz9uWJM1v9nXf59FiUISgu00vC6U+3Za5fZF9UZdkNpWWGdvInwATxzz0oDPswCJEORN+Aj
 ARj1YeUhrXMBtQQbyMN+iZHYpam3MmaRDuEXPUK6bmzWGWFA1x6PNSS52+7GHYzOp7DqViVzyeW
 KdL6arbe8V9lqFDWIiyYb17QGa4vyX6b6fO6jbGZXDXJx3J9PvEj7j0XlmVHKeDOc7D8PK4hpG8
 3u/MrXnitWSGoOxU98F6dXe2kW+iPlFlhgMrY4Q==
X-Received: by 2002:a17:90b:4b89:b0:3bb:aac9:f8ad with SMTP id
 98e67ed59e1d1-3bbbaf8e6admr4562408a91.7.1798025941262; 
 Wed, 23 Dec 2026 03:39:01 -0800 (PST)
Received: from cantal.lan ([58.136.75.69]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bbe762eb75sm1431047a91.3.2026.12.23.03.38.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 03:39:00 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Tom Rini <trini@konsulko.com>
Cc: Padmarao Begari <padmarao.begari@amd.com>,
 Michal Simek <michal.simek@amd.com>,
 Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH] spi: cadence_qspi: Do not write the PHY register without a PHY
Date: Wed, 23 Dec 2026 18:38:57 +0700
Message-ID: <20261223113857.2638904-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 23 Dec 2026 13:44:01 +0000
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Initializing the Cadence QSPI controller on Agilex 5 triggers an SError
and resets the board. On a Terasic DE25-Nano, sf probe faults. Another
DE25-Nano reset on every boot while U-Boot was looking for its
environment in UBI.

cadence_qspi_apb_controller_init() writes the PHY configuration
register at offset 0xb4 to reset the PHY delay lines. The plain QSPI
controller (cdns,qspi-nor) used on Agilex 5 has no PHY, unlike the OSPI
controllers the driver also supports.

Add a CQSPI_NO_PHY quirk for cdns,qspi-nor and skip the PHY write when
it is set.

Tested on a Terasic DE25-Nano. With the fix, sf probe detects the flash
and reading the entire flash produces the same CRC32 as Linux. Writing
0x40000000 to 0x108d20b4 with mw.l after a successful probe reproduces
the SError.

Fixes: 9ede11a97c22 ("spi: cadence_qspi: Clean up registers in init")
Signed-off-by: James Clark <jjc@jclark.com>
---
 drivers/spi/cadence_qspi.c     | 6 +-----
 drivers/spi/cadence_qspi.h     | 5 +++++
 drivers/spi/cadence_qspi_apb.c | 5 +++--
 3 files changed, 9 insertions(+), 7 deletions(-)

diff --git a/drivers/spi/cadence_qspi.c b/drivers/spi/cadence_qspi.c
index bb8e700..0edbe2c 100644
--- a/drivers/spi/cadence_qspi.c
+++ b/drivers/spi/cadence_qspi.c
@@ -27,10 +27,6 @@
 #define CQSPI_READ			2
 #define CQSPI_WRITE			3
 
-/* Quirks */
-#define CQSPI_DISABLE_STIG_MODE		BIT(0)
-#define CQSPI_DMA_MODE			BIT(1)
-
 #define CQSPI_RESET_DELAY_US		10
 
 __weak int cadence_qspi_apb_dma_read(struct cadence_spi_priv *priv,
@@ -483,7 +479,7 @@ static const struct dm_spi_ops cadence_spi_ops = {
 };
 
 static const struct cqspi_driver_platdata cdns_qspi = {
-	.quirks = CQSPI_DISABLE_STIG_MODE,
+	.quirks = CQSPI_DISABLE_STIG_MODE | CQSPI_NO_PHY,
 };
 
 static const struct cqspi_driver_platdata cdns_xilinx_qspi = {
diff --git a/drivers/spi/cadence_qspi.h b/drivers/spi/cadence_qspi.h
index 80f520b..18d1466 100644
--- a/drivers/spi/cadence_qspi.h
+++ b/drivers/spi/cadence_qspi.h
@@ -11,6 +11,11 @@
 #include <linux/mtd/spi-nor.h>
 #include <spi-mem.h>
 
+/* Quirks */
+#define CQSPI_DISABLE_STIG_MODE		BIT(0)
+#define CQSPI_DMA_MODE			BIT(1)
+#define CQSPI_NO_PHY			BIT(2)
+
 #define CQSPI_IS_ADDR(cmd_len)		(cmd_len > 1 ? 1 : 0)
 
 #define CQSPI_NO_DECODER_MAX_CS		4
diff --git a/drivers/spi/cadence_qspi_apb.c b/drivers/spi/cadence_qspi_apb.c
index 2cf8cb0..6b97341 100644
--- a/drivers/spi/cadence_qspi_apb.c
+++ b/drivers/spi/cadence_qspi_apb.c
@@ -348,8 +348,9 @@ void cadence_qspi_apb_controller_init(struct cadence_spi_priv *priv)
 	writel(0, priv->regbase + CQSPI_REG_RD_INSTR);
 
 	/* Reset the PHY delay lines */
-	writel(CQSPI_REG_PHY_CONFIG_RESET_FLD_MASK,
-	       priv->regbase + CQSPI_REG_PHY_CONFIG);
+	if (!(priv->quirks & CQSPI_NO_PHY))
+		writel(CQSPI_REG_PHY_CONFIG_RESET_FLD_MASK,
+		       priv->regbase + CQSPI_REG_PHY_CONFIG);
 
 	/* Disable the DQS and clear the read capture delay */
 	reg = readl(priv->regbase + CQSPI_REG_RD_DATA_CAPTURE);
-- 
2.56.1

