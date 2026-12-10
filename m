Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53C73606A325
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 23:09:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=GL1AmveT;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L5kTjOBS
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2E6C98203D;
	Thu, 10 Dec 2026 23:09:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cGUV-c46tgLl; Thu, 10 Dec 2026 23:09:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CD7B482098
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796944193;
	b=cus8kjd83Q+G9u+AJlw6FF5hhiOOic7FamIhfdI3Wc22rNaifX6SvQ7EGcJPOY9JBu/P
	 VCxbdC6pSNqcu4WZdENGtjdU7QfuW9IJvzlOlB7inpn/ZriRU3RSN0RBwdOspys2qyo02
	 fYToCuBlsRsPQEsCOCr60AL2TTgej9S41MmCqoWkcIyAINCTS6eFyTZ9dzkSUOrxSVf/o
	 t1lEiKlyJWSwJFgG4lzZkkrRVnzV184Ol2VRDN0/Nsw7+b7eN0dy2X53qrSdXfi3ag0Dv
	 vla0nzLb+By/Fyr1gJ+r2VgXY4IyH1+rBGA/EEtmJZAsRa9fdXmflqCup6bXXkIoxsg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796944193;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=wkb6DxECczGf7xIBnzEqC5O+m3jHhxd7Zbu4iMc13jk=;
	b=CHQgKrC2Xwn4ungTeH1r8Ttg4yf2dOAHUy1ThA2RPtwN07sf6axqkylRVqZkkXjnqjPu
	 4ZRHiq0cEiQp31b7QZjRIQoi4nZKKK7IbPxmqJDZlPTxKNNAUPxzr5tgwVeWMI2Z7RmTr
	 rq6ex4wETehIfCkjTVMYuHFZSSBIdVuLOTei8I5zhP5mOAfAdcFt/uiMNVnUuhTEjj7/u
	 2zfEvx+4kCc1555UAuqr99TlJaQIN8UYym09xmfd3vdZhtgo7fMFBGhll7ufxihRTyATh
	 ncEWfo2R8SnYq4IROwQkYmTK0mrMl014EX8RwdTYIZkxL/CTO0/0dfrvPCFyPxDI56A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796944193;
	bh=wkb6DxECczGf7xIBnzEqC5O+m3jHhxd7Zbu4iMc13jk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GL1AmveTqgXkKi6w1o4DWOmEecJ0zeuNNhxKJAOAihMwLlPeHSjRLW4F/poNfmMKh
	 MujtGRpV29sjtBIUsyeKlbg/3RuHJoHQneXekgQxGOARxaPgKak76mFuww3hcEOdgM
	 pzlyQ7PKz2WB5pOMEAYJBpmMDhXWuVN4cnEq5hkEhsjXu7j8hh4zst1PWMtFUlXcrZ
	 dWfYW/J6sF8J3r3zWvbHXYnZdiDMMrbnRWeb0o0wlEFKTQYVQOyaGCU7VCzLM818OQ
	 6AJBYJj/dh7iof2FOaNGKRKSCoaLhtmacCzGkdKhG7CfiRA4B7qjtFNLLqDKv96W8O
	 GeLUrgac70/AQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CD7B482098;
	Thu, 10 Dec 2026 23:09:52 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id EAB74317
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CF5F440658
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iMBRcXe6H6dF for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 23:09:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 34CE340149
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::233"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::233; helo=mail-oi1-x233.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=L5kTjOBS
Received: from mail-oi1-x233.google.com (mail-oi1-x233.google.com
 [IPv6:2607:f8b0:4864:20::233])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 34CE340149
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:35 +0000 (UTC)
Received: by mail-oi1-x233.google.com with SMTP id
 5614622812f47-4d198f1a591so93938b6e.2
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:09:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796944175; x=1797548975;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wkb6DxECczGf7xIBnzEqC5O+m3jHhxd7Zbu4iMc13jk=;
 b=L5kTjOBSZ5AuCamR3SlUSFAxf6OZtcKlAP9NrB4zut9+6c3oXmsXZ1LI9YtM0PXguG
 SOEZQqAqs/LzMnfMsvV5VjKq3i9SruyxNZdQPZBbiCGhwfX+WDLBK+nfvuGMdl11x5WS
 XLxLcLZzwyZ/YB0Aj8jQPqoyypYsaz2VM/vyngLFUPp66r5NnIrttlbI2bTu2A/87VrH
 FSUPopqqaiA4rvod9UAK0pmbpjXVLtWNyxAIQib+O1x3nu8J/Ocax/R7VHqNFXjXKVcq
 yo8beKLkdctTSftz9JwZxYP2d1MTLdD8aaeshHOKYX48EkN6kl1DhwRye6g34W0GgIdC
 Omgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796944175; x=1797548975;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wkb6DxECczGf7xIBnzEqC5O+m3jHhxd7Zbu4iMc13jk=;
 b=Tmz+syZyiU6mYhTBW1ccp7hKAHJKtP9vmeDmt+Eiv8wvXTLXP/nmAPK3SBcDngCsUo
 a9ORrpEIZKhLkSROf5+i/IyZxOLhzGRRGZGmUp+Eo9LAYpou3qMnogFtHc0cmmlIliTK
 NRZ9rFcQoDFh0Ra31bnCBJ1iuXH1icA2tZL285CMH/Vrf1I2w4y8c8+QEjtdqrozskYG
 Z3JvrblgNeLleqmdzUg3WzJZnk4bl5+D5kip6Wth45tmdj2SXJmxvi+KFvLPX83vukIA
 QGv20Dy+AvhU/zAgcjpp1ZbQDiEKc6mniqgV7jX80YpQaUtAq7lqAofme3klJwo39BF4
 akDg==
