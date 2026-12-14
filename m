Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D74E3606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 22:24:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Ae9yvzKr;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l4pQMLEI
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C9B0580DAE;
	Mon, 14 Dec 2026 22:24:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uyN5cqOJn-pw; Mon, 14 Dec 2026 22:24:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6777A80D4F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797287040;
	b=CAD8bOyUtadMwh/nPXRKdMKSnUK/+hq+3VbxzGLCfSUsrWfDKt1/F59vB7gML+2FKnPJ
	 F8jNuM4wFAcK9+2GtIcZDx+cd2hR2bwkZUMiEeb3hvsI21Mew1580wpTginFDyS/km5vd
	 O+W4iumOy+xTcDAv1+dgrCKZzy8c8/neHXaAhxYnxy9GmpOQdX1zO0l8yrpabhRidWp6M
	 9cIJkzeRP1BfncDg8spAPAsIbAROHEX7KQ7NI/cVw5ymLKbrDtzjk9dBAwP7XJZ1HJF11
	 0SYpVAq3I2V2YK9Q1bUgvuh64mFe42EFX/U/pU+N956GUOQ9promiy7Lap+Q/A3dFJg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797287040;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=FBAYFfXUY20mOltILlyfESVxNqdSEMQ29Ee/jUDt5D8=;
	b=iLnOFktJrMZOvUUjFdwP1lh4uGYvoAUs6FgJPR9KnQgeziR6r9UT4w7XQSq09cVPoeA6
	 eFjDsAl0PDTdk3c14eVj4h1jkeR7jiKPW4CDlSFOv5Xvih87Rt3PsDr1T+94kKPfXEHXk
	 F8mku52inReM/prwOM+ibO51y6RG+tddp7rPHyprYl5sVv817cD7ZX2uwpOrDvqYwpI6/
	 ClaRiwMkg/mYABuoZoJrTVo7HVXrJhqi3lw94e3TTXSlQJOedgGgWrRuvLvCQaZfLFr1Y
	 QDE4oP5ZOhske/ROhO4PK4acmUTXhkoZRqhnSFl1P56QZzE2d/kDZLNMikmKga0I34g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797287040;
	bh=FBAYFfXUY20mOltILlyfESVxNqdSEMQ29Ee/jUDt5D8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Ae9yvzKrmPv39eDQT6urlnFua7+jjN5pV4wmR9jGe569KlhuFikyydjFkNiTtvyi3
	 a1CFM2blTPyZnjIXTB3cPk5cXDDT6z1y0/L+2Vu2dt9aaJIBUP9RXW0zAsMLiohia6
	 LIsNFZK7zL59Ljidp/HK4uiMw8Msz9OpbcjznhUqBWwZQ3sxyAP5jkcVjgQ/fL8Byz
	 9T/JoA5WYaUNF8+q0n1h+AEhCHuXOt4ZvPjMYvnjp2IYHmbMgj1y6FbK51vOguoygk
	 5lXBnNG5W8EsAjTZWOpmHjjtXrxAKaJwz1uPGuFb1appt1U2gxZfQeH9laNJ1DAFyj
	 rryJeE2j96Csw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6777A80D4F;
	Mon, 14 Dec 2026 22:24:00 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id A9C6A372
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 18:34:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8F8D940048
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 18:34:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NTHmb1BI7I9t for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 18:34:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8B0CD40076
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::331"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::331; helo=mail-wm1-x331.google.com;
 envelope-from=ansuelsmth@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=l4pQMLEI
