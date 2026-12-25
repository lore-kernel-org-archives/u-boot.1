Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81239606A31F
	for <u-boot@archiver.kernel.org>; Fri, 25 Dec 2026 14:30:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SqeIpP+V;
	dkim=pass (2048-bit key, unprotected) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=Y1FKXCfV
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 592AE40699;
	Fri, 25 Dec 2026 14:30:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kSfPEd3Qwzj2; Fri, 25 Dec 2026 14:30:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 92A9F406A0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798209049;
	b=Xsyjtj6avs1o8niGV6j2d/z3cuYMkw8x3qsz0JoX0CKlbTkfeq7sOkIWgI2ecZ2fzjM8
	 e8f0QPbNC9tBxE9IlTeZFzoMYBykaa+IDOtrDQN1No9GxjvvomB8qQGLQ9sTUeGFaLymU
	 fsBuqixZGPqCE5wS4WkKoCUb/XdqQpMjL3wROb4H4k+nYbCvgWfDnVNDLt76TkOjFro+m
	 0GKemoQdZQcQJCyYHWuU89sm1tgb3ccJr68R8ufPrgnoC8KvVZ9pdC3CS40F6Yg3mH5XZ
	 0/wdsInwQTBez/b0dnh1tcD2i04YCMssmtBMnbO25sI6PyH05dntWCPuViRWRKpSD8w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798209049;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=mJvpi4UqLmGCzqPyRWL6gPLK77hGB5P8hJuBsEbZqyA=;
	b=Q0DDuqThocTy8LuT8w4U2gEcDYy6q3b1HoxpuCwbNXAzGMIej8gNPztnOQFleYdCctfY
	 LIodcsBB0zukeqXLrGyDpMY6iBb0wu9NOapf3i8n35osMq0cN21jEN0gTJFRBGwLIBi4o
	 +IogL8rqO5pvelZlwKFtNLY+4LYGtMGIt1hUyHs3YWCUtP3VrKHTl1+mkm59pGkBlBJ/m
	 2uitSe84y3zUlEBoJNdJ9wYDzMsWUgoALaHRDDPZpiRzP4rPVkMWO35AyqRyKPn/yW3Dh
	 O7eH6uDglqtuWNvRmXF6kRxmxJ6rBd8Cf10TsBrBEOgTyy3R0htVXIgjGD2QMGNTf2g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798209049;
	bh=mJvpi4UqLmGCzqPyRWL6gPLK77hGB5P8hJuBsEbZqyA=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=SqeIpP+VLlFx7AKtYuDa1gghsXzxzSy6/S1r7uZEMxEZmnp27NsvDwXtevRZJsEvJ
	 csBMB3PNKURCWt1FZ4CaedcCmf2d0h8Fuzs/EJFxptp+gnsXKfViM4GjJwGVymwBpH
	 9K/HJq720OonN0zaypIz8bwvFJ1//xiaxyNi2WDTJRK0K3lM19YNGNwa6tyhWwP3ae
	 WgL3jRKwHnSkT54CNBjY8KK7gNEJxQYrpYfb3lXY5vXHk8c5wypxLfoqsUUxIT2+TH
	 WdZBDTbgXIvrZZTqFy/3qEJPWUli/sm6Q3o5QIudDNO/jnUiYzl5gktT0V7f9x2yDd
	 /muImycZ/Jxbg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 92A9F406A0;
	Fri, 25 Dec 2026 14:30:49 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 54C5B75
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 09:18:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3AD6680DFA
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 09:18:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MFrrWxuSsjNo for <u-boot@lists.u-boot-project.org>;
 Fri, 25 Dec 2026 09:18:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org BD5B080DCE
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=67.231.156.173
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=67.231.156.173;
 helo=mx0b-0016f401.pphosted.com;
 envelope-from=prvs=3819838806=amitsinght@marvell.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=marvell.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256
 header.s=pfpt0220 header.b=Y1FKXCfV
Received: from mx0b-0016f401.pphosted.com (mx0b-0016f401.pphosted.com
 [67.231.156.173])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BD5B080DCE
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 09:18:43 +0000 (UTC)
Received: from pps.filterd (m0045851.ppops.net [127.0.0.1])
 by mx0b-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BP85aTp3792540; Fri, 25 Dec 2026 01:18:42 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=pfpt0220; bh=mJvpi4UqLmGCzqPyRWL6gPL
 K77hGB5P8hJuBsEbZqyA=; b=Y1FKXCfVdOT/y5YDO/2XTz9m4TyeeAVCiwFlrAs
 K3nPgdcTu8zfdxX3NFz2eDHzqTBCWridjw52HCMecz8P8w4b6xhy3SRxPYdoCTsH
 z2K3+C3bQr1HAy02WuNBt6U3zDzzaLrBQzSY4GCFaR6H59c6kAkvea5KpuiN+/hl
 SiSj/UcZIhT9o+DZoplyCv+w9bOD3KjaLyS44OiTMe4YYmpiwClIifRqS9cfXZkD
 Qh6T78sJ+F+8vdOXL2lYQ4cm5WkO8BzvQYYt/qlGucwp8qwLBA0C4tLrQCD2/woX
 oRrdVRItp/0NHus6hXniXmNWtorc+1so1IjSu/m9PCTcZcQ==