X-Forwarded-Encrypted: i=1;
 AL+hErEUMARP1ayiBEXWoRqYjrRNIXPcwUOPPrVCQ+EMLyQAOBXlmNuLNq7Acy2lI3H8R1HJ9nVexYA=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/L6nCqTM87mvyUZcPNeY/CP2t4biBIguMPOaQRlU3tHNMFoctM
 cpIPpIxa70Cd812P7F8EtyM+gLKZ4aMnf5NGelJHeZ6hDIxok9PGKC/L
X-Gm-Gg: AZFdTZc0bipP4lmPMVGPmrxfeoeb/87i7eKXozNmbfmCE58HfTj4T7kNNDsv85TA3Hg
 s+PKu59o4YOl1J+ON0Xov3WELY5Mwv+FVFFPdg7PjeOr2ZBplfMIHUygG19BvyBcLbWy93DdnDg
 ZL0HI2B8SLu54K+W7V43Afl2ibeWW9xqw1OqeFRrG2/acMHxtl0cWOm6SF3vBoVOXbms+w4B6Sr
 2g46vdMMx4XzJ0Iy/TsCarjm2NFEuS47VFSqgqvFKxJUBq4XPKp5RCr+3va3fXeNxI2iAg5KO7S
 rKMrs19mhJvTgYFCDfjNHGW7Gl4BE/1ljLbMLsBdcfdpUT8UUIq+JFIxND2u2ssXGkLOfhja0rt
 5QMpmrntMcKRIUHUuO/33apX/zL+BJxc4Pp4l/KrD5/Y/+zeMwKFfIuxXm3PbY2AhQDppERcc89
 hl7TRRJFNaA15WE7vVQlscVgbQ4eF3vQbFjcWo43foX80xkn2vlkw/zG4PaZE+UGMrbXFwSZDaU
 1ZGurJyO5rDLD18eQRZy9I/JH8gnQ3egEDp0vbDmbjqIkm2cogSNQmk+GovpXN55XCBD/y2H2q2
 5Hj1m6W45JyrLGDbIwGnFdAyMnzgoPrvE0M4JR+CWF5UMCjjJzvSrRoXc9c50jq6eKBntzCDmWr
 XHfcNYu2A+n5FPbMym4yrsgu3RwhWHvd68wxtpFNJQz07I/Q2knpmOaJZTOc4ChCxrAgBNizZMO
 zYtvSrd8fYqoac2EBW32yC+kaIiHsrjpFW9ECmGM3OOP48Iaz8luyYs2Fp1ppfZJEYcS91TVr6C
 8Q=