Received: from mail-wm1-x331.google.com (mail-wm1-x331.google.com
 [IPv6:2a00:1450:4864:20::331])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8B0CD40076
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 18:34:44 +0000 (UTC)
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bd88ecdb6cso5199625e9.0
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:34:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797273283; x=1797878083;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FBAYFfXUY20mOltILlyfESVxNqdSEMQ29Ee/jUDt5D8=;
 b=l4pQMLEICm1G3lonr4ksxqMCeJIC8rUBmend8uV8bacR/SV94u2MkNOZLwYjypCGkv
 Rmx4/XpR+94lY7gKCkLCYjqu3HfMO1bgR2HuHWs0mtYZQ2LIxNeOyrlgqlxz1ooiMK+U
 1nCD5/2LPfqiBGB34LLTZ2YZAd/pNUkQs3sjDkltgo2Cg80oh48DZSTPZckfRQDEuho9
 bW51JB0NdhWtbzd/nd+a6pPREuW9Actvf+s9qGGxTEI+l5ebf4zwVPeck3itgFa/qESf
 SKKdHKPsmXeL+Wbvey8GLjKJf32Oi0v5IY3HYQBKqIuW9U3YXe+xYU2az22sn/H1uE0f
 2ZPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797273283; x=1797878083;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=FBAYFfXUY20mOltILlyfESVxNqdSEMQ29Ee/jUDt5D8=;
 b=lTra86Ug3RFqouLd/vH2ZY/36WZss3iBg7/V1mpC1Bx++pxEo4FEGm0NXKziRTH8Tm
 Irv3OBxylpZkVtAoEmB9ngwCmb0fopOJqU/fb+xAzlzNFELyxONoPAnwrF0Fd+1DVyRE
 rxEYucPScFWYVjMcASx9qWO0lVROO62quFNPDX9hmbIiNWfcTSv2H2lZorWWWxJc556R
 hiahqsIyNGk61tmhzePSD2RktvazMktyIt6fcseT2mp73vYCE8TMl1ywAyPDc6fjJDkK
 0xGKqgEj+gKYe7Qcml76gh3aYvbJm8L9GMm1jmKbv2U5dZ+uHhWuhlEqT/a6akMWej4Q
 blLw==
X-Forwarded-Encrypted: i=1;
 AL+hErFCc9NlSIhKBXykl3w0e73QUsDApS49SwT8gicEv4E/hWmYQoA9aRKHL8txZMFJ7AnMdRDv9F4=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/L0GhmWXA8xx9zMa37j5fdagNg6RdDl4TNu0CU8Ah7q0TtfUWg
 io2I/yVZ4B+AgSrP2w30L+W/8ZDX8URDYx1PaWR89fwRysHv02O3Z4sp
X-Gm-Gg: AZFdTZddDWEMPVFcWFTSqZ9b5YL45/0UzsSE3W0LbdpZQz7XUgzDPwSQXygtt5iNhyh
 iHs77sK2JqLkZyLQG8aPvsPcGGkLMHQjVaa5xSG83yLa9e6GPFcs9qImTCX1EjVnZuoNUJ8MKR3
 KK5fSKo6PKP3XqMXxkqr5JKU/uEWEKLFytr3vNa73RyQrRJ0FNbAOivfdAF8NXoUTNVABFvzY6s
 Q4CKjKuQroJTHwRYezhJBpxm4amdexzQbV5lAVkxP2f83pVQyUXqrprKKSEVYTskZuGB8HmTI9i
 J2zheJNPiVxhqr134llU5LVas3Mr31N0ub+pMfxaWcD5xz7kdkAmAjRj/jU67MZPKHsMqAfGT6A
 rFWGbBp0EoI1X5+X3B/W9z2kqf5vyWBLapaWoIQ5ZoAI2GmVUWMz+bdfOXsi1SB3DXzjSW5kw8e
 cRl454ZTvRWmSFuA14PYdBBtU3IKSEGxc2dNsOmCbAP6O99LFaawFkmzxjttPCPLr6iIMldfUVy
 lFYQrxt32rXyeru8pozB6dJdNr4ev8MraGFztG2oJtvl1cERsOKYeCKQoB4KTniFAVySzIdw7LL
 mSxDYCa0ELTH4Ohdsbkz14JWHbRS3oA4f8I72WoKkxvw0SMklvpuujyGpE6/xH8r2HIzdF0Vezu
 Qa70yM8p9oetoJ9kDp1z6pxndZgs0ve13dQ==
