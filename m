Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5433C606A330
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 00:28:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=1MSWhoMv;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=fKB+amw7
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 28BE8867C9;
	Thu,  3 Dec 2026 00:28:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DvWkfovg378n; Thu,  3 Dec 2026 00:28:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6089086876
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796257733;
	b=bTPNsYGpFSK/XLxANcf8Z4fb4uTt69QMY+C06cwUUMCTnAT4KO04+eySVo/rZqjfgva8
	 fIVr3w9+95NU7dgZjunGT09fhAkXWRfa0HPVtgykPszncA05ATPy9q6NBnTGbjCgQs+Cl
	 jBfX78yOtzWKXhVnEkVC4cW6qzTycsUva2Rb/KKmJqDOseMrGJKwMGAyRZUUgfG6FEMJL
	 PYyC2gDncjMQ2scTOOdgLTTXZwNeM1h0PV/g08+abcOzQgJK8v5Vjz8lThBhFReEd7vZt
	 s5wZiwd+57NbkaoRcRsU19bgGJuTHYb+bzqTSHw5Ifqq9b86tOsKWrqbdXU7G1i4XQQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796257733;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Ab2oc1QQXYNrCf1vAHI9T5d84QAmOovspP9iccsgY38=;
	b=BNvk+CZ5HhE58/gMf5ddF4/x/8XTPTM/pD4d5jTcliAyACjthr50/C5qb1jgpfFmRSvi
	 cD77BhtjYwcYMz4V3c3rIbUCr8+r3xtngafrsAU1/04wO+IGwCeRtWFnqFofvrixfiPND
	 o7idqPk/51vSyydLQTftGEuj1dGmAv5XYfM58dEfxgpLjOhrANZNzNdXnH3dC/t4+Hj2O
	 pjji5IB82O7DgaXfA29RSQQl7qmdFJNqeLI71oVb7wn/nSFa1nFRTidfQBOhRLoMEmZGL
	 Hbq9BO7O7pkh8NJb7LpM5j4qjcmFEfyd3ZcB0w+2WgeRhQevNtufDuBe/ncLi6bjTOw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796257733;
	bh=Ab2oc1QQXYNrCf1vAHI9T5d84QAmOovspP9iccsgY38=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=1MSWhoMvHGaBTAo0sd8zuxzwWCSUy1GmAV2MjhU4LTKgZV1EP871Dg1GHC2t4woak
	 2rkVTpssWVnImki/0K9I8duuyikUhRQ0catvZu5xnQ2oduASDR1adkn4J5H/KfsNJN
	 DmGTuVE5MkPZyFaqweHZ3ZqHSMwWyhU00TcE9nlXia8huMQe48GEZt1UqyRMVNmR/V
	 34VzvTqh0zTkFh54XU9IHXL4Sjc0C9nxom6PNLAD/PA/oJQPQM+mMiPmECKLyhuWb+
	 CL8sapmQyYxVU7wnKZ0N+A3Cwd1Ql7qVDWu2z1J2//aYFFZrTtov9ChHG7Alpq8e+Z
	 OT9ncnzt9Fkhg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6089086876;
	Thu,  3 Dec 2026 00:28:53 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 68CF0158
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 00:28:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0D28F50606
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 00:28:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zP7A7odkYsPx for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 00:28:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0F62B504E2
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1133"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1133; helo=mail-yw1-x1133.google.com;
 envelope-from=asrinivasan@tenstorrent.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=oss.tenstorrent.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=tenstorrent.com header.i=@tenstorrent.com
 header.a=rsa-sha256 header.s=google header.b=fKB+amw7
