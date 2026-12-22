Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AC38606A333
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 10:18:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PezDHg/r;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=G128sHvJ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1999B605B1;
	Tue, 22 Dec 2026 10:18:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UalAYkAK8nI3; Tue, 22 Dec 2026 10:18:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5C249605E0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797934728;
	b=pHYsH3Sa+6rT2+aPZ3rySg+oHwTQbp26ez4JGxb5KnOqF3FDU1LMHv+CRILf13CylOp6
	 D4aO10p18pkkCXNWheYUepBVpKNKniYpwbDxkeqwNIkBvsH3f3W8dtBJ3Yc3AWL5rSHoy
	 feT9yE3Pcg5qpnAuep6q6I2eMCnxI4nVbb5G/lUOTsKC2RHuzPBbVd+6gG0zguDzhK600
	 dqoFgvi1gkdPRXQeixaMrDORyFHBVAO1fOq51nxIyBfsxAQweUceyRSkmCCuxi+Fu02Ny
	 dos8dDpkbyK+3Jq3cusriirwDICwXDvxmANZfNFaCPMwCPkd+/2ni1lIfZ19mELydrQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797934728;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=U4oOdGJW2M++Acfm5StVDPtDvkT+N3C6wul1Vg3I00k=;
	b=CHONsX9WwwmihManjDXWJsm+V0gFGIelXWVZlhBV/YjLh0hnxA4t4c9iEjV9pPIpYN5m
	 94IIhyYPjacKx2xWzmAa36Hsoyrp+/8p9CWqC3YqU5IvFv27sF5bCQ+e816y8/0zlqd2j
	 Hap9/okoO79lJu2bTGgGkocGGQLOJ9CoiJdOs+Q2uDw6GOdIyyTlCxa4NeUWB9L77G1VI
	 VB+LNRxqS9h50m4X90WcEGWy5jWWECyYXSHXDQ0g8c37V4Q/06nICdlhKQi5LYbIbZRQS
	 2huDjygTck4zasxQR3nGcTgWH7mI2y1P62PBf4zsUI91q11ThmhxKeSwGkbmsmX1ktQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797934728;
	bh=U4oOdGJW2M++Acfm5StVDPtDvkT+N3C6wul1Vg3I00k=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=PezDHg/r6hSFfoqTiCdOIHyXNK+WRdJNURlcrpw3VrgUGICcAlg9UEEQkpYb1A/+w
	 r65+KCb1HoTSN6ZnN+Asvjor0zP2WtT+KWILTnkWudzvaw1RtI9FVLBEnJ3YYf7AWa
	 XLOemoBcSCIGk7qwwD9zDFrNGYY0gyGaM3SaPHF9kboNTOL90TYehryBAJ+EPH/25n
	 OEHUG4BJGsoJPWCjl9OYNNkfFuJvR0Ax+zeWJOVfX2sgpK1w6UUcOVLy1UHKKmYLKQ
	 dfkcK8croalPte5ySnK9+mak6zTU2pkr5NlaKkzNeU0BXxDZi6yo0wzQu+MLnjvWMc
	 J6XjRRGiff2Tw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5C249605E0;
	Tue, 22 Dec 2026 10:18:48 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3672A3DB
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 10:18:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2606A40508
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 10:18:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QjHD09ziKIYC for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 10:18:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3793040572
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::102a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::102a; helo=mail-pj1-x102a.google.com;
 envelope-from=william@wkennington.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=wkennington.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=wkennington.com header.i=@wkennington.com
 header.a=rsa-sha256 header.s=google header.b=G128sHvJ