X-Received: by 2002:a05:600c:4e86:b0:4bd:8168:eda2 with SMTP id
 5b1f17b1804b1-4bd8168ef91mr79991505e9.12.1797273283064; 
 Mon, 14 Dec 2026 10:34:43 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it.
 [93.34.92.103]) by smtp.googlemail.com with ESMTPSA id
 5b1f17b1804b1-4bc27bf1a3asm216081365e9.1.2026.12.14.10.34.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 10:34:42 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Tom Rini <trini@konsulko.com>,
 Marek Vasut <marek.vasut+socfpga@mailbox.org>,
 Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>, Peng Fan <peng.fan@nxp.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Alexey Charkov <alchark@flipper.net>, Michal Simek <michal.simek@amd.com>,
 "Lucien.Jheng" <lucienzx159@gmail.com>,
 Christian Marangi <ansuelsmth@gmail.com>, Ye Li <ye.li@nxp.com>,
 Daniel Golle <daniel@makrotopia.org>,
 Padmarao Begari <padmarao.begari@amd.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 =?UTF-8?q?Jo=C3=A3o=20Loureiro?= <joaofl@gmail.com>,
 Aristo Chen <aristo.chen@canonical.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Pranav Sanwal <pranav.sanwal@amd.com>,
 Mehmet Fide <mehmet.fide@screeningeagle.com>,
 Philippe Reynes <philippe.reynes@softathome.com>,
 Raymond Mao <raymondmaoca@gmail.com>, Vincent Jardin <vjardin@free.fr>,
 Ludwig Nussel <ludwig.nussel@siemens.com>,
 Carlo Caione <ccaione@baylibre.com>, Julien Masson <jmasson@baylibre.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Chen Huei Lok <chen.huei.lok@altera.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Anshul Dalal <anshuld@ti.com>, Johan Jonker <jbx6244@gmail.com>,
 Mateus Lima Alves <mateuslima.ti@gmail.com>,
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>,
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
 Tan Siewert <tan.siewert@9elements.com>,
 Neha Malcom Francis <n-francis@ti.com>,
 Patrice Chotard <patrice.chotard@foss.st.com>, Yao Zi <me@ziyao.cc>,
 Kuan-Wei Chiu <visitorckw@gmail.com>,
 Leo Yu-Chi Liang <leo.liang@sifive.com>,
 Sumit Garg <sumit.garg@oss.qualcomm.com>,
 Charles Perry <charles.perry@microchip.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Ana Bobillo <anabobillo3@gmail.com>,
 Guillaume La Roque <glaroque@baylibre.com>,
 Frieder Schrempf <frieder.schrempf@kontron.de>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Martin Schwan <m.schwan@phytec.de>, u-boot@lists.u-boot-project.org
Cc: Simon Glass <sjg@chromium.org>
Subject: [PATCH v13 05/10] misc: fs_loader: validate requested offset on
 reading file
Date: Mon, 14 Dec 2026 19:34:06 +0100
Message-ID: <20261214183418.1308958-6-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214183418.1308958-1-ansuelsmth@gmail.com>
References: <20261214183418.1308958-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 22:23:49 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Make sure we are not requesting an offset for the requesting file beyond
the size of the file.

If it's such the case, log an error and return -EINVAL.

Code is reworked and split in various subfunction to permit re-preparing
the filesystem after a fs_close (called by fs_size) and reduce patch delta
of upcoming support for reading ONLY the size of the requested firmware.

Dedicated mount function are created to mount relevant filesystem only once
and follow the same if-else logic pattern used by the prepare functions.

Reviewed-by: Simon Glass <sjg@chromium.org>
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/misc/fw_loader/fs_loader.c | 98 ++++++++++++++++++++++++------
 1 file changed, 78 insertions(+), 20 deletions(-)

diff --git a/drivers/misc/fw_loader/fs_loader.c b/drivers/misc/fw_loader/fs_loader.c
index 3ee6f90a9ef9..d33c75b7257c 100644
--- a/drivers/misc/fw_loader/fs_loader.c
+++ b/drivers/misc/fw_loader/fs_loader.c
@@ -49,6 +49,16 @@ static int mount_ubifs(char *mtdpart, char *ubivol)
 }
 #endif
 
+static int mount_fs_dev(struct fw_loader_plat *plat)
+{
+	if (plat->phandlepart.phandle)
+		return 0;
+	else if (plat->mtdpart && plat->ubivol)
+		return mount_ubifs(plat->mtdpart, plat->ubivol);
+	else
+		return 0;
+}
+
 static int select_fs_dev(struct fw_loader_plat *plat)
 {
 	int ret;
@@ -63,10 +73,6 @@ static int select_fs_dev(struct fw_loader_plat *plat)
 			ret = fs_set_blk_dev_with_part(desc,
 				plat->phandlepart.partition);
 	} else if (plat->mtdpart && plat->ubivol) {
-		ret = mount_ubifs(plat->mtdpart, plat->ubivol);
-		if (ret)
-			return ret;
-
 		ret = fs_set_blk_dev("ubi", NULL, FS_TYPE_UBIFS);
 	} else {
 		debug("Error: unsupported storage device.\n");
@@ -79,18 +85,26 @@ static int select_fs_dev(struct fw_loader_plat *plat)
 	return ret;
 }
 