Received: from mail-yw1-x1133.google.com (mail-yw1-x1133.google.com
 [IPv6:2607:f8b0:4864:20::1133])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0F62B504E2
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 00:28:48 +0000 (UTC)
Received: by mail-yw1-x1133.google.com with SMTP id
 00721157ae682-8b4cd576f2aso100504337b3.0
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 16:28:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1796257728; x=1796862528;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ab2oc1QQXYNrCf1vAHI9T5d84QAmOovspP9iccsgY38=;
 b=fKB+amw7FgcM2RgTA/7zZvjhrHN5NTEBgY/frJmE3GK1timv7zgEIh+GyIe+OkN9TN
 lgTo6ZR68vRnjmjDpK+9CYYZgO8R56r14EcdHML7ngql2HbrrKn/Ag6XmG3CI7lG9+Ju
 1KnNa6rjqXV7bmP2PQ40ScvLNt2YxUGHp3tiUa+djBMxADkxDjia4UQXN58AGXga43A2
 8CAie9iLWhOeSdq0XUoexeu9rFkJvGV33Boz6A+3sJ5PxPp9n9jJr71vC03YLogHi2ye
 bxjsQ9xN9IFR4TBcKHGUimC1StkhfpQssrQknBScMdd/U9TG2KnIcrxj1/fAe4gbROGT
 8TTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796257728; x=1796862528;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ab2oc1QQXYNrCf1vAHI9T5d84QAmOovspP9iccsgY38=;
 b=nzOzqILSh0q7FKP4Sm26tNuoOw8GXqkG9204r8T96NH5vqHGWLcHRl7eZuMQPrDoej
 /GKgX2r+MVuxxrIv+lW4eXmnwnz4TrfE3LxTmrXCxFyScL9WL0OdKr3irHpznBEJNJpe
 SlxO64Y3ejWmRlhWT76kinLPuwmRN+AiT+QRu6Qi+vBhnfbLRdJS+vIX0GZSsJ+mJEU/
 ofK3F2xoSNCXQ3YmXxnkbSxVfjSlJ8Uf61SySiLeV09FhEbeTryAoCAMpsKN/z6ynXYh
 BgvmfvTrJ8jnQLqZpzIu0gtH4ZxiDhiqJfH2nHwBOXqDFbGlW2gfMDJnE0H5Y/hNcnZV
 kYDg==
X-Forwarded-Encrypted: i=1;
 AL+hErEo5FgDpt1lW/V6MvcFlqL6pBJqMANrG1ioiHsRF6vcl3tkrWxHTT4uackzcUntcqMB7gbkm0A=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8tkg0HRCl6DdRLUqmkVhkEc5DrpDFvJrDhMmAvLMK2vOrP8ZjO
 dnaSswptp0oRgnGcclQ9/Eda3XFEK2a2T3wz2RqFURO1G2C2uJsdOS4MPaUvv9HQHV8=
X-Gm-Gg: AZFdTZdrxq3480Y2nFFTktEcAVSY3V2wLf3zn2+QkfHAhW0Vq2SWHEr4WOe9YPYDL98
 PPD7Af7zrOnnG2zkvopzeW7W7wKW8BxCITjymHLv45ev6MEmqFzgQREpr4z3YzF4JtwoDSxZbHU
 b0p8AwBCWm6XUuLRQWDy2B43XnvSolS7SGJf2SGMmmE06m/QiojYib/eZzPo4xWh0dYqv7+M3Fe
 7mDx2kwu7WdDJtugtVEitfdzHn1ZWEnAEQYsfsY37IUy8ytD+2eHrH4HOtMH38VJJHNc57aAvt0
 Qutl+HcjtOtZbg6R5y3AQ/Sp40RwZKW+c9K05PUE/38NhTxJAMFqVF1MzlkjqeXuuPmDZH0/PlL
 AR5jnh3boDlDj5xScI+oD8V/p5dzfxYgVBgA730dp3XVb69RMGRnVfBZ7OZ0HGn/eVv5CqQdyc+
 tntaPQEL40jxHcTP65z9Q6w5wHsaqRC3JCFoxsbTsV1acdop4ZU0WZcH/Y4djjWnnMrLRuhm78z
 4xLvbuGsaXd4D0fsLeaFtr5RGAlCYS/rnrQhvbbcE3BATyhNiCVwP6zzsOy8vF8P0G2fcbITsAF
 X9VrG/QcrxkDoeQtiBK5zGz10d7MC63oNZ6S5hWftokLiXDbTX+YXh9DfXufqAENWXxLGAgO6RX
 WDkmOyZHR
