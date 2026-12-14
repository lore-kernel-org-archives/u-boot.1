Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2FCE606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 10:55:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=oBIXohfV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fdu0xXz9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8E15C4070E;
	Mon, 14 Dec 2026 10:55:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 96OcTMod2KQo; Mon, 14 Dec 2026 10:55:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C222D406F0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797245752;
	b=gPvwSkJhOFIECEZkTG9dpzuT4iSA9rpecrxz6rQWyO/ehKm3wtq1ZUBB2/OMBjphZHPJ
	 BrZEp02e3rBgUPfmRU33kBwgGiMwfUrCz5lIeP0W3EPk7kRUflXybxYvBUNZCLymnCdHp
	 p3gUm1OinjxY6gdY3g7yyK3bbhtolke2X0qO3/Ig2AxUXcWB6sj2KMML5hQEOgTjF4EmN
	 u+iCAhtocU37RQj7XhV4cZQfrnjlnmWs2+d1yWt7kUA0NOHvcmsnpalEMBjPrxIyhM674
	 QaI7K403CgBLD9qxSpa2YR6XJ+RPESKlIcsbLUABBiynftU4OgsKcRlnIVBkFYPKY/A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797245752;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=CJLz5dZe0EeTFTdDT4aBjp3fO/Iqdex1fmx2IMDwu6A=;
	b=YTOnCciOlOmaxvbAaSLoXXApgRkrod0zZgWGr4nUbCrfy88byRVaws//cBKFn7VVjaD7
	 eyYx1uCS9LVUGEy7bs7FQqJ6N64X40/hwofH1cZHeOnpoNq/stAcKQnbY1XnuGYq8Se0+
	 81s2K+SVtp0p39YRuCkU+j1tpz+34IBw6hpa5yXC5b6RZyriPO9BOj6AtknBdtttJ5IzG
	 J8HlahaXyuU2JUuu5kE29rRSYb8WS3OVh326lhy9oTGGxroqS27UgxDxFHW8XOLETIy75
	 vE2EZucoyi5qinlFBvfI17XI/ws9OSydix8+eB3IabDkPbvmap/c0K5Vh04ZDjT0DTw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797245752;
	bh=CJLz5dZe0EeTFTdDT4aBjp3fO/Iqdex1fmx2IMDwu6A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=oBIXohfVoMBY7/19uqKZW9MDA7jUVj2p1gJLrfdgptqwV+Vzoh3PjMl+e1RBXyaUT
	 LxH4IjkVr+nJfq1hKHqpAmXDjrl0dM1seMMQYmTA4GzITvCNm5BekBCg6ndeZ45pWy
	 +N12ZMlAtpePraEmhM8B4BH5Pk4ILY7rfD4gTGAOT9fs1RHKhIeubrLf90raj8uRzp
	 DNdnQ8QMJgx5ahDewbYLDOm0IGPw19m/OA4DYp7nwrbuL6JUTObbkAfTitgFZ4SwvC
	 8WiH0BNcog8DxtZaQFPydP2+UgRRKRvUWyFQY0n9/rNMkE3B9J0j+0xQXanviCzILo
	 R5Wk4ls0bY+6g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C222D406F0;
	Mon, 14 Dec 2026 10:55:52 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5A82A372
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:55:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3BFCA6072C
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:55:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SRWmKNaRrgwm for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 10:55:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6957D60712
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::433"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com;
 envelope-from=mehmet.fide@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Fdu0xXz9
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com
 [IPv6:2a00:1450:4864:20::433])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6957D60712
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:55:49 +0000 (UTC)
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-4a42b34e930so2341468f8f.2
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 02:55:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797245747; x=1797850547;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CJLz5dZe0EeTFTdDT4aBjp3fO/Iqdex1fmx2IMDwu6A=;
 b=Fdu0xXz9XL/JpxK/p8yWZVVYy1d7pMWZZByER0kh7pVrbBpUqjZphY3gbtFb394grQ
 SYpo1w/5uvDOmcitwJcs8wgDaxM8QHDbGlsEFUildmZa50AMddv8GD5+18d4jxlCFJCS
 PBMuPqVCvp1g9S3hvSVTg1UTn1q+thWNOwh3Olb3aHVWnTMJftKH1kF2slKLlxOyMG3N
 hLPWPNm1PfeM9SWvg9rdW+G3XFjvwdsizikAwpkjNtt4Koj5Mqurm1QNHh48tmd1pE/G
 iUTDwJiVAfE+wlOykQvyZ6ItCVlI4y5I9aEyFvXpSMOn7V2vKZcxg0CNjRQ+lS4vQF5H
 OLkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797245747; x=1797850547;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=CJLz5dZe0EeTFTdDT4aBjp3fO/Iqdex1fmx2IMDwu6A=;
 b=WFs1gj0JyULmxZfUTE8Vre6PmM0nDa5wGajyOK2HfEMKxWPpUttsycqEfqAFYoFC70
 bgXxs3EQro4GE9dN7kGb15WFrOH/H0IxG+4GQa615JFT/kAX2v58tJ0Pa3MqaeKCKMP3
 km7OvTwuN+7FYXTvHVKVWUcD9PNSPFJ0J9aQiOzU7OwcufOs255FIY5bNMsQXC1Wcf2R
 uFO4btiiMpneqdF5PzJN+IyW97HHuimNEFKS7Bg5UNUQy/l7bJb+551p1Ebi1qjqGYv9
 dxzDlUmlI+YnUn0UuCfiFiJyCX1hRRe/c+fgsAkYLKb5jZDyQ7NMKrP2dEouKkVtauow
 0/kA==
