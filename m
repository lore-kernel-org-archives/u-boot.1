Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 716D1606A31F
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 12:43:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Beur1GNO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QKb1+VS9
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4D4468126C;
	Sun,  6 Dec 2026 12:43:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yGwMkIbtPXyB; Sun,  6 Dec 2026 12:43:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8F90080DE8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796561031;
	b=rKLB0143Y8I7jPLnnVzjRa8KvyD0y3IJxKUf5Ds2krvik2Ow02Hdrgr4uHEI3+phcE55
	 KdqxjUuu0sdyAKa/720JweFxmSiCQ5HEGq6VJi+avZccNai3g6pzskgF1CGdZtNzb2GqR
	 jaU/h+sa2AZy9EaBm4m2dI4LMxVCrzPgj+vO2ESaqaZJYgiz7CV3DBdems8BOdqxFqF/b
	 vK58t+IFCVPVfszJHaB9o8pLzBz76UYq3D79KZPa1pUMKO+7ZB1Ol4WFjwnYQpo7BALZF
	 pqZWXXrmtlsRZBMu1qhF7R4fD3V2Rm0bxeYSkbcx9fKNVgEHOJ/NkmQIpzyq3rfJsvA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796561031;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=4C35/MEOLCLvJPE9e/RXBm+q00Whl8ugK7leYIhP5FE=;
	b=aByu6HQWUZ2rMQ6DVJdVgNC42qAPFilNDR51Ollccw9Le2oXGR1wTzCA/DeHftent9Eh
	 gCyS76X5Oq/nEAIlBRTHe8+nrEFBUHPJTUFnI1+bqBYFeXd5j7f/f9ibj/txa/bpYCvdD
	 t4huLbg3/HnD24lG3iNkSE+9QWWyT+10WXr4zsW6VMbuK3WJtUnh6w7P0mW5gh1snmamv
	 mxGPKqo3uk+C3xc90pD0osHcKQCu00STcilp5KgYLTdeKymjEzrb82Fxpjl3VdTU2tOvn
	 Cj89QylJeUWFygLOylQuVGh/vZ/rwMK5AM3JHR+LoNFr5W60FBjDVjvwH1b2yzZONPQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QKb1+VS9;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796561031;
	bh=4C35/MEOLCLvJPE9e/RXBm+q00Whl8ugK7leYIhP5FE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Beur1GNO1ny22pM9fnZ9qgwoh8YeRNPztlnwzreJa/LDihoyCxunp2gn0Azg8q3Pu
	 rX5Apx5/j/8Ylq0Uakj5yWXwsu+xKo0pylU/QHF4EoEvTuwouHkw4YRZWMCvPQcHCG
	 LICW49aVj+V5eyb8slEd9YgX+/6L0aPFTPMGQA3/AHt2bL/yJBDVXDsa8X2rI18Qaa
	 DTIbqJV8P6N4yoNwluQFE30UcelMT8sLCObyW2NtUGh9oOL9U25ErMQXIHG7lWLa91
	 AuPe/xLXnyi9n+D0a3m48aW3aCa7VHsSEW0s0syV3V0JM7oO4wskApd3a/vOzerA2j
	 1xlYF+ug/q6Sg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8F90080DE8;
	Sun,  6 Dec 2026 12:43:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 823D376B
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6CD1F81157
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0ZyZ5XK9v0BB for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 12:43:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1E0B580E6A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c33"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c33; helo=mail-oo1-xc33.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=QKb1+VS9
Received: from mail-oo1-xc33.google.com (mail-oo1-xc33.google.com
 [IPv6:2607:f8b0:4864:20::c33])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1E0B580E6A
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:35 +0000 (UTC)
Received: by mail-oo1-xc33.google.com with SMTP id
 006d021491bc7-71ab5e64742so1248550eaf.3
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 04:43:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796561015; x=1797165815;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4C35/MEOLCLvJPE9e/RXBm+q00Whl8ugK7leYIhP5FE=;
 b=QKb1+VS9XSDLXjltrznrI1AE8OvuTIrlc6hGd91x88CNZDjAyl8Hy3bmiddFU4tf3R
 A1LLWWyFdijFkfarv4KdmTLQDFB3yTwyniyZpga8omgU3OOQ+a5aQz0zVGxecu8jOojZ
 mCySUGwnNwzatczlTMHogiDG6czbslZpF5KOkjv8N5uUHleREIuaJ2rpTjVgN+uu5Y78
 RZ/jltvEvQWMalylVR0R9KYEt6bgOLdkDw/dHMa2BbdqejhgX/qPmUoS8l3ATodIBWUQ
 mR0P1jkJqHJifgMh4Gu7YBHt/V3wq8ATH2dXP1cCIb0Mo/yFNRnC08SaaWkeK6CApnIa
 hw6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796561015; x=1797165815;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4C35/MEOLCLvJPE9e/RXBm+q00Whl8ugK7leYIhP5FE=;
 b=UpKIhbFq/kUd+64KsJ6Zy4mnDf7jpHxJdmjPittfKkeGMfI/C+EXVn2QIQ8X+1tg6+
 4nWywU5d/dus3ay3aLxA+eTXcgLcMKYzfNWjZerdPhEy7UaA3Cq/RnOqvtg5V69qB06F
 qgD/7g2YyaUJIhhb2+951fwMYmMXiZ/7IVqFdh6DaZBbX1EbUI3YqF1Xen/TvOo9Wgyv
 cC3Xqy+azeVM/UnThLm1wFGGhT5tULbeLRcsEsdSSrsNcTKBvvKKy4j1YZQFt8N2fePg
 SyXXEYZxTJsjuzUwjuVY3J1AIxJnyHbZ+10Orng3YylGPhY+FORlQuskMRkNp2UfJFOH
 pddQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEDfkQ5GFqYj0bL+5OJUIRpHlepJ/lwrufDu3Rpn64WphwCAwp4HwLDxW3CSxdT2qS43u94D/I=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+oPshepMtrZsZVCmkKurJIozD8mq+8vme20q0F3+wx1QvRL0xT
 y5jnwmkBnzn6JGBS0GrF98mMwGQkLrNGU8HVF7xW8aEty9GG8+H85K2j