X-Received: by 2002:a05:690c:b87:b0:8b3:73ae:f479 with SMTP id
 00721157ae682-8b52054623bmr201674067b3.68.1796257727842; 
 Wed, 02 Dec 2026 16:28:47 -0800 (PST)
Received: from [192.168.2.129] ([2600:1700:220:59e0:5424:4b10:52d3:9c44])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b5202bc515sm170501037b3.19.2026.12.02.16.28.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:28:47 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Wed, 02 Dec 2026 18:28:39 -0600
Subject: [PATCH v3 2/2] spi: dw: Add supports_op function to reject
 unsupported transfer modes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-spi_fixes-v3-2-0b87af2005b5@oss.tenstorrent.com>
References: <20261202-spi_fixes-v3-0-0b87af2005b5@oss.tenstorrent.com>
In-Reply-To: <20261202-spi_fixes-v3-0-0b87af2005b5@oss.tenstorrent.com>
To: Takahiro Kuwano <takahiro.kuwano@infineon.com>, 
 u-boot@lists.u-boot-project.org
Cc: Vignesh R <vigneshr@ti.com>, Tom Rini <trini@konsulko.com>, 
 Ssunk <ssunkkan@gmail.com>, Jeffrey Yu <jeyu@issi.com>, 
 Shiji Yang <yangshiji66@outlook.com>, 
 Boon Khai Ng <boon.khai.ng@altera.com>, 
 Flaviu Nistor <flaviu.nistor@gmail.com>, Vincent Jardin <vjardin@free.fr>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, Anshul Dalal <anshuld@ti.com>, 
 Patrice Chotard <patrice.chotard@foss.st.com>, 
 Johan Jonker <jbx6244@gmail.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
X-Mailer: b4 0.15.1
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The designware spi driver doesn't support dual/quad/octal modes, but
the driver still tries using these modes when it sees a capable flash
chip in the devicetree. Add a supports_op function to this driver
(along with the needed SPI_MEM as a Kconfig dependency for
DESIGNWARE_SPI) to prevent this from happening and force single lane
operation.

Reviewed-by: Takahiro Kuwano <takahiro.kuwano@infineon.com>
Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 drivers/spi/Kconfig          |  1 +
 drivers/spi/designware_spi.c | 14 ++++++++++++++
 2 files changed, 15 insertions(+)

diff --git a/drivers/spi/Kconfig b/drivers/spi/Kconfig
index 007ad5e7733..8d87167199a 100644
--- a/drivers/spi/Kconfig
+++ b/drivers/spi/Kconfig
@@ -222,6 +222,7 @@ config DAVINCI_SPI
 
 config DESIGNWARE_SPI
 	bool "Designware SPI driver"
+	select SPI_MEM
 	help
 	  Enable the Designware SPI driver. This driver can be used to
 	  access the SPI NOR flash on platforms embedding this Designware
diff --git a/drivers/spi/designware_spi.c b/drivers/spi/designware_spi.c
index 0df9a4f5abd..2f6dbeb1d94 100644
--- a/drivers/spi/designware_spi.c
+++ b/drivers/spi/designware_spi.c
@@ -694,8 +694,22 @@ static int dw_spi_adjust_op_size(struct spi_slave *slave, struct spi_mem_op *op)
 	return 0;
 }
 
+/*
+ * This driver only supports 1-1-1 transfers. Reject all other modes.
+ */
+static bool dw_spi_supports_op(struct spi_slave *slave,
+			       const struct spi_mem_op *op)
+{
+	if (op->cmd.buswidth > 1 || op->addr.buswidth > 1 ||
+	    op->dummy.buswidth > 1 || op->data.buswidth > 1)
+		return false;
+
+	return spi_mem_default_supports_op(slave, op);
+}
+
 static const struct spi_controller_mem_ops dw_spi_mem_ops = {
 	.exec_op = dw_spi_exec_op,
+	.supports_op = dw_spi_supports_op,
 	.adjust_op_size = dw_spi_adjust_op_size,
 };
 

-- 
2.43.0

