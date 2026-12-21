Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B38A6606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 10:01:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=X3RFGFMd;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QjmlIizM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0AD0160688;
	Mon, 21 Dec 2026 10:01:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hp1cg9tZYMye; Mon, 21 Dec 2026 10:01:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CF96C60693
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797847292;
	b=UHhZwb8CnkgbSWxyjlPMmF+mRilcRNF35I2qRY1OocfA6CTiv84Pdf0pGsmtRXm9Gdsm
	 H6ZOmcd6wosViR6ZRcU3FQoyE8FbEist+/y5v7swSUseydCXA3JHrj411imLBmS8nDK50
	 nD4B2B9ueZGEXBzjmrLXDO7mDfxY2WpgvOkfbxhIgTLJE+Ryv/aP2oMENttOKMGPC69Z7
	 z79n/yz+L4IxeRJgCeOFMQfHW/12HI48gLdi6WK8d26Wl9Kdo3nNsQWeU/mOxtRcFPyG3
	 us6lS6siItAxP/s3hwJeN3iPT6WPNAnOmdXfUqURASfCU54MBZWYPufRaNIZBr16d1w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797847292;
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
	b=g/3wSgv7mfCvzEBeupjrNKfKdLMoD0xTnPU9QQT7HtGfPRb5fmgyEmorO8BX6Ky2G50E
	 eIe9ZVh6fCmPOac3FBoobjDjNzrX27bXugNwGL4am3aERXYr25XWiRdlt3OAJrbTqTcWV
	 XztgHmuupE/lBF2NwjYRMv+b8oEZDAJO+5oA5kuGv0J+bQstyVbBKjeu2dZfzpG70FbxI
	 LlMxmdUQj/KjjuFVRqfqbjUUMRtwTG6D3kkPubm5EJVv2Y54yI4BWNfCZy+HTZGmeW4pr
	 8bilgE7SrywHBectlRszhiQZWJ1hLQyUkSGU04PbPLuo1dmdD+1PuE1I2BlH+OFs3ew==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QjmlIizM;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797847292;
	bh=FBAYFfXUY20mOltILlyfESVxNqdSEMQ29Ee/jUDt5D8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=X3RFGFMdAV7PHpCd/d9JdqLx5Z9u1EFLb3Cg6agSP1hS4F1FR1zm8nXNJnS4h2dD8
	 fYL9z9L0HpTOzj90Feb4UvmA5733UfBOZYesTtm8UUZVzyz7QtPiO3ce9GEFZ2VO+f
	 khxEitJhc9BbPhaXtH96ZvoHOmdhMnPi8wRf8zPvKpjngF2zfC6e2igSDOSJJ5w646
	 H01YzOCq4OBFKH1tM/97j7JMN+YzSsHfbbwAojw+DBIWNq5ZmjiIgCie3OmhQiC231
	 aPUN+V4PgSgq4gsBQcMKnZM6E7gcBequS2M1p+hLIlC8O4NOjIlMrxwUizJv1m6DMH
	 XNsxlpyVJBcYQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CF96C60693;
	Mon, 21 Dec 2026 10:01:31 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3116F2A8
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 08:29:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 223AC60622
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 08:29:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fmkHbDGlv0e8 for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 08:29:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 15F7660621
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::435"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com;
 envelope-from=ansuelsmth@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=QjmlIizM
Received: from mail-wr1-x435.google.com (mail-wr1-x435.google.com
 [IPv6:2a00:1450:4864:20::435])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 15F7660621
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 08:29:50 +0000 (UTC)
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-4efcbe2087dso500751f8f.3
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 00:29:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797841789; x=1798446589;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FBAYFfXUY20mOltILlyfESVxNqdSEMQ29Ee/jUDt5D8=;
 b=QjmlIizMVbayvWIyCpBnBTRtKwfQneuiKNnLrgAgK0TTjIr0vmM0rgNSoVmCme4NbR
 SYkIj/iAbepWroghz5LEgwycpY00Iz1TY/Jq+v/qkPw43mXkkiHZ1+8V0BUP6UCzsUw3
 kLRemI8j0ZxReSiHf2oT12qlhEdH6yO6zBSvaYzTTobIsM3xNTN5/OoHmvLkLbIq8r5o
 O+wtxicXqXkrBMK9INulSKwRryhd6GNmIP0XftbYeAqwkOlRfYvqDv4J6w5NqM0Dj9sH
 ZhsNCk/r1fEE9F9OqV2sDJDQL074nNPllvINtr1h8LDJeIcqeqqJXzCZC+JCQ8dN3ocJ
 hAnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797841789; x=1798446589;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=FBAYFfXUY20mOltILlyfESVxNqdSEMQ29Ee/jUDt5D8=;
 b=qDE+qHnJe+HKDc2T8hTJuuhV3dtGMhviW/1EjMjYTSxB7ugeJ0IAUxwQ29we+8Itqq
 LHqX0cZUHKFysLfg2gZ7WSff4TdFDhH9h7IdAHxO7wK84rhaodqUZdaxxlXwc0SbdJI3
 p32SS4eUi/RQGu7Vw8f2Slv6gaEVSRDAq95blU/SHLZ7upzcghphLcrzRq06U3iFgB6K
 ScNNxGD+5lYseh7j2km4vslByU7d553U9kG3sX5iJVa4Eynv7hBzW8q1PXL2+07oe7z2
 EQrYZkWxb4+Md/14w2mQ5k/ZfUyrvpFjnLahyT2UECYDFvilNS/l8Ee3G4pmOh53OKdH
 LKJQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG3IoxzBEzuPWyheKf+YNl28eyMLovZ4fPP9ZAPC9AsXTX4v4o5tchbDOIX9FfNEtiXG/NroQA=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEBZoLqTi4qZilc27TGWdDAOXwQI1g42PqwQ+zOljwmG+GvZNDc
 ktfFX/XPoaxkkSW2JIj4R+DAKwjLusIKEEjfb268MzPrFM/RIgCxrmcO
