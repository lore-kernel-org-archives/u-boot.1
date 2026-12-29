Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7038606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 14:25:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=IGP+BGcF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HE4cwmGV
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A444E6072A;
	Tue, 29 Dec 2026 14:25:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o7x9TDJoME-u; Tue, 29 Dec 2026 14:25:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E21E56071A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798554319;
	b=ZBZs5sLfiwXsBgzyBRSmY9c8inxjaR22+0pJfgIisQamDwMaIqpumtjH12Jr2hDJVgUY
	 0oYyNBsrEog/SGfETgg0pZL4CORAmLkm8ywx9+dpT7tWBqmDDU5xk5CEq4LfxcpjAIPyG
	 GSF/qcO3TrA8ifvaDqfWufRwzSkPGYAMRDJKKQvpVv2HxaCIeeIFTrm5FbubTEf//v2Uh
	 Wlg8c8b9PUUR+/T5OQixq4o0Q3p3cSmi72YKYZqWr1nO9LC0umWClpxJfLd8+s0unpCAI
	 1F8e/Uh6ntdEmgSyAaJAPVNp8+uFcjghVg9gt63Hq82eDVDual7eqp93CPViOtRTSEA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798554319;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Received:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=CNYa+1Ltl8z98r4NrDBQB/2EZRlhM+6KqT+6Jfm8udQ=;
	b=Gy3CDB/HvZu2Rljtsytmfwo2o5wR4ULGG2igs/H5gJuoBYMMmXwxpiT84qXHOh7RPYej
	 sVT/01hfJlhPJ/jQZLEy2jgiQt2PDcXm6L9UIpzAFpHYytKuAleysmezHWLFC5kqxNxGa
	 rL74SGlU1picg3zSf5nl81Y5edguPNp67AMJ1hbhD5xi10XVRzXNUToUH6RbSPcZ6s7NY
	 ytp2BNbSea2jSdz5uNnaV4L3CNBa0trgibH+CD05jxuQUqYA14vd5lrPN08ueF3LcUYUn
	 PsK+wpGn3idBG221CPs1sqYZWaZ7+onmX95l9S3IdYMETMwLCaPls94tJR81c5oEuvQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798554319;
	bh=CNYa+1Ltl8z98r4NrDBQB/2EZRlhM+6KqT+6Jfm8udQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IGP+BGcF4PTCt/NpWeeZLviFLU7IQdHQvauVTfxFRuq1P8erl5qYsvQiRlcQ3zrx2
	 65xsLXzVX5C83dQ2z/+tlamQngG24xFb2w2ZuQ7uWedtBybAZer5afqpTvLH26zJg9
	 FhqZHOoLMZ6wSVAHXCETIXu8yWbRFS4ABt9YWjB54allMu1xLzfxsEk/YdD3cUTPbv
	 HcoxGUelb63DbMBl36+b4aRo5rYk9D/QRPvB9gdbkSG7ZCUlE2GfAiECnNWSPXbGqc
	 iBNFyOTsRtGmokHLE0yz7H0+FYQv79bB+Jx6qzuxynOCKqGhhIUO6iHi0Zbm9Vz4yr
	 yCqtvn/nIN0sQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E21E56071A;
	Tue, 29 Dec 2026 14:25:18 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id D36231A6
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 08:13:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C4B954031C
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 08:13:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vfStb4iVOJoB for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 08:13:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 1540940295
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::433"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::433; helo=mail-pf1-x433.google.com;
 envelope-from=linchengming884@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=HE4cwmGV
