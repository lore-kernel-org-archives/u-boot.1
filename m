Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF3C6606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 14:25:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=CTDDG9tP;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akZXtPcS
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CD76880CCB;
	Tue, 29 Dec 2026 14:25:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d-NErRBvD-Ix; Tue, 29 Dec 2026 14:25:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C6ACE80D4A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798554313;
	b=WkgZzbkTbXCbWglcLWd+H7k03j1C4GDoetH29V4snGlXvgwk180FiusA91VKhLNZjKvK
	 PQ+hLt/xVgFT3O2vnPkmGmh7crExaAp2UT2AB8JtVOFxEECy7GGoFTr/15BdSJi4sT031
	 VLbQwkMYc8d7Euc6lgdyrXoNKKT8fvZAbgjYvC1zSsWlDg7Sikuqdk+OoHwrWkjWHso3z
	 a4HccP/gSMA91GYkAZMzhE8X68dpkCC0kfg1AeWV9mfYHwntfSiOyZj5EkE9gWt/DlP2y
	 WKNDPrI98I+xz6ZmQGUIAqWxvzhCbB4RfY0y3G0NC97TbM+O5UFHxazCbuH2OyhVDHg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798554313;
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
	bh=HaSEGotiLJghFzNNYDT8qwilWpYC0mRB3EW6UU+Mx6g=;
	b=Iwq0+7Xc4Yuo8vTBbovt25ZHLxTH8V+YFJD+Lk81HvYVXnlaTkvbbGihlbeuywlHF2KK
	 kX8sVb9vHq6i75q1sQE5Z7TkRgeoF6sq786BkjJikdtTxzkv0+8LM1QKb37zX+vQFiXkd
	 4f204M/3iweJph8blRo2yNNzS3yZ/t0y4+yUPGDcvgHm7pDuvU+0gzEK+CP3zggHvjPpa
	 hz/sHmWImV2URC7SnHdDe5Eq7IyuLFWa3sQvi8TQ53yyjpFwOqeng9nN3dxR5K7U+0T3n
	 lN3lXLP4v6TtzArE1Jb6lHDOehwowc5VcLuJ8s5Pf1FBSVHKXzJBb6V+HAOMywoF5iw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798554313;
	bh=HaSEGotiLJghFzNNYDT8qwilWpYC0mRB3EW6UU+Mx6g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CTDDG9tPlBDbThFOs77m2vaEo5tzpPLpXQxf5wNnw0s8b5/CaTLudzd7mk7qulsg6
	 fpPhOnVjseYt5QIQYEtZZf09U8UyJE8hbagKlHbywZ8sSf47KVFp73dWmuG2sibuNZ
	 kJGfaoBY4KviXqcjW9/KvokmAbWqvz/vWgZ5GjUxuNrYGq11fsCl5SZTAP6LQrEfR+
	 YKnHIBNOmPXa+cFeWEjoPwIVNHy9HFMnEGrj7W7IO2wz0/hnEjoHpKEmcTS+mlKUpT
	 oj84z+cTq60oC31vYe4HUzZvqQ3eEgxiCTY8gRZk00mPwVOy8ZTYt5uL4KJd6fCoik
	 vTwQJSOqR2UUw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C6ACE80D4A;
	Tue, 29 Dec 2026 14:25:12 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3BA953C4
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 08:13:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2D15C4008C
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 08:13:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7MJ_otumiW-h for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 08:13:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 4B85140087
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::632"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::632; helo=mail-pl1-x632.google.com;
 envelope-from=linchengming884@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=akZXtPcS