X-Received: by 2002:a05:6808:191d:b0:4ea:18f:64b0 with SMTP id
 5614622812f47-57fc6337421mr1114279b6e.67.1796944175065; 
 Thu, 10 Dec 2026 15:09:35 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57fc94f5f4esm246645b6e.13.2026.12.10.15.09.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 15:09:34 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 16:09:19 -0700
Subject: [PATCH v2 17/29] mtd: nand: sunxi: skip spare transfers on
 successful data-only reads
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-17-d1da81f81c67@gmail.com>
References: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-0-d1da81f81c67@gmail.com>
In-Reply-To: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-0-d1da81f81c67@gmail.com>
To: Michael Trimarchi <michael@amarulasolutions.com>, 
 u-boot@lists.u-boot-project.org, Stefan Roese <sr@denx.de>, 
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>
Cc: Andre Przywara <andre.przywara@arm.com>, 
 Richard Genoud <richard.genoud@bootlin.com>, 
 Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Tom Rini <trini@konsulko.com>, 
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, 
 Ralph Siemsen <ralph.siemsen@linaro.org>, 
 Eugen Hristev <ehristev@kernel.org>, Stefano Babic <sbabic@nabladev.com>, 
 Fabio Estevam <festevam@gmail.com>, Michal Simek <michal.simek@amd.com>, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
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

A read of corrected page data can still fail if an unnecessary spare
transfer times out. Read parity and corrected metadata only when the
caller requested OOB. Keep the raw spare read on an ECC failure: those
bytes are needed to identify an erased step.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/sunxi_nand.c | 25 ++++++++++++-------------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sunxi_nand.c
index fecc427ebf2..cc167e89c63 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.c
+++ b/drivers/mtd/nand/raw/sunxi_nand.c
@@ -1058,7 +1058,8 @@ static int sunxi_nfc_hw_ecc_read_chunk(struct mtd_info *mtd,
 			pattern = 0x0;
 
 		memset(data, pattern, ecc->size);
-		memset(oob, pattern, ecc->bytes + user_data_sz);
+		if (oob_required)
+			memset(oob, pattern, ecc->bytes + user_data_sz);
 
 		if (marker_len && oob_required) {
 			sunxi_nfc_read_column(mtd, page, oob_off);
@@ -1095,18 +1096,16 @@ static int sunxi_nfc_hw_ecc_read_chunk(struct mtd_info *mtd,
 		if (ret >= 0)
 			raw_mode = 1;
 	} else {
-		/*
-		 * The engine protects user_data_sz bytes of OOB data per chunk.
-		 * Retrieve the corrected OOB bytes.
-		 */
-		sunxi_nfc_hw_ecc_get_prot_oob_bytes(nand, protected_oob, nfc_step,
-						    bbm, page, user_data_sz);
-		sunxi_nfc_read_column(mtd, page, oob_off);
-		sunxi_nfc_randomizer_read_buf(mtd, oob, ecc->bytes + user_data_sz,
-					      true, page);
-		if (nfc->io_error)
-			return nfc->io_error;
-		memcpy(oob, protected_oob, user_data_sz);
+		if (oob_required) {
+			sunxi_nfc_hw_ecc_get_prot_oob_bytes(nand, protected_oob,
+							    nfc_step, bbm, page, user_data_sz);
+			sunxi_nfc_read_column(mtd, page, oob_off);
+			sunxi_nfc_randomizer_read_buf(mtd, oob, ecc->bytes + user_data_sz,
+						      true, page);
+			if (nfc->io_error)
+				return nfc->io_error;
+			memcpy(oob, protected_oob, user_data_sz);
+		}
 	}
 
 	if (ret < 0) {

-- 
2.53.0

