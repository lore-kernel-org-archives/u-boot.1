Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05829606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 10:56:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=UG52HK8x;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SNY0qpc4
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D07EA60A54;
	Mon, 14 Dec 2026 10:56:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ywN_rlbCftts; Mon, 14 Dec 2026 10:56:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 20927608FE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797245768;
	b=OF3zsBZWD2qdHN/OUjlsnT6VOi4W3AzkfaGbOuA1wFG/U8QEsvgHvynoW8nmN5A+JM7m
	 9uroO0CqVcmu5naJheNs1EQpe6NgdsOHsiOOzVOffbwQd2aA1zcOyIaT5fCRm8rwNGCUt
	 3YeKHK3e94bmWx5gCDNA673zRqKKsMPV3frJMzQEBKSWDTX7OyU2UUBmaw8ybPQplAncL
	 eJGRkfd3lXKYFG91VmT0DULGX+a8vNJ7HNe8IAx59m0sWjF4XfqtHUAadXwg5Q/RFtHl1
	 COV3maIcKSLDpSCix5SBvExiEJoHiDvxlquyL//xHMA59pVSDw886j/FaSovaoTz+aA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797245768;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=qWMdLbMIkSLAuBTDXWNywgeLXNL+PmNV4gxI+OobdX4=;
	b=Ph6odYwGUB3M/TU2kr5Q7Fy58tWb+zBXc/QwUsxXQB4NLbl4Pi/R4ueB92jR8P5LsKPV
	 deGE4ch2kHTqIJqzE6EBeUWgZnkXQJuGILeei2H5GDgLbPnd65k3mhbsf9/b5UgU3Kvde
	 3v3oqwOnqtO1qV59bAMAMxLa+j2FaDVaeOXt9ibp8BTFcnW0uMQVER2T+zIgfho/N+42B
	 XzrnCV2/UJSIPhh9EjwGsZRCYuTf7WhOVJ1RvJ6lBCeB4HyFIbJADhtvpqtE4Z2OEufDB
	 5YV8kwqtQw5PYYQwwZlwW7tjlH17nkIAcQZrkDP/hkFwjtw2s9wetMJJzfrM1iU9/Og==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797245768;
	bh=qWMdLbMIkSLAuBTDXWNywgeLXNL+PmNV4gxI+OobdX4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UG52HK8xPd7CP+eCdP3B5Uzxhy49DQ/GIss5pWxkYlFo3O/bzyUGh8IrgqOoakiGJ
	 g/2HZqupaVcaj4G13Kv8gcijujECV1E1hFF59Kk6kGOsOU+E6woZzfNKpAG7vCt4t4
	 GfPYdbci26IcXAckpnZ0fGKGK9MSYXrg0zt8j/OeyuRUL+vuOh7ZlwOaNF5PAKRrQu
	 zqKVfyxohHtzcODRRLqLIJTk9fm2n5sxLiOAcQO4XQqA45Xo5eIWsYEWpABWqKzLQJ
	 U4+Ww9egSXdXcUjKEggzuiC+toAWrOHRDf7TXDFqM551z2GYio5/ejHZJq5rsZ7u4F
	 gTuBSGHHuu2lw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 20927608FE;
	Mon, 14 Dec 2026 10:56:08 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id AC45ED3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:55:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 923C140207
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:55:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AWqIi8gPBSmm for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 10:55:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org BCC28401D5
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com;
 envelope-from=mehmet.fide@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=SNY0qpc4
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com
 [IPv6:2a00:1450:4864:20::32a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BCC28401D5
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:55:55 +0000 (UTC)
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4bd85564de9so4324635e9.2
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 02:55:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797245754; x=1797850554;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qWMdLbMIkSLAuBTDXWNywgeLXNL+PmNV4gxI+OobdX4=;
 b=SNY0qpc425CLR+2yTig0mNC0ETWqtUbuYMZt1aayhz5PH0YgCx3Sb1iNvCb5HSyELe
 rBPiA3930i4sdkxME9D82EHhEJdeg1sHZ6K+2/gFR6X61RjQLyKnfjVoqy6usrTIRrD/
 Y7AG5t1v8dicmEOVtpNboraJocsURY0+bcL96TrVNesW8O4YDI++ZimZsVFotP7hZmdD
 7l6le4w+rb3pofivgzqjKgzbjKsus+y9i6SFQaCrmPeyO38QmUeBTqnwiSDsjKgigHJN
 QC+OIN4Ci0RjfjJKDNgKyxMhqlsCP5EVFb6grgGuCkJm7Eh6bfWPSW/tRKCjAM8h96rp
 boTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797245754; x=1797850554;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=qWMdLbMIkSLAuBTDXWNywgeLXNL+PmNV4gxI+OobdX4=;
 b=IeRAOWU64hFjn80HvEvK6uRxEc5ZoQLWL7BQmsvwCocrlAUMHbrNHhSZneGZjcD/8A
 99ZGCfgdvr2Db06tdAV9gOlzgMHF1H3RkZfyO8U90qU0rPyMzcd8sWUZJStlvzqGmCAx
 7qrTGT7cej0+ZaktxkixJRXRbODVfnunKmohxfAZZnJspTXKq/ffOZkqqX9ODOJk1ZR0
 YxqI/ESNvgZoHh/FFhuXt2pJudpsVsBJPi+BvZ7r+fX3NgMUW9fzibT1kPix354T7Ccf
 o6epOe7CQGqIYgSHO2Y4fmWqMYCnrF+zytrQWmFVgGCTvp/gRYvTUqNDpzVQ2ifL/rF1
 xglA==
X-Forwarded-Encrypted: i=1;
 AL+hErE231iYWZ49luRRR3lIjX59PPSlOlcvFMKikRxISHp3MweH2VStJdWOYEuvNzodKPvW0mQ4G74=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/7ALho2/2uTfVCNAp36XIcLP03L9n6WjjLUBSNow6rjZpQoI4w
 W54SqnS/EqEwfswho6+oMH4PsQ5uv4117viKkAPB2a0THCHbdv76IQ0URcP00QF7yjI=
X-Gm-Gg: AZFdTZcIPl9+goPzuMDeL3QItLcqGy3q5Aw1Ct3KFbn3yCWrASugKLYn3xKHdNcsN7F
 nvX6WTqzl68cHtTPQtt+EbBc8uy4Bzxb2NGS4UoqYYAJiMqmikLk2v/F7lCaMmeQvwNmqanhIEW
 IyKbYLWmiH1L5sCIeeEwlkLBNyaKXudeyX3OM1xlSN4KO1U92EZHUmY495ZNTFZvKHNKDEczyYJ
 WH3JKYoEAJYF0D1AJzJQyYBHfJSLPC0i/LR9VKaNwvhaVfJRMX7UfOly2oQ+5a+TN+Fm1398Te4
 D0R8ODaYshnWTy/83Mjqw7wxl1cjFZm8WkMyw97CK3EVOFZecdgUBSw/SoSY7GBckXEstkjTeKt
 ZQ++K0PurLfb5D12qrwHI/xrAmF7UQtWe5zOqnUlFSg4XjbdIcp/fEk1ho4VBl//MlEaYgm1sI2
 E9ff1NVRjXblBw4KylNVzU/hR1KPiyedoDfcBsTgEp4c5wiSUONDh8PcndI/NblrhGViBT+DG3e
 wmckPt4Q4qjtSsZY12fhxN3xOZ0584SwHX9gvxE1FD1WU69ayX+ipbctiRmXcEo8rQq4dA/jdS4
 ZGvPdJTU/1/4YOc8d/bS2qgmDHuJLP0kRmU=
X-Received: by 2002:a05:600c:3542:b0:4bb:7987:fbc4 with SMTP id
 5b1f17b1804b1-4bc34d4c004mr132348875e9.19.1797245753665; 
 Mon, 14 Dec 2026 02:55:53 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c2091ecsm9655279f8f.9.2026.12.14.02.55.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 02:55:53 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Marek Vasut <marek.vasut+usb@mailbox.org>,
 Fabio Estevam <festevam@gmail.com>
Cc: Lukasz Majewski <lukma@nabladev.com>, Peng Fan <peng.fan@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>,
 "NXP i . MX U-Boot Team" <uboot-imx@nxp.com>,
 Tom Rini <trini@konsulko.com>,
 Francesco Dolcini <francesco.dolcini@toradex.com>,
 Stefan Eichenberger <stefan.eichenberger@toradex.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org, mehmet.fide@screeningeagle.com
Subject: [PATCH v4 9/9] colibri_vf: leave the USB clocks to the drivers
Date: Mon, 14 Dec 2026 11:55:42 +0100
Message-ID: <20261214105542.2553543-10-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261214105542.2553543-1-mehmet.fide@gmail.com>
References: <20261214105542.2553543-1-mehmet.fide@gmail.com>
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

The drivers enable the USB clocks now, so drop the USB part of
clock_init(). It also powered down PLL3, which the boot ROM leaves
running (bit 12, named POWERDOWN here, powers the PLL up).

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 board/toradex/colibri_vf/colibri_vf.c | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/board/toradex/colibri_vf/colibri_vf.c b/board/toradex/colibri_vf/colibri_vf.c
index adf755707f9..2ef78a5e47d 100644
--- a/board/toradex/colibri_vf/colibri_vf.c
+++ b/board/toradex/colibri_vf/colibri_vf.c
@@ -132,20 +132,6 @@ static void clock_init(void)
 	clrsetbits_le32(&ccm->ccgr10, CCM_REG_CTRL_MASK,
 			CCM_CCGR10_NFC_CTRL_MASK);
 
-#ifdef CONFIG_USB_EHCI_VF
-	setbits_le32(&ccm->ccgr1, CCM_CCGR1_USBC0_CTRL_MASK);
-	setbits_le32(&ccm->ccgr7, CCM_CCGR7_USBC1_CTRL_MASK);
-
-	clrsetbits_le32(&anadig->pll3_ctrl, ANADIG_PLL3_CTRL_BYPASS |
-			ANADIG_PLL3_CTRL_POWERDOWN |
-			ANADIG_PLL3_CTRL_DIV_SELECT,
-			ANADIG_PLL3_CTRL_ENABLE);
-	clrsetbits_le32(&anadig->pll7_ctrl, ANADIG_PLL7_CTRL_BYPASS |
-			ANADIG_PLL7_CTRL_POWERDOWN |
-			ANADIG_PLL7_CTRL_DIV_SELECT,
-			ANADIG_PLL7_CTRL_ENABLE);
-#endif
-
 	clrsetbits_le32(&anadig->pll5_ctrl, ANADIG_PLL5_CTRL_BYPASS |
 			ANADIG_PLL5_CTRL_POWERDOWN, ANADIG_PLL5_CTRL_ENABLE |
 			ANADIG_PLL5_CTRL_DIV_SELECT);
-- 
2.56.0