Received: from mail-pl1-x632.google.com (mail-pl1-x632.google.com
 [IPv6:2607:f8b0:4864:20::632])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4B85140087
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 08:13:19 +0000 (UTC)
Received: by mail-pl1-x632.google.com with SMTP id
 d9443c01a7336-2f738ca2b60so31767305ad.2
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 00:13:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798531999; x=1799136799;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HaSEGotiLJghFzNNYDT8qwilWpYC0mRB3EW6UU+Mx6g=;
 b=akZXtPcSw9APXlqeW+WxOjoW3A5P5yDXOjPWApFk5Xt4TBlMf2B5KmkVGvoBo3g9Co
 IiP9KOhT5poOsA9cGgepRnDq9eHzNXRVSHbrazsVBdEhd1RHbznjYU4IA2rIIWIaKT9t
 1sKhHmefG9Qsa1jYjVoMQmGzYUJHlyf6obgPXM9OdZyf+srrznHUw+wDfLyabAL+qK1K
 +bNR9uK0pgVsxYOxX7Y1QNgSucTdluAM8LWsp7mjBSaHLNYeYF3qxw/K0C96t3si+RQr
 /ZUjMye7uJ0aNQgIUtixpMmdEBNJBq1UmIC1yh6X9LjrPeCIAXZyoB/R62OmvEA0HkDy
 XcNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798531999; x=1799136799;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=HaSEGotiLJghFzNNYDT8qwilWpYC0mRB3EW6UU+Mx6g=;
 b=ZzMZci0w/XOW08x+o4n36IEm1aGaocnMRw2mUoTHgnimcbKsouayQ8YT0pj9Ag9cCz
 i/HBmi4lQkeucUP6749Cy8fvnvh0d92qGXegzOMkNe2xuQeq8n9wZbStFiv3ACMMs1vt
 Azi0ZxZ1WYPetRChESLaAtiqOVGNcbAjZik1xZiGuBfqTRwkgC/w4qPWthMqaLSHCQyk
 SoAWIeTXb+BH60KcZS2EDox3eoliXp3jucgS+YIwk8aw3Yb/bXRPTON0FDtqU4lXPgcV
 1Id4SMBDW0GVUpJqYlVgKgIrHr4SZgNVyUQirC3JsxKCRZE4ouravKxt9Vo0irZH+Unj
 0JPQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFLzUx4HatHsj4/TEpRKRRuFrZSSairSYC+NV0yHZ4VdqJzzC5VP1ezghdg64P8o7Asfe0zvoo=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFDVLGONyCkV2OfMwcqZ9Ya037fB1gGk8Xk6ckMqd1ZHbWMTbKc
 YThEv+1hHALBOrP7ZVZZdE/fLeFx6xiH/UMRKSKQy3xEiUeB1aC9fRnc
X-Gm-Gg: AZFdTZflrps2R1nv1l71ITIGUcAwpTC6Z2Mfyxwxxr0ph1n0dMR02ddo216ApgBck7b
 mcKutWTx7XVw+Ez4Bxj4YstWCatoSsCNcrXZUJVQTW7+R4ko5MLN/tBLQ2dWmxeIWOirbiV3kg0
 zzOpDu6mZymBYccV99LdH77TJ/sfB8pPWqhY3R55sHvVQ1iimWP/aCo0LXcYSsbBRPUEyW2MTGS
 HLStkbiP0GmLkpb89xKURW6RKXgBF/1IyO3GkYAuKWCdrF5vnPb50+cZyTwRBzYhho16nGldpr3
 JnPW1tMOZxEHB2uvHyTajL4t+655m6wrFq+u3Z1yXs8FeGAxXi/yosEYdf7d7oEe7Mbq8qgkW7I
 ItD8hWDDhtg6BaT5oVvg+xybJGOKqvx650dOPXwIcl1WctkURTbIKFxR2kQJxJotlY2zvD3jG0t
 ZvZiAlbgubTRe3k0mZmZvI79XJq8YLZ6jx0rXdAqrXFKj+FH9GkgJ9fZmPZJ7ffjUbCfMN2UREm
 bAru9ou2eAbl/HdWtNI6S6moRPAjM5j+Mxx6WqMP6Ec7ZdAi1yPNKfcSSihtpvpWWNz7SQ1/4M8
 SV0ZxQolvcb4KMmggRvJBdAgEfXBB6viPbzt9ShNjpb6l8XlBnTzX3jyg8ItPokCufNuuzU5AAC
 gSkYBX+oXE44rEALE
X-Received: by 2002:a17:903:22c1:b0:2f7:71b0:5082 with SMTP id
 d9443c01a7336-2f772395a79mr188949005ad.28.1798531999091; 
 Tue, 29 Dec 2026 00:13:19 -0800 (PST)