Received: from mail-pf1-x433.google.com (mail-pf1-x433.google.com
 [IPv6:2607:f8b0:4864:20::433])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1540940295
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 08:13:20 +0000 (UTC)
Received: by mail-pf1-x433.google.com with SMTP id
 d2e1a72fcca58-8f262056765so2934992b3a.0
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 00:13:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798532000; x=1799136800;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CNYa+1Ltl8z98r4NrDBQB/2EZRlhM+6KqT+6Jfm8udQ=;
 b=HE4cwmGVY4cZ71qrImQ4Dxfn1abxcOz2q/eV0xa5/ToJTlQPAb0TdodlUa8k1ITiPP
 OKV70txmUfqDDspDDrrMxTK1xS0SR2eLxzJ8FtKdnnBm4RxLQyUBI1iR9fmr86w/KS30
 R/CDnzwCkLTnO9a9sTFANw95x9OIXAUe1WI9KW4MkJKie2WgHT5bmUqn4ZOsAZV2cGCe
 qokQw93LWKaQLRnDKfZsqzJqzB7BzyDeqd6qjOSkNp4w4qWaGlZP5yaBAJml4akuHFrT
 qTa0u2wFGRjwG4DffEyaQI29EFr0HC+xATVSax9Ahi9Y4vLMwY9wf9zM/rBux1FEgjMC
 1IAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798532000; x=1799136800;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=CNYa+1Ltl8z98r4NrDBQB/2EZRlhM+6KqT+6Jfm8udQ=;
 b=rr2Wd7B1iEBkDlyJZ9rpY0LMOo5M5i2qwfkOf6OV6hxy1QTjPdvhdjI7MpIYUbJQ7x
 ax1K+wslUGBx2Hpcna45ZQfYZEwaCBIKmeoL5jXjYTgJ7EoQGF+7N1T3HX9cbHYRd492
 C5b9Th0ePoikGMqkmSqHXBDCRFhHqrHT+JpLSTQPLvTqtJ3QM1COdIhPcZrOqizI6U2z
 0FaXa4sNEqvG8XZ8XR5JLEB0xA3FXZ46G3GVa9QExoQb/VUvs46PVGvkN3e8yc8RWKcJ
 586HPY/dwazcOjkO6mrNvU566IKCLWBBsF6Aejbrnu2ZMYPobT+q96ERDg1l9iT/nDfF
 5diw==
X-Forwarded-Encrypted: i=1;
 AL+hErH0laBI7hCgbpFfDPPQCeGrCmuRRhDEU8jM7wrl+eACS9d+q0V/KNJr1yyTxyS/WVdMBQW2RBg=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGluYh/M20+DIGB1oNx5++LE2ynlwyYcBdRMbBkR/pbGf1LMPXB
 d9lCJ/wbRb5o0lKh1q5ZSH9C6k+7URrA4ioJ6erWhLyPOD8z6D9cy0Ax
X-Gm-Gg: AZFdTZfmGYsrLfugzCkfRJ+EeDINfs0qCxe7bWGLPh+9x/rjJPj58WWOIwFbKLthtXo
 1rrMQ+Sq0WDJewXajVek2CVnhsnKpif3UQ1OxGqLKyuFF/t5UqDnVas0E0yTTYTcP6ruClIgM/o
 PhX9RKNEu6T779IIeT3YWKhJciDxP9+U2RG2bZIjmDwvBWTjukVxiJmUVpQEYRutfPFttUKaS3V
 jd2M6GS73p3xBQ4i+l5NxuSz+D/j9jVGtZI/rn3MC9OMKJUTfVfj21h91+8LgQlDYchqvsg7G0t
 pbsDAD/tZ2yiMBrY5miampjJGVU0NErGEXx217HHnZpCY2mPVOkkGjBC+fUO0rdaOhubrvENQ/b
 jRkKeSJslvNmwuvOUEfqCichSAtj+HTBY4IigLpaXoeqam0S/INbd6r2fUY4Iea1rjJ8fPZ6Tqn
 UNxoXVQMLqePiVxGEJueVD687CwCzkq/QbuMQs/8PAnt23J8RSHeJ1Wq4UHgAxgN54klRaWlghF
 rCzZQKWdtXPnO/PHaIjrLx4Ftw6CwiLSeacNNOPikGQkGeZctPtSxcduDWM9UIR4WoCJfH6lbjb
 qBqzaXDpHbTLJ9wImSTWlIkD5hjNczXQg0aJ0MQVR/rW9cUYxDpVmeesKorQ0fT3JppLs/m7w0e
 vPyY8ZwT66YUga+Zp