X-Forwarded-Encrypted: i=1;
 AL+hErEA1CiHsemClUYJODGRb4yaY3MeyBRvkLwvsu428gp9QG/L6vKn/qMVpCH67GwNjdRiHo0wAFY=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFH4kRPDzBei2JG0BVXQO2hUcm3n/NYDRyTQD0mS6ocGNYK3Gu5
 DS3ciXv2xDDdey1iGmck6QpBUPXw7RB56Oc139ZXacM0VTgQJugNjMYL
X-Gm-Gg: AZFdTZeKZ5s4bP9Rt79PMQOkxumzeZh7xgbwXh6OE7iUIvwF7gYmczk9utR9/Gu3VMa
 UbZGvGxq2zOEgRXj7WjVKBKlD5629rM1JIMAF4bHSt+YO2cLZ+lXxex9gMwn2W22eaZcq9yBCrZ
 gLbW69q1ZxfKeJ+WRpp1miQkIWCyglxYTrwQ9JQvZmqndLPIiOHGPmD/Rma7O36Ih68gNCQWRDh
 MyHqCGBZTUKZSEslmYdY9Z/iwAeCEzspWToinVRufWp5ZlmV4HB08v+4bVWvKxn3fodyQpLRr2t
 nK9+VOlQCrskA7gQO2chKO73drAFFUFvGqxO3UKlDbd4IK6P7/IE7d6JdWzepdeLx6+6FGLnlhe
 FLbmP+4yYsDT6ykT37BZt0YEWlHCloxwpOVvvFus4xYUdKuHOAWE9qnldr2bF2EE5CT4c93ub98
 P0+Kps6u8PpoLJC87Zwvyq6ewqlL11WTyUQ2uUZtTO/VMNwxFr2ssZImf4lMPSi1Du9McAdG+qC
 iUvi0OHPupRqclETZgDxbU46ghCBeYCgr4JGz+qUqMNiwLb4VrSW+9i0qIUmwJQwYFe7+aUKD1Z
 nV7ncYF+D0rOBNEZqAT01MmdbaYYEVQqFCY=
X-Received: by 2002:a05:6000:2283:b0:4ab:f5b0:a7f9 with SMTP id
 ffacd0b85a97d-4e4e23bf672mr10876402f8f.4.1797245747281; 
 Mon, 14 Dec 2026 02:55:47 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c2091ecsm9655279f8f.9.2026.12.14.02.55.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 02:55:46 -0800 (PST)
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
Subject: [PATCH v4 2/9] clk: imx: pllv3: wait for the USB PLL to lock
Date: Mon, 14 Dec 2026 11:55:35 +0100
Message-ID: <20261214105542.2553543-3-mehmet.fide@gmail.com>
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

The USB PLL enable powers the PLL up and returns immediately, so the PHY
can be used before the PLL has locked. With ehci-vf on the clock driver,
one usb start in about 40 after a usb stop hangs on a VF50. Linux waits
for the lock in clk_pllv3_prepare(), and the ENET PLL does here, so poll
the LOCK bit with a 10 ms timeout.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/clk/imx/clk-pllv3.c | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/imx/clk-pllv3.c b/drivers/clk/imx/clk-pllv3.c
index 517f4797aea..b2964e77905 100644
--- a/drivers/clk/imx/clk-pllv3.c
+++ b/drivers/clk/imx/clk-pllv3.c
@@ -146,6 +146,20 @@ static int clk_pllv3_generic_disable(struct clk *clk)
 	return 0;
 }
 
+static int clk_pllv3_usb_enable(struct clk *clk)
+{
+	struct clk_pllv3 *pll = to_clk_pllv3(clk);
+	u32 val;
+	int ret;
+
+	ret = clk_pllv3_generic_enable(clk);
+	if (ret)
+		return ret;
+
+	return readl_poll_timeout(pll->base, val, val & pll->lock_bit,
+				  PLL_LOCK_TIMEOUT_US);
+}
+
 static const struct clk_ops clk_pllv3_generic_ops = {
 	.get_rate	= clk_pllv3_generic_get_rate,
 	.enable		= clk_pllv3_generic_enable,
@@ -153,6 +167,13 @@ static const struct clk_ops clk_pllv3_generic_ops = {
 	.set_rate	= clk_pllv3_generic_set_rate,
 };
 
+static const struct clk_ops clk_pllv3_usb_ops = {
+	.get_rate	= clk_pllv3_generic_get_rate,
+	.enable		= clk_pllv3_usb_enable,
+	.disable	= clk_pllv3_generic_disable,
+	.set_rate	= clk_pllv3_generic_set_rate,
+};
+
 static const struct clk_ops clk_pllv3_genericv2_ops = {
 	.get_rate	= clk_pllv3_genericv2_get_rate,
 	.enable		= clk_pllv3_generic_enable,
@@ -429,7 +450,7 @@ U_BOOT_DRIVER(clk_pllv3_sys_vf610) = {
 U_BOOT_DRIVER(clk_pllv3_usb) = {
 	.name	= UBOOT_DM_CLK_IMX_PLLV3_USB,
 	.id	= UCLASS_CLK,
-	.ops	= &clk_pllv3_generic_ops,
+	.ops	= &clk_pllv3_usb_ops,
 	.flags = DM_FLAG_PRE_RELOC,
 };
 
-- 
2.56.0