-/**
- * fw_get_filesystem_firmware - load firmware into an allocated buffer.
- * @dev: An instance of a driver.
- *
- * Return: Size of total read, negative value when error.
- */
-static int fw_get_filesystem_firmware(struct udevice *dev)
+static int fw_get_filesystem_mount(struct udevice *dev)
+{
+	struct fw_loader_plat *plat = dev_get_uclass_plat(dev);
+	struct fw_loader_env_info info = { };
+
+	generic_fw_loader_env_info(&info);
+
+	if (info.storage_interface && info.dev_part)
+		return 0;
+	else if (info.storage_interface && info.ubi_mtdpart &&
+		 info.ubi_volume)
+		return mount_ubifs(info.ubi_mtdpart, info.ubi_volume);
+	else
+		return mount_fs_dev(plat);
+}
+
+static int fw_get_filesystem_prepare(struct udevice *dev)
 {
-	struct firmware *upriv = dev_get_uclass_priv(dev);
 	struct fw_loader_plat *plat = dev_get_uclass_plat(dev);
 	struct fw_loader_env_info info = { };
-	loff_t actread = 0;
 	int ret = 0;
 
 	if (CONFIG_IS_ENABLED(ENV_SUPPORT))
@@ -101,10 +115,6 @@ static int fw_get_filesystem_firmware(struct udevice *dev)
 				     info.dev_part, FS_TYPE_ANY);
 	} else if (info.storage_interface && info.ubi_mtdpart &&
 		   info.ubi_volume) {
-		ret = mount_ubifs(info.ubi_mtdpart, info.ubi_volume);
-		if (ret)
-			return ret;
-
 		if (!strcmp("ubi", info.storage_interface))
 			ret = fs_set_blk_dev(info.storage_interface, NULL,
 					     FS_TYPE_UBIFS);
@@ -114,6 +124,56 @@ static int fw_get_filesystem_firmware(struct udevice *dev)
 		ret = select_fs_dev(plat);
 	}
 
+	return ret;
+}
+
+static void fw_get_filesystem_release(struct udevice *dev)
+{
+#ifdef CONFIG_CMD_UBIFS
+	umount_ubifs();
+#endif
+}
+
+static int __fw_get_filesystem_firmware_size(struct udevice *dev,
+					     const char *name, loff_t *size)
+{
+	int ret;
+
+	ret = fw_get_filesystem_prepare(dev);
+	if (ret)
+		return ret;
+
+	return fs_size(name, size);
+}
+
+/**
+ * fw_get_filesystem_firmware - load firmware into an allocated buffer.
+ * @dev: An instance of a driver.
+ *
+ * Return: Size of total read, negative value when error.
+ */
+static int fw_get_filesystem_firmware(struct udevice *dev)
+{
+	struct firmware *upriv = dev_get_uclass_priv(dev);
+	loff_t size, actread = 0;
+	int ret;
+
+	ret = fw_get_filesystem_mount(dev);
+	if (ret)
+		goto out;
+
+	ret = __fw_get_filesystem_firmware_size(dev, upriv->name, &size);
+	if (ret)
+		goto out;
+
+	if (upriv->offset > size) {
+		log_err("Offset %#x beyond file size %#llx\n",
+			upriv->offset, size);
+		ret = -EINVAL;
+		goto out;
+	}
+
+	ret = fw_get_filesystem_prepare(dev);
 	if (ret)
 		goto out;
 
@@ -128,9 +188,7 @@ static int fw_get_filesystem_firmware(struct udevice *dev)
 	}
 
 out:
-#ifdef CONFIG_CMD_UBIFS
-	umount_ubifs();
-#endif
+	fw_get_filesystem_release(dev);
 	return ret;
 }
 
-- 
2.55.0