Received: from dc5-exch05.marvell.com ([199.233.59.128])
 by mx0b-0016f401.pphosted.com (PPS) with ESMTPS id 4jsgwh8dwp-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 25 Dec 2026 01:18:41 -0800 (PST)
Received: from DC5-EXCH05.marvell.com (10.69.176.209) by
 DC5-EXCH05.marvell.com (10.69.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Fri, 25 Dec 2026 01:18:40 -0800
Received: from marvell-OptiPlex-7090 (10.69.176.80) by DC5-EXCH05.marvell.com
 (10.69.176.209) with Microsoft SMTP Server id 15.2.2562.17 via
 Frontend Transport; Fri, 25 Dec 2026 01:18:38 -0800
From: Amit Singh Tomar <amitsinght@marvell.com>
To: <u-boot@lists.u-boot-project.org>
CC: <stefan.roese@mailbox.org>, <peng.fan@nxp.com>, Amit Singh Tomar
 <amitsinght@marvell.com>
Subject: [PATCH] watchdog: sbsa_gwdt: program 48-bit WOR on version 1
Date: Fri, 25 Dec 2026 14:48:31 +0530
Message-ID: <20261225091831.3308635-1-amitsinght@marvell.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-Proofpoint-ORIG-GUID: vkh_TIcpwFcCliuqR_Vc7y3bir8YBM5P
X-Authority-Analysis: v=2.4 cv=QbHzLcbv c=1 sm=1 tr=0 ts=6b2e34f1 cx=c_pps
 a=rEv8fa4AjpPjGxpoe8rlIQ==:117 a=rEv8fa4AjpPjGxpoe8rlIQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=QXcCYyLzdtTjyudCfB6f:22 a=M5GUcnROAAAA:8 a=cNw58iy1KGV6-pmdPiIA:9
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAzNiBTYWx0ZWRfX1CDCF6nX3DbR
 3rlcwL/FU99CgZf+xAzXOms18i0F7DQA57uvgKiqZgIZLaP1qKKSepFYrI8CdhAy9LMsC8mRFDZ
 PsUwXzhqiZPfrcrb8ByaEBIlk18X/C4=
X-Proofpoint-GUID: vkh_TIcpwFcCliuqR_Vc7y3bir8YBM5P
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAzNiBTYWx0ZWRfX5VtAt0nqXtfz
 Fi2pfoEkco18AZdvc4094q/PlpjxSyzTugjm5dXdQItZ81mlQrOLx2IcHn+xm+aZ4x51KYr1wjQ
 +1ETP5jJYtBUDJP+yDQWXtk+BGNhRu3oADnuOAp7Mv1RIH1WWIs/+l6f81QLHa2Joynqn9skBEG
 1KRZdEG9UMxM6kfy5xFWDPhIOKu3rlIjCDgSIovFI5jeHdsakqY+nDO2wDoSV/8cWMYqaadBX5p
 dwuC/K8jycBfrrekLYN77lhTrlGG2eAdnBCyd3BSlqhVX9L9naAC6V0PWY5asCjW3h7Qqi0sNTc
 u2qwYqwUQzbdUpnEqIuyeas1AUangmDi1anmU5YXNkq0UinYIWlExwUCfCnnEK7JXmFdm5qKue1
 l4fQQUiYkJ6tAb105xOGArPRb95hBj4lEF+G073hiuJk1jf6eyIZ3nonM9LR8+WdA5prc6P/A6z
 gUaUwQudGpKtNgitCwA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_03,2026-12-23_01,2025-10-01_01
X-Mailman-Approved-At: Fri, 25 Dec 2026 14:30:44 +0000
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

sbsa_gwdt_start() programs the watchdog offset register (WOR) with a
single writel(). On SBSA generic watchdog version 0, WOR is 32 bits
wide and that is sufficient. Version 1 (W_IIDR[19:16] == 1) implements a
48-bit WOR; a single 32-bit store silently drops the upper bits.

The timeout is programmed as (counter_frequency / 2000) * timeout_ms,
because U-Boot uses single-stage mode and reset occurs after WOR * 2
ticks. At 1 GHz and 60000 ms, WOR is 30,000,000,000. Only the low 32
bits reach the hardware, so the watchdog fires after about 8.5 seconds
instead of 60 seconds.

Read W_IIDR at probe, as Linux does. On version 1, write the low and
high 32-bit words of WOR (masked to 48 bits), low word first. On version
0, keep the existing 32-bit write with clamping. Update max_timeout_ms
to reflect the 48-bit WOR limit on version 1.

Signed-off-by: Amit Singh Tomar <amitsinght@marvell.com>
---
 drivers/watchdog/sbsa_gwdt.c | 53 ++++++++++++++++++++++++++++--------
 1 file changed, 41 insertions(+), 12 deletions(-)

diff --git a/drivers/watchdog/sbsa_gwdt.c b/drivers/watchdog/sbsa_gwdt.c
index 4ccde7b1e1a7..81cd55dd17e1 100644
--- a/drivers/watchdog/sbsa_gwdt.c
+++ b/drivers/watchdog/sbsa_gwdt.c
@@ -10,6 +10,7 @@
 #include <dm/device.h>
 #include <dm/fdtaddr.h>
 #include <dm/read.h>
+#include <linux/bitfield.h>
 #include <linux/bitops.h>
 #include <linux/err.h>
 #include <watchdog.h>
@@ -28,6 +29,9 @@
 #define SBSA_GWDT_W_IIDR	0xfcc
 #define SBSA_GWDT_IDR		0xfd0
 
+/* Watchdog architecture version, W_IIDR[19:16]. Version 1 has a 48-bit WOR */
+#define SBSA_GWDT_VERSION_MASK	GENMASK(19, 16)
+
 /* Watchdog Control and Status Register */
 #define SBSA_GWDT_WCS_EN	BIT(0)
 #define SBSA_GWDT_WCS_WS0	BIT(1)
@@ -36,6 +40,7 @@
 struct sbsa_gwdt_priv {
 	void __iomem *reg_refresh;
 	void __iomem *reg_control;
+	u8 version;
 };
 
 static int sbsa_gwdt_reset(struct udevice *dev)
@@ -47,6 +52,23 @@ static int sbsa_gwdt_reset(struct udevice *dev)
 	return 0;
 }
 