X-Received: by 2002:a17:90a:e705:b0:3a5:c08:4c41 with SMTP id
 98e67ed59e1d1-3bbbb6be02dmr15369618a91.50.1798531999686; 
 Tue, 29 Dec 2026 00:13:19 -0800 (PST)
Received: from twhmp6px (mxsmtp211.mxic.com.tw. [211.75.127.162])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bc08e62bd5sm27906164a91.9.2026.12.29.00.13.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 00:13:19 -0800 (PST)
From: Cheng Ming Lin <linchengming884@gmail.com>
X-Google-Original-From: Cheng Ming Lin <chengminglin@mxic.com.tw>
Received: from hqs-appsw-a2o.mp600.macronix.com (unknown [172.17.236.67])
 by twhmp6px (Postfix) with ESMTPS id 144A44163B7F;
 Tue, 29 Dec 2026 16:13:17 +0800 (CST)
To: Vignesh R <vigneshr@ti.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
 Bastien Curutchet <bastien.curutchet@bootlin.com>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>,
 =?UTF-8?q?Miqu=C3=A8l=20Raynal?= <miquel.raynal@bootlin.com>,
 Alvin Zhou <alvinzhou@mxic.com.tw>,
 Cheng Ming Lin <chengminglin@mxic.com.tw>
Subject: [PATCH 3/5] mtd: spi-nor: sfdp: Set 8D-8D-8D hwcaps from the xSPI
 Profile 1.0 table
Date: Tue, 29 Dec 2026 16:12:37 +0800
Message-Id: <20261229081239.2695753-4-chengminglin@mxic.com.tw>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261229081239.2695753-1-chengminglin@mxic.com.tw>
References: <20261229081239.2695753-1-chengminglin@mxic.com.tw>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 29 Dec 2026 14:24:56 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An xSPI Profile 1.0 table means that the flash can read and program in
8D-8D-8D. spi_nor_parse_profile1() reads the 8D-8D-8D Fast Read opcode
and dummy cycles from it, but does not add 8D-8D-8D to hwcaps.mask, so
those settings are only used for flashes that have SPI_NOR_OCTAL_DTR_READ
in their ID table entry, or a fixup that sets the mask.

Set SNOR_HWCAPS_READ_8_8_8_DTR and SNOR_HWCAPS_PP_8_8_8_DTR there, as
Linux does since commit d189614f2479 ("mtd: spi-nor: sfdp: Update
params->hwcaps.mask at xSPI profile 1.0 table parse").

A flash that has no way to be switched to 8D-8D-8D still does not get
it, as spi_nor_adjust_hwcaps() drops it again for such a flash.

Signed-off-by: Cheng Ming Lin <chengminglin@mxic.com.tw>
---
 drivers/mtd/spi/sfdp.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/mtd/spi/sfdp.c b/drivers/mtd/spi/sfdp.c
index a647b906a89..99d27393b3c 100644
--- a/drivers/mtd/spi/sfdp.c
+++ b/drivers/mtd/spi/sfdp.c
@@ -538,10 +538,17 @@ static int spi_nor_parse_profile1(struct spi_nor *nor,
 	dummy = ROUND_UP_TO(dummy, 2);
 
 	/* Update the fast read settings. */
+	params->hwcaps.mask |= SNOR_HWCAPS_READ_8_8_8_DTR;
 	spi_nor_set_read_settings(&params->reads[SNOR_CMD_READ_8_8_8_DTR],
 				  0, dummy, opcode,
 				  SNOR_PROTO_8_8_8_DTR);
 
+	/*
+	 * Page Program is a "Required Command" in the xSPI Profile 1.0. Its
+	 * settings are already set in spi_nor_init_params().
+	 */
+	params->hwcaps.mask |= SNOR_HWCAPS_PP_8_8_8_DTR;
+
 	/*
 	 * Set the Read Status Register dummy cycles and dummy address bytes.
 	 */
-- 
2.25.1