Received: from twhmp6px (mxsmtp211.mxic.com.tw. [211.75.127.162])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f809ace54asm55249645ad.41.2026.12.29.00.13.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 00:13:18 -0800 (PST)
From: Cheng Ming Lin <linchengming884@gmail.com>
X-Google-Original-From: Cheng Ming Lin <chengminglin@mxic.com.tw>
Received: from hqs-appsw-a2o.mp600.macronix.com (unknown [172.17.236.67])
 by twhmp6px (Postfix) with ESMTPS id F03254163B70;
 Tue, 29 Dec 2026 16:13:16 +0800 (CST)
To: Vignesh R <vigneshr@ti.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
 Bastien Curutchet <bastien.curutchet@bootlin.com>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>,
 =?UTF-8?q?Miqu=C3=A8l=20Raynal?= <miquel.raynal@bootlin.com>,
 Alvin Zhou <alvinzhou@mxic.com.tw>,
 Cheng Ming Lin <chengminglin@mxic.com.tw>
Subject: [PATCH 1/5] mtd: spi-nor: Don't select 8D-8D-8D if the flash can't be
 switched to it
Date: Tue, 29 Dec 2026 16:12:35 +0800
Message-Id: <20261229081239.2695753-2-chengminglin@mxic.com.tw>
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

spi_nor_octal_dtr_enable() quietly does nothing when the flash has no
octal_dtr_enable() hook or the SNOR_F_IO_MODE_EN_VOLATILE flag is not
set. But by then spi_nor_setup() may already have picked 8D-8D-8D for
reads and writes, because spi_nor_adjust_hwcaps() only checks what the
controller supports. The flash then stays in 1S-1S-1S while every read
and write goes out in 8D-8D-8D.

This can happen today with the Macronix octal flashes when
CONFIG_SPI_FLASH_SFDP_SUPPORT is disabled: SPI_NOR_OCTAL_DTR_READ in the
ID table is enough to pick 8D-8D-8D, but SNOR_F_IO_MODE_EN_VOLATILE is
only set from the SFDP tables. Reading such a flash (MX25UW25345G) then
fails with a timeout. It would also happen with any flash that gets
8D-8D-8D from its SFDP tables, but for which there is no hook.

Drop the 8D-8D-8D capabilities in spi_nor_adjust_hwcaps() when the flash
can't be switched to 8D-8D-8D, the same way it is done for a broken
reset line, so that the best mode that does work is picked instead.

This is the fix that was asked for when the same problem came up for
Linux [1]: drop the capability instead of picking it and then finding
out that it can't be used.

[1] https://lore.kernel.org/linux-mtd/eb0667ee62c304b041f7861788ca0c7d@walle.cc/

Signed-off-by: Cheng Ming Lin <chengminglin@mxic.com.tw>
---
 drivers/mtd/spi/spi-nor-core.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/mtd/spi/spi-nor-core.c b/drivers/mtd/spi/spi-nor-core.c
index d9f367edc36..fc50122a28a 100644
--- a/drivers/mtd/spi/spi-nor-core.c
+++ b/drivers/mtd/spi/spi-nor-core.c
@@ -2384,6 +2384,15 @@ spi_nor_adjust_hwcaps(struct spi_nor *nor,
 	if (nor->flags & SNOR_F_BROKEN_RESET)
 		*hwcaps &= ~(SNOR_HWCAPS_X_X_X | SNOR_HWCAPS_X_X_X_DTR);
 
+	/*
+	 * 8D-8D-8D is only usable if the flash can be switched to it with a
+	 * volatile register write. Without that the flash stays in 1S-1S-1S
+	 * and every 8D-8D-8D operation would fail.
+	 */
+	if (!nor->octal_dtr_enable ||
+	    !(nor->flags & SNOR_F_IO_MODE_EN_VOLATILE))
+		*hwcaps &= ~SNOR_HWCAPS_X_X_X_DTR;
+
 	for (cap = 0; cap < sizeof(*hwcaps) * BITS_PER_BYTE; cap++) {
 		int rdidx, ppidx;
 
-- 
2.25.1