+static void sbsa_gwdt_write_wor(struct sbsa_gwdt_priv *priv, u64 val)
+{
+	if (!priv->version) {
+		/* if requested timeout overflows, clamp it to u32_max */
+		if (val > U32_MAX)
+			val = U32_MAX;
+		writel(val, priv->reg_control + SBSA_GWDT_WOR);
+		return;
+	}
+
+	/* Version 1: 48-bit WOR at offsets 0x8 and 0xc, low word first */
+	val = min_t(u64, val, GENMASK_ULL(47, 0));
+	writel(lower_32_bits(val), priv->reg_control + SBSA_GWDT_WOR);
+	writel(upper_32_bits(val) & GENMASK(15, 0),
+	       priv->reg_control + SBSA_GWDT_WOR + 4);
+}
+
 static int sbsa_gwdt_start(struct udevice *dev, u64 timeout, ulong flags)
 {
 	struct sbsa_gwdt_priv *priv = dev_get_priv(dev);
@@ -61,12 +83,8 @@ static int sbsa_gwdt_start(struct udevice *dev, u64 timeout, ulong flags)
 	 */
 	clk = get_tbclk();
 
-	/* if requested timeout overflows, clamp it to u32_max */
 	tout_wdog = ((u64)clk * timeout) / (2 * 1000);
-	if (tout_wdog > U32_MAX)
-		tout_wdog = U32_MAX;
-
-	writel(tout_wdog, priv->reg_control + SBSA_GWDT_WOR);
+	sbsa_gwdt_write_wor(priv, tout_wdog);
 
 	/* writing WCS will cause an explicit watchdog refresh */
 	writel(SBSA_GWDT_WCS_EN, priv->reg_control + SBSA_GWDT_WCS);
@@ -93,17 +111,28 @@ static int sbsa_gwdt_expire_now(struct udevice *dev, ulong flags)
 static int sbsa_gwdt_probe(struct udevice *dev)
 {
 	struct wdt_uc_plat *plat = dev_get_uclass_plat(dev);
+	struct sbsa_gwdt_priv *priv = dev_get_priv(dev);
 	u32 clk = get_tbclk();
+	u64 wor_max;
+	u32 iidr;
 
 	debug("%s: Probing wdt%u (sbsa-gwdt)\n", __func__, dev_seq(dev));
 
-	/*
-	 * WOR is 32-bit and the timeout is (WOR value * 2) ticks,
-	 * so the largest timeout the hardware can represent is
-	 * (U32_MAX * 2) ticks.
-	 */
-	if (clk)
-		plat->max_timeout_ms = lldiv((u64)U32_MAX * 2 * 1000, clk);
+	iidr = readl(priv->reg_control + SBSA_GWDT_W_IIDR);
+	priv->version = FIELD_GET(SBSA_GWDT_VERSION_MASK, iidr);
+
+	if (clk) {
+		/*
+		 * Single-stage mode: reset after (WOR * 2) ticks. WOR is 32 bits
+		 * on watchdog version 0 and 48 bits on version 1 (SBSA).
+		 */
+		if (!priv->version)
+			wor_max = U32_MAX;
+		else
+			wor_max = GENMASK_ULL(47, 0);
+
+		plat->max_timeout_ms = lldiv(wor_max * 2 * 1000, clk);
+	}
 
 	return 0;
 }
-- 
2.50.1