Received: from mail-pj1-x102a.google.com (mail-pj1-x102a.google.com
 [IPv6:2607:f8b0:4864:20::102a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3793040572
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 10:18:45 +0000 (UTC)
Received: by mail-pj1-x102a.google.com with SMTP id
 98e67ed59e1d1-3b9c5e97dbfso357771a91.0
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 02:18:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=wkennington.com; s=google; t=1797934725; x=1798539525;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=U4oOdGJW2M++Acfm5StVDPtDvkT+N3C6wul1Vg3I00k=;
 b=G128sHvJ/yyPpBURR+uVkQxed894yXCqdjFfpEmaGsmHcfBxyTmwIdEhqm62MljgCG
 pWs1sAUvS55LoNCYf5zYqx1wLP3T/ReOFW+Ug1aJ8sPKhT8GT3Rf9j0aB2mi/WXb34pK
 HrGuSNnAD9EXxcxUKydZqcr5jQBCQwUnfC2v7ApwGqWmlYUaq27wCGhxPvJS/OgyJgEn
 ITgyuYYOt77fEL+ZboDtqiukFf6uWrP1Aom+G9BRfp2U+h0tjNPv74nU8v4UJjteSaA/
 5nTUeYoDOvXQDwdrAjg4OR/W0qYOxR826v6kLTuftInm02sofQlPtq8bD+G8nCB5dirQ
 AwuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797934725; x=1798539525;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U4oOdGJW2M++Acfm5StVDPtDvkT+N3C6wul1Vg3I00k=;
 b=vRFr6y70OdyyELBYEcpCARyUpoH+QywOB2lPHNyOw0ozCl8Pl/xg8Alk+79IMxte0t
 e0cEjEKdzUWOaeLJJbTPP3rstJsMSpvBQohpcQ0R7Aj1tIU477l8E/mUigiyxUd3sygE
 hExz1epeFuXAqWj8nlNlyck9+9/sh/qpFtZ4CdoLZxDkhGzLzWgtMXgo6xtfv75l83x4
 o1I7CAG3nnWUS5uGOUGe+zNz0asfeYpZsBREzSP483OewGZpOLtOghusouf4TX6ZVlV3
 pbULayzzwQPwdkbSAnN+JwFL5F7srWwnOsLjgbViFse4IKUdju2spcOg6yjNgP1dX7C7
 GkTg==
X-Forwarded-Encrypted: i=1;
 AL+hErGfGK3126rQtzonZZugeZNxw9rX7ZWAN0LyljsJXTVT04eSkDYVyTri9O+4IT34T7saJIeR6rw=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHFz5QsZoIIa4UcpQuJJV7iiioNE5wHupLUiyZoLcEecRkZxWIO
 tarJQcvZj3zZgInoVaewOkd1IwCGI09S/9l/IeNqCOAiF4MJtpFxFiVvQeuYZxANlHI=
X-Gm-Gg: AZFdTZd4kwbaO2q3kvTYq3IlOBnygoTlExUWLl6cOw7RPNm7vCwx3uFDQyzeOGjlLq9
 1S5xv0H/hBNAfrQTHg1Vk2qegvKyKcPGShCQKPnIpqcEizRPXEPcrfF5BtF2RsG26fTqCD82okM
 WNup8XRuBVtpJx8eMI46Vy4rIUWRGyJFNQbProjjGjfPkghRuQU+kwtgfxjSVK+fLezncYbeiS/
 MV7oubF4wRlZO8iUSEyH8ccBV1mHVVgMa+V+2ztue+Uo0UBHPIA/NKOLS8K2pQLxryfgHjQ8YW/
 uthD4uiffMEQs7UHEhZ5IfyhKCwCKixLGZ8tMa44KjIURtQcAYKZoqpC4wC5Tavlc2zaojBOtvc
 MfBBjpuugvLUrOSTCayyAnU8KUGpvybXxW8SwnacCuc3ido5dW4CHENmUg5mo5pjWIer+8r7XnW
 oTkBEq98tOM08dwp0dlamnZkzmmt2v/fPCVyEEsLwTAeSJ7TjvKh+g+pugs4zTUJLRzEif2uCs7
 mgby91cgeDtmYPLgMb+hYHZ9PQCRa4Nywf+0zrxN8UogvQuhxPck7TDFuyLtCkNaZn456LmKUve
 XMmTO5ZHDzywvGpKKFzvozOyTcHyrtI/DrJb/rw7RtW15o/V34quvCZ9GBwVA1pRPNje5tJab68
 CL50iaAF9zPfzTaQ55SsZw+xFnQ72kQo67X4=
X-Received: by 2002:a17:90b:1a8b:b0:3b3:ab75:c940 with SMTP id
 98e67ed59e1d1-3bbbb44f27emr1608371a91.18.1797934725070; 
 Tue, 22 Dec 2026 02:18:45 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com.
 [34.82.163.115]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f246287a43sm8008838b3a.43.2026.12.22.02.18.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 02:18:44 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Tom Rini <trini@konsulko.com>,
	u-boot@lists.u-boot-project.org
Cc: Stanley Chu <yschu@nuvoton.com>, Jim Liu <JJLIU0@nuvoton.com>,
 Tomer Maimon <tmaimon77@gmail.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Subject: [PATCH] board: nuvoton: arbel: Allow disabling GFX via devicetree
Date: Tue, 22 Dec 2026 10:18:44 +0000
Message-ID: <20261222101844.848246-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On headless NPCM8xx systems that do not use BMC graphics, U-Boot should
be able to disable the GFX core rather than exposing it over PCI and
switching PIXCKSEL to GFX_PLL.

Check for a boolean nuvoton,disable-gfx property on the
nuvoton,npcm845-gcr node in board_init(). When set, lock GFX off by
writing MDLR_GFXOFF (GCR MDLR bit 3, write-1-to-set until the next VSB
power-up reset) if not already set, and skip the PIXCKSEL_GFX clock
selection. Also skip PIXCKSEL_GFX when MDLR_GFXOFF is already set by
silicon or earlier firmware.

Boards without the property (such as npcm845-evb) keep the existing
behavior, allowing a single arbel_evb U-Boot build to serve both
graphics-enabled and headless boards via their devicetrees.

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
Notes:
- Based on U-Boot main (904d52b8cc8, v2027.01-rc5); applies cleanly
  on next and without conflict alongside Jim Liu's "npcm8xx: Fix
  SGMII link issues and add A3 chip ID" series.
- Companion Linux dt-binding patch: "dt-bindings: soc: nuvoton:
  npcm-gcr: Add nuvoton,disable-gfx" (sent to devicetree@vger.kernel.org)
  so it can sync into dts/upstream/Bindings/.
- Build-tested full arbel_evb_defconfig (W=1 clean on arbel_evb.o).

 arch/arm/include/asm/arch-npcm8xx/gcr.h |  1 +
 board/nuvoton/arbel_evb/arbel_evb.c     | 14 ++++++++++++++
 2 files changed, 15 insertions(+)

diff --git a/arch/arm/include/asm/arch-npcm8xx/gcr.h b/arch/arm/include/asm/arch-npcm8xx/gcr.h
index 20230d64e6b..ed988ca5b83 100644
--- a/arch/arm/include/asm/arch-npcm8xx/gcr.h
+++ b/arch/arm/include/asm/arch-npcm8xx/gcr.h
@@ -20,6 +20,7 @@
 #define MFSEL4_ESPISEL		BIT(8)
 #define MFSEL1_LPCSEL		BIT(26)
 #define INTCR2_WDC		BIT(21)
+#define MDLR_GFXOFF		BIT(3)
 
 struct npcm_gcr {
 	unsigned int  pdid;
diff --git a/board/nuvoton/arbel_evb/arbel_evb.c b/board/nuvoton/arbel_evb/arbel_evb.c
index aa2bda25e79..b21d2df6926 100644
--- a/board/nuvoton/arbel_evb/arbel_evb.c
+++ b/board/nuvoton/arbel_evb/arbel_evb.c
@@ -28,8 +28,22 @@ DECLARE_GLOBAL_DATA_PTR;
 
 int board_init(void)
 {
+	struct npcm_gcr *gcr = (struct npcm_gcr *)NPCM_GCR_BA;
+	ofnode node;
 	u32 val;
 
+	node = ofnode_by_compatible(ofnode_null(), "nuvoton,npcm845-gcr");
+	if (ofnode_valid(node) &&
+	    ofnode_read_bool(node, "nuvoton,disable-gfx")) {
+		/* MDLR is write-1-to-set; cleared only on VSB power-up reset */
+		if (!(readl(&gcr->mdlr) & MDLR_GFXOFF))
+			writel(MDLR_GFXOFF, &gcr->mdlr);
+		return 0;
+	}
+
+	if (readl(&gcr->mdlr) & MDLR_GFXOFF)
+		return 0;
+
 	/* Select GFX_PLL as PIXCK source */
 	val = readl(NPCM_CLK_BA + CLKSEL);
 	val &= ~PIXCKSEL_MASK;
-- 
2.98.0.rc2.307.g244b56dba8-goog