X-Gm-Gg: AZFdTZdPrIje+4B+YRD5G2P2sA8q1T6iI9cJBL7IVcTEa0YptCjQcvMVZ0mgi6ifnXr
 +7KjEtlcWrrqa17CksfoGjB/SmUM6Wa1BApWAi4xmh6JDqtTjSigK5Q+w9BYDYac5nJ4pPP2De3
 IlxWKO6Km6U8cyfbqDyjeUuBOXuplM5+fCVewVHDMUqC3QgfsvvZIXnuiIplh/FtX3UiUHAVGtu
 nezECQyurDj8TzzyRIQ5DHvx84xikchLsoH8oxlCQTqoNabT7bCRcLZL91H6w0+7oMsz8CvRW3l
 JYcgXIo80+TZYHReHnlwqJz7JdhKuTr7Y03GU+h9r1bfzaSNlOYocBdVbRDANN0VjGOa8Gvu9Ff
 AlOKI4CEc+siZFJLDdLBLYUiXAMLY6BLaBpBwGvy7Sxzd4OV0YIdIgvd+OiZ0pqkLOz55/708Lz
 /OXQDcdsdAWRS3fXTY/rLedL+2Xxw3innLdj6/6hWNbHCMUHL78W7zFWsPrgwpjvALjX8j+D8kD
 1fSQ8+CRvyrEAxQj3+e4NQ8IkAxfUOZMsQNM608oiQLFHCH0DLUdGf/a2WTC2kbQiIyUEAqnv2Z
 ZtFEuLZF+i4TsyTTv0lC5eo6pGpS/mqCilsfT5PGfg9sY2Totn0n/bzo1rQoMdnGkNNFCazRAO5
 gZYAGxCXurvthjAlEUrpLSsNpvzQlzzG9ki2HaF87ZrKf4DZyEbuBGYNcBev+XRaSxLQ6ddfsML
 USHBCqBoiKKFsJrNau0gTgu9aW+KFm/eAcXfqS92oEARKt+hqTDQb8T2CFHhB6+n44h3+zESc8N
 O8=
X-Received: by 2002:a05:6820:169e:b0:71b:d0d7:7286 with SMTP id
 006d021491bc7-71bf1ad0206mr6514424eaf.2.1796561014803; 
 Sun, 06 Dec 2026 04:43:34 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71bef100275sm6725770eaf.6.2026.12.06.04.43.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 04:43:34 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 05:43:16 -0700
Subject: [PATCH 19/29] mtd: nand: publish a device only after MTD
 registration succeeds
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-19-0b50b0d379ec@gmail.com>
References: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-0-0b50b0d379ec@gmail.com>
In-Reply-To: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-0-0b50b0d379ec@gmail.com>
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

When the MTD core cannot register a NAND device, the NAND command can
still select it and the probing driver sees success. Register with MTD
before publishing the device or counting its capacity. Restore the
original name on failure. Keep the NAND command usable in builds
without the MTD core.

Fixes: dbe29e36a4c2 ("mtd: nand/onenand: Register mtd device upon device scanning")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/nand.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/mtd/nand/raw/nand.c b/drivers/mtd/nand/raw/nand.c
index 36054492e18..327dd7d4859 100644
--- a/drivers/mtd/nand/raw/nand.c
+++ b/drivers/mtd/nand/raw/nand.c
@@ -55,11 +55,12 @@ int nand_mtd_to_devnum(struct mtd_info *mtd)
 /* Register an initialized NAND mtd device with the U-Boot NAND command. */
 int nand_register(int devnum, struct mtd_info *mtd)
 {
-	if (!mtd || devnum >= CONFIG_SYS_MAX_NAND_DEVICE)
-		return -EINVAL;
+	char *name;
 
-	nand_info[devnum] = mtd;
+	if (!mtd || devnum < 0 || devnum >= CONFIG_SYS_MAX_NAND_DEVICE)
+		return -EINVAL;
 
+	name = mtd->name;
 	sprintf(dev_name[devnum], "nand%d", devnum);
 	mtd->name = dev_name[devnum];
 
@@ -67,8 +68,12 @@ int nand_register(int devnum, struct mtd_info *mtd)
 	 * Add MTD device so that we can reference it later
 	 * via the mtdcore infrastructure (e.g. ubi).
 	 */
-	add_mtd_device(mtd);
+	if (CONFIG_IS_ENABLED(MTD) && add_mtd_device(mtd)) {
+		mtd->name = name;
+		return -ENODEV;
+	}
 
+	nand_info[devnum] = mtd;
 	total_nand_size += mtd->size / 1024;
 
 	if (nand_curr_device == -1)

-- 
2.53.0