X-Gm-Gg: AZFdTZfKXN/kwVP2JYAmWSJ6nf+YClGdEDHHR17h4zVasSNh9ljA4ly2ZFYePCAhjTy
 H2D0vWY5nUrTlKNLNdmw5DJNX1OAmNbzePKP08ZKxFNqrCzuJJ3yqqdj2dRbSaMkxXwT48Wwb8V
 UIn0p7I8I+c3vbcO0sec1VkpGAlSjD8Q2HOncTgDyW3omuvgM/M+flHLiNWvLHfWY5KlvlYjTU+
 B11XMO/X9OE7LErtTsF49YNK17V5lIFJ7d1ynV2CcWqUYIz8gB4JYnJXWuuI790cBgceVsiDNmf
 IjlExzdmPNSLC3+OS8N+SqCKpjZ3wf0QhTiBp2WiRqQk6YiPMxgvzomuN/b/HpVHMg6dfJ+ts+A
 1Oy/+VRiHARluzgaQLQEZjiU7iOzHg92ipvfBQg40/ZavD1qiqAy3ePIqxg6N2UAFvPOo6CAsfw
 fcoRnRIic1Lmpy+Cb/ugPjPheLWIMQrbkgnYdpIlRHcCCIPATH0deFLGAtEpFyEkVVSOxHA//KC
 IyqYRIQeJlcjXz1ZIyKuHWXaQ6XbPW5ekLu1iHlnKZNvx7+/6FbjJphxCEVV5Ii9Oapd/QJEuhz
 bE6OAs6pDoHsq6G7fMbPRNIVKgcGLxlj6OLL/tMCqalJyWkT+mK96QKxpfocMXskq2CTm56hfKx
 0rpmceVxT8a7dOv97qD6sKxrxeEs0hodrnatqe2r9LB8AeFKLZn1AoWZvNqNrR1hnRyTBKaZ2rC
 MTvQ==
X-Received: by 2002:a05:6000:1842:b0:4ed:eeda:48b with SMTP id
 ffacd0b85a97d-4eef766a6demr10486369f8f.40.1797841788673; 
 Mon, 21 Dec 2026 00:29:48 -0800 (PST)
Received: from Ansuel-XPS24.localdomain
 (host-80-180-234-241.pool80180.interbusiness.it. [80.180.234.241])
 by smtp.googlemail.com with ESMTPSA id
 ffacd0b85a97d-4efe6eb15bbsm3733564f8f.42.2026.12.21.00.29.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 00:29:48 -0800 (PST)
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
 Aristo Chen <aristo.chen@canonical.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 "Maxin B. John" <maxin.john@gmail.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Mehmet Fide <mehmet.fide@screeningeagle.com>,
 Philippe Reynes <philippe.reynes@softathome.com>,
 Vincent Jardin <vjardin@free.fr>,
 Ludwig Nussel <ludwig.nussel@siemens.com>,
 Carlo Caione <ccaione@baylibre.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Chen Huei Lok <chen.huei.lok@altera.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Anshul Dalal <anshuld@ti.com>, Johan Jonker <jbx6244@gmail.com>,
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
 =?UTF-8?q?Jo=C3=A3o=20Loureiro?= <joaofl@gmail.com>,
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>,
 Mateus Lima Alves <mateuslima.ti@gmail.com>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>,
 Tan Siewert <tan.siewert@9elements.com>,
 Neha Malcom Francis <n-francis@ti.com>,
 Charles Perry <charles.perry@microchip.com>,
 Sumit Garg <sumit.garg@oss.qualcomm.com>,
 Kuan-Wei Chiu <visitorckw@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Ana Bobillo <anabobillo3@gmail.com>,
 Frieder Schrempf <frieder.schrempf@kontron.de>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Martin Schwan <m.schwan@phytec.de>, u-boot@lists.u-boot-project.org
Cc: Simon Glass <sjg@chromium.org>
Subject: [PATCH v14 05/10] misc: fs_loader: validate requested offset on
 reading file
Date: Mon, 21 Dec 2026 09:29:14 +0100
Message-ID: <20261221082921.77478-6-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261221082921.77478-1-ansuelsmth@gmail.com>
References: <20261221082921.77478-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 21 Dec 2026 10:01:21 +0000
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

