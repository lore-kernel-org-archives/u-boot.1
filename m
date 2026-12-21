Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82016606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 10:01:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0zDbYAHd;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bL1qjIsP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 597C2405DF;
	Mon, 21 Dec 2026 10:01:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gDxOXDAQNWBV; Mon, 21 Dec 2026 10:01:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 017F8405D7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797847289;
	b=I7yQbkpQsDiiBffra4FuVIiIf0k84zByo78Rms/PmlvJm6BGeGk4RdhAr3cyrO2qgcOT
	 MqJEO/4MqtPqdiiAEQup+l64fpGh/5ShQvcOrz9c8D1zRugcgFyOMxDbRn8XDz8YJk7Nl
	 GcO9SrrWd+mxWXsciNCzqx6DQIZfnJwh3iwhJu4/+Jzjyc11F7T+633J6x26R7gJwDiu9
	 1YvzdB1puiLJMtqsZfHl3G7t7riCvyHDtxU5ZTIR+ZuKos0MBO0VD9SEknsFJ64aSV9UO
	 /OPa/83braY1++STMrbdFR5srU2FPIcDewZ7TM+EKVASzfZJPVIOeAxp7HXj4NXxUMg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797847289;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=e70GAvjFEWxRzR8NNl2lbdW0UwZB4OWny8O0BHrH0UY=;
	b=JzkxhWsIt7PVX6u0igHvAsxFl5g5z2ZRfY9g98SMV9xF1gr27atC2m+Q5uqJKyzAlcpS
	 259MLyGskpZBjrK6qrpYLMi+UowRlacBMdH/51/EsaUna41oTcJ940ezdmSLJA3bmvb7v
	 IkWq5ywwpWkmU6XCKfS9ASRTWCEHsIPXS03onqZJuUWWM+wkv1nf4pl0ByqZrABieT55z
	 tjfoyoMlGpClGvPb65yNuv2rEVZgJNr3rZLAuwmYPG55jyyLk2L9kugiB87Iomwog4Ewo
	 DutJbjvNMCYQYGsh0TGEw1FT/1MIxOfENJSBuoCBGsonpFk5R7VyvA59BqywD6BUrRg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bL1qjIsP;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797847289;
	bh=e70GAvjFEWxRzR8NNl2lbdW0UwZB4OWny8O0BHrH0UY=;
	h=From:To:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0zDbYAHdZLYZIczsK2PCjS+SHMelt676V5bObAwKmJqprOw2zGUbVMJyu8Ok5CXrj
	 MYXb3jutz6SRHyaGAyXgchTJAMExs4V9GW04FImJ5oma4c7ybNeu9abB2XbJnmnJPf
	 bQIyAVP9c7usZY6FxHypRQP18I+VejTR5qqs5D5uH03ifqVbOoYEKXwR3j9F/lEUek
	 o6kHPzcEDSWLeq5IfMnwDoCh/azGQo17rdYDOdZBOZYAQjEJrof1gSUgJMdHYZ7dTR
	 bm1Nl8cBrySBLHnDOFDobsgd3KIFiEGtEraqn7u6CZ9QBEjBJtzJBl8se4oaV2DAaB
	 s4ewdmiXRB90Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 017F8405D7;
	Mon, 21 Dec 2026 10:01:28 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1363EDA6
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 08:29:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id EE1B340560
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 08:29:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fB5pq17CrDfN for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 08:29:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8767640557
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com;
 envelope-from=ansuelsmth@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=bL1qjIsP
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com
 [IPv6:2a00:1450:4864:20::32b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8767640557
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 08:29:44 +0000 (UTC)
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4bc2a925194so34219205e9.3
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 00:29:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797841782; x=1798446582;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=e70GAvjFEWxRzR8NNl2lbdW0UwZB4OWny8O0BHrH0UY=;
 b=bL1qjIsPLCX7CfAyBylxWX/62ziFG90K5XGBnCj+KoX8sa7dIKctAMD/2+g0PhiypK
 Z4RMSRem3NX5XDOvL2yMsCXESLZ1TlsZJrs/6+TbBkEvZEkWVxENlxc7el1BrGjpRymY
 S3lmeLcgzYQe2mr54em/e6Kz4b7cSv2qYJGxTXty//G55nRZvbNh5ifioGO3ebruJDZ4
 1VfLrfeMbT+u+m8vJXexcZt4Ij2+HwAPjeYMrdI6nfo4isAKIMGvHVbVSTaWO6nkobCk
 VhsAIEmdj8DhKTKekSjlI2bcOPLhvorryKwIzWVkK/x1lbf03KrW8P+LI0uz2f79Bmg2
 0R/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797841782; x=1798446582;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=e70GAvjFEWxRzR8NNl2lbdW0UwZB4OWny8O0BHrH0UY=;
 b=cy5PwH3yRvZl5qs3PRDZ8nxiyTklvWvJe0oNKp/qcFbBnklzQhZhifkY93+AZi2WiE
 YCo7eFwGGkhEx0vqIKq9T08cdGdKBTIjwG6rNuAjkxMgL5TgRHr3YJSjOfL93NrA+pci
 Bkn5t0v9TyLuGMsK+dc/gsJMEovOrvUJliTuHGqSns/F34XvA53PQuZLRGQeUsOCTRHD
 0YNmQapNh1qzIlHlf8McfvsRvbI7oOzZXCaUv6CExn3R+VnHv1T8St42kNX8Ox56OPaO
 ZueI1FjS60kDeSrhT+jQO3VAPjm5rm2ifueJlCLAAtsODOdbyS4kMYSoYPLve8ke02+L
 vxEw==
X-Forwarded-Encrypted: i=1;
 AL+hErEAaRSoY6qWvJlyGIbJ+vgvPm7vNtaIgt8G065FyJhiXYJDUB2P8y9qTzj9vOgWiAWUHQLnvmg=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFjPPji0s5zngUpEipnAry55UmJjlCklL2jTKbevRi+X2YyICUe
 taJ1Rt5uRJJrxr16hkNrzJokAaebqPi7XGzzcOOeens+qeLKvmVGtg4g
X-Gm-Gg: AZFdTZfby/ED3JLYHRyJd5jiD2XvR4PYftp+Bm6+3LMOZWIFeThXte10v7ZnjLi931m
 5OC45tZ5N1cMnaVwYjCrX/enrDiLgZfFsPwwcBVRDlbU4NfCUtZUmGtT2LA8wzemoBzqHKEiRMn
 jm6Xtep6jz7/35AK6/LuB4K4mDPc1HBfFmokbCL9qQHEN46FDZl3C2X1FE7HiAEky9/NDe8AskV
 29BlXBOvsrlKBCT52B9wM4EvjRUO1HY9LP/yV31Mm0Vq9dQUeDv58eJd+QW8Gpzme4M/hSp+n0Q
 9jfG+CCWYlfCSqLWCqolA3WtcK+BHJoCp9ZAsMy48bqvbIShnStbZdsHZ6xtJuuqaIkNYKwBpJb
 gpEszLzYDh7hmK87oQAHlHhrS5Sykw6pzleE1VWlh5jGjMt0lfACJ+HGUNhG2VMDZyzILyefnvJ
 LVXxZYPA547T9kZ74EhppEH3KjXUyK2eekDbmsVUCtPLT8FrD54HXKpS5REIO/IQbT1J/pqmHvT
 7+DnT0yOkHw9PYZBoOTOubAJH8pN8Mv8T3vQxUhATedF2XnI2Vl7A3x+LavwtgZpRvgCx1QJ9wz
 rwWE2f7aqVqO5l5kzDH2bVOeXeAOAEwk9u/0eHRa9wAgFjCsCKVYZHM9qrrr1Ox89sG9l7xN2Re
 3gdFmUtbN6iafJenN1sGS8PKlSNYCl8CDnId8/YIawFbW3cOIeP1SbOw3YLoCzJ+Nkl3HBtkwYC
 PRqQ==
X-Received: by 2002:a05:600c:8b6c:b0:4bd:a1d9:f159 with SMTP id
 5b1f17b1804b1-4bdb254037emr100542945e9.6.1797841782049; 
 Mon, 21 Dec 2026 00:29:42 -0800 (PST)
Received: from Ansuel-XPS24.localdomain
 (host-80-180-234-241.pool80180.interbusiness.it. [80.180.234.241])
 by smtp.googlemail.com with ESMTPSA id
 ffacd0b85a97d-4efe6eb15bbsm3733564f8f.42.2026.12.21.00.29.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 00:29:41 -0800 (PST)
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
Subject: [PATCH v14 03/10] misc: fw_loader: detach raw SPI from FW loader to
 dedicated one
Date: Mon, 21 Dec 2026 09:29:12 +0100
Message-ID: <20261221082921.77478-4-ansuelsmth@gmail.com>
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

Handling raw SPI operation in the FS loader tha twas designed to read from
a mounted file system is confusing and can be problematic. Rework this and
move it to a dedicated loader under the new compatible "u-boot,spi-loader".

Aside from the compatible change, the implementation is exactly the same
with the raw SPI base offset encoded in the firmware name. The offset is
now applied when the firmware is requested (by checking the encoded
firmware name) instead of modifying the firmware offset.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 doc/device-tree-bindings/misc/fs_loader.txt |   6 +-
 drivers/misc/Kconfig                        |  21 ++++
 drivers/misc/fw_loader/Makefile             |   1 +
 drivers/misc/fw_loader/fs_loader.c          |  18 +--
 drivers/misc/fw_loader/fw_loader-uclass.c   |  51 +-------
 drivers/misc/fw_loader/internal.h           |  31 -----
 drivers/misc/fw_loader/spi_loader.c         | 131 ++++++++++++++++++++
 7 files changed, 162 insertions(+), 97 deletions(-)
 create mode 100644 drivers/misc/fw_loader/spi_loader.c

diff --git a/doc/device-tree-bindings/misc/fs_loader.txt b/doc/device-tree-bindings/misc/fs_loader.txt
index 8ee59db24d5d..ca0551d1f2bb 100644
--- a/doc/device-tree-bindings/misc/fs_loader.txt
+++ b/doc/device-tree-bindings/misc/fs_loader.txt
@@ -3,7 +3,7 @@
 Required properties:
 --------------------
 
-- compatible: should contain "u-boot,fs-loader"
+- compatible: should contain "u-boot,fs-loader" or "u-boot,spi-loader"
 - phandlepart: which block storage device and partition the image loading from,
 	       this property is required for mmc, usb and sata. This is unsigned
 	       32-bit array. For example phandlepart=<&mmc_0 1>, meaning use
@@ -49,8 +49,8 @@ ubi in device tree source as shown in below:
 	};
 
 	Example for qspi:
-	fs_loader4: fs-loader@4 {
+	fs_loader4: spi-loader@4 {
 		bootph-all;
-		compatible = "u-boot,fs-loader";
+		compatible = "u-boot,spi-loader";
 		sfconfig = <0 0>;
 	};
diff --git a/drivers/misc/Kconfig b/drivers/misc/Kconfig
index 8ed4fba47834..7deabc404fe7 100644
--- a/drivers/misc/Kconfig
+++ b/drivers/misc/Kconfig
@@ -655,6 +655,16 @@ config FS_LOADER
 	  The consumer driver would then use this loader to program whatever,
 	  ie. the FPGA device.
 
+config SPI_LOADER
+	bool "Enable loader driver for raw SPI interface"
+	select FW_LOADER_UCLASS
+	help
+	  This is raw SPI generic loader which can be used to load
+	  the file image from the raw SPI into target such as memory.
+
+	  The consumer driver would then use this loader to program whatever,
+	  ie. the FPGA device.
+
 config SPL_FW_LOADER_UCLASS
 	bool
 
@@ -669,6 +679,17 @@ config SPL_FS_LOADER
 	  The consumer driver would then use this loader to program whatever,
 	  ie. the FPGA device.
 
+config SPL_SPI_LOADER
+	bool "Enable loader driver for raw SPI interface in SPL"
+	select SPL_FW_LOADER_UCLASS
+	depends on SPL
+	help
+	  This is raw SPI generic loader which can be used to load
+	  the file image from the raw SPI into target such as memory.
+
+	  The consumer driver would then use this loader to program whatever,
+	  ie. the FPGA device.
+
 config GDSYS_SOC
 	bool "Enable gdsys SOC driver"
 	depends on MISC
diff --git a/drivers/misc/fw_loader/Makefile b/drivers/misc/fw_loader/Makefile
index f5df0db61c22..76d7b670ca8b 100644
--- a/drivers/misc/fw_loader/Makefile
+++ b/drivers/misc/fw_loader/Makefile
@@ -2,3 +2,4 @@
 
 obj-$(CONFIG_$(PHASE_)FW_LOADER_UCLASS) += fw_loader-uclass.o
 obj-$(CONFIG_$(PHASE_)FS_LOADER) += fs_loader.o
+obj-$(CONFIG_$(PHASE_)SPI_LOADER) += spi_loader.o
diff --git a/drivers/misc/fw_loader/fs_loader.c b/drivers/misc/fw_loader/fs_loader.c
index 903636b95e33..3ee6f90a9ef9 100644
--- a/drivers/misc/fw_loader/fs_loader.c
+++ b/drivers/misc/fw_loader/fs_loader.c
@@ -18,7 +18,6 @@
 #include <mapmem.h>
 #include <malloc.h>
 #include <spl.h>
-#include <spi_flash.h>
 
 #ifdef CONFIG_CMD_UBIFS
 #include <ubi_uboot.h>
@@ -111,26 +110,15 @@ static int fw_get_filesystem_firmware(struct udevice *dev)
 					     FS_TYPE_UBIFS);
 		else
 			ret = -ENODEV;
-	} else if (plat->data_type == DATA_FS) {
+	} else {
 		ret = select_fs_dev(plat);
 	}
 
 	if (ret)
 		goto out;
 
-	if (plat->data_type == DATA_FS) {
-		ret = fs_read(upriv->name, (ulong)map_to_sysmem(upriv->data),
-			      upriv->offset, upriv->size, &actread);
-	} else if (plat->data_type == DATA_RAW) {
-		if (IS_ENABLED(CONFIG_SPI_FLASH)) {
-			ret = spi_flash_read_dm(plat->flash, upriv->offset,
-						upriv->size,
-						(void *)upriv->data);
-			actread = upriv->size;
-		} else {
-			ret = -ENOSYS;
-		}
-	}
+	ret = fs_read(upriv->name, (ulong)map_to_sysmem(upriv->data),
+		      upriv->offset, upriv->size, &actread);
 
 	if (ret) {
 		debug("Error: %d Failed to read %s from flash %lld != %zu.\n",
diff --git a/drivers/misc/fw_loader/fw_loader-uclass.c b/drivers/misc/fw_loader/fw_loader-uclass.c
index dce98b9d8863..fe4933e07700 100644
--- a/drivers/misc/fw_loader/fw_loader-uclass.c
+++ b/drivers/misc/fw_loader/fw_loader-uclass.c
@@ -11,7 +11,6 @@
 #include <errno.h>
 #include <fw_loader.h>
 #include <linux/types.h>
-#include <spi_flash.h>
 
 #if CONFIG_IS_ENABLED(CMD_UBIFS)
 #include <ubi_uboot.h>
@@ -103,7 +102,6 @@ static int fw_loader_pre_probe(struct udevice *dev)
 	fw_loader_node = dev_ofnode(dev);
 	if (ofnode_valid(fw_loader_node)) {
 		u32 phandlepart[2];
-		u32 sfconfig[2];
 
 		if (!ofnode_read_u32_array(fw_loader_node, "phandlepart",
 					   phandlepart, 2)) {
@@ -116,34 +114,6 @@ static int fw_loader_pre_probe(struct udevice *dev)
 
 		plat->ubivol = (char *)ofnode_read_string(fw_loader_node,
 							  "ubivol");
-
-		if (!ofnode_read_u32_array(fw_loader_node, "sfconfig", sfconfig,
-					   2)) {
-			plat->data_type = DATA_RAW;
-			plat->sfconfig.bus = sfconfig[0];
-			plat->sfconfig.cs = sfconfig[1];
-		} else {
-			plat->data_type = DATA_FS;
-		}
-	}
-
-	if (IS_ENABLED(CONFIG_SPI_FLASH) &&
-	    plat->data_type == DATA_RAW && !plat->flash) {
-		debug("bus = %d\ncs = %d\n",
-		      plat->sfconfig.bus, plat->sfconfig.cs);
-
-		ret = spi_flash_probe_bus_cs(plat->sfconfig.bus,
-					     plat->sfconfig.cs,
-					     &plat->flash);
-		if (ret) {
-			debug("fs_loader: Failed to initialize SPI flash at ");
-			debug("%u:%u (error %d)\n", plat->sfconfig.bus,
-			      plat->sfconfig.cs, ret);
-			return -ENODEV;
-		}
-
-		if (!plat->flash)
-			return -EINVAL;
 	}
 
 	if (CONFIG_IS_ENABLED(DM) && plat->phandlepart.phandle) {
@@ -180,28 +150,13 @@ static int _request_firmware_prepare(struct udevice *dev,
 				     const char *name, void *dbuf,
 				     size_t size, u32 offset)
 {
-	struct fw_loader_plat *plat = dev_get_uclass_plat(dev);
 	struct firmware *upriv = dev_get_uclass_priv(dev);
-	char *endptr;
-	u32 fw_offset;
-
-	if (plat->data_type == DATA_RAW) {
-		if (!name)
-			return -EINVAL;
-
-		fw_offset = simple_strtoul(name, &endptr, 16);
-		if (name == endptr || *endptr != '\0')
-			return -EINVAL;
 
-		upriv->offset = fw_offset + offset;
-	} else {
-		if (!name || name[0] == '\0')
-			return -EINVAL;
-
-		upriv->offset = offset;
-	}
+	if (!name || name[0] == '\0')
+		return -EINVAL;
 
 	upriv->name = name;
+	upriv->offset = offset;
 	upriv->data = dbuf;
 	upriv->size = size;
 
diff --git a/drivers/misc/fw_loader/internal.h b/drivers/misc/fw_loader/internal.h
index 350bf4ab7c8a..9ff43e872554 100644
--- a/drivers/misc/fw_loader/internal.h
+++ b/drivers/misc/fw_loader/internal.h
@@ -5,20 +5,6 @@
 #ifndef _FW_LOADER_INTERNAL_H_
 #define _FW_LOADER_INTERNAL_H_
 
-/**
- * struct sf_config - A place for storing serial flash configuration
- *
- * This holds information about bus and chip-select of a serial flash
- * configuration.
- *
- * @bus: SPI bus number.
- * @cs: SPI chip selection.
- */
-struct sf_config {
-	u32 bus;
-	u32 cs;
-};
-
 /**
  * struct phandle_part - A place for storing phandle of node and its partition
  *
@@ -50,17 +36,6 @@ struct fw_loader_ops {
 
 #define fw_loader_get_ops(dev)	((const struct fw_loader_ops *)(dev)->driver->ops)
 
-/**
- * enum data_flags - Flag to indicate data as RAW or as filesystem
- *
- * DATA_RAW: Data stored as RAW.
- * DATA_FS: DATA stored as filesystem.
- */
-enum data_flags {
-	DATA_RAW, /* Stored in raw */
-	DATA_FS,  /* Stored within a file system */
-};
-
 /**
  * struct fw_loader_plat - A place for storing all supported storage devices
  *
@@ -69,17 +44,11 @@ enum data_flags {
  * @phandlepart: Attribute data for block device.
  * @mtdpart: MTD partition for ubi partition.
  * @ubivol: UBI volume-name for ubifsmount.
- * @data_type: Data type (RAW or filesystem).
- * @sfconfig: Serial flash configuration.
- * @flash: SPI flash device used for RAW offset reads.
  */
 struct fw_loader_plat {
 	struct phandle_part phandlepart;
 	char *mtdpart;
 	char *ubivol;
-	enum data_flags data_type;
-	struct sf_config sfconfig;
-	struct udevice *flash;
 };
 
 /**
diff --git a/drivers/misc/fw_loader/spi_loader.c b/drivers/misc/fw_loader/spi_loader.c
new file mode 100644
index 000000000000..1bd38bb2db00
--- /dev/null
+++ b/drivers/misc/fw_loader/spi_loader.c
@@ -0,0 +1,131 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (C) 2018-2019 Intel Corporation <www.intel.com>
+ * Copyright (C) 2026 Christian Marangi <ansuelsmth@gmail.com>
+ */
+
+#define LOG_CATEGORY UCLASS_FIRMWARE_LOADER
+
+#include <dm.h>
+#include <errno.h>
+#include <log.h>
+#include <linux/string.h>
+#include <spi_flash.h>
+
+#include "internal.h"
+
+/**
+ * struct sf_config - A place for storing serial flash configuration
+ *
+ * This holds information about bus and chip-select of a serial flash
+ * configuration.
+ *
+ * @bus: SPI bus number.
+ * @cs: SPI chip selection.
+ */
+struct sf_config {
+	u32 bus;
+	u32 cs;
+};
+
+/**
+ * struct spi_loader_priv - A place for storing all SPI loader info
+ *
+ * This holds information about all SPI loader info for driver use.
+ *
+ * @sfconfig: Serial flash configuration.
+ * @flash: SPI flash device used for RAW offset reads.
+ */
+struct spi_loader_priv {
+	struct sf_config sfconfig;
+	struct udevice *flash;
+};
+
+/**
+ * fw_get_spi_firmware - load firmware into an allocated buffer.
+ * @dev: An instance of a driver.
+ *
+ * Return: Size of total read, negative value when error.
+ */
+static int fw_get_spi_firmware(struct udevice *dev)
+{
+	struct firmware *upriv = dev_get_uclass_priv(dev);
+	struct spi_loader_priv *priv = dev_get_plat(dev);
+	u32 base_offset;
+	char *endptr;
+	int ret;
+
+	if (!IS_ENABLED(CONFIG_SPI_FLASH))
+		return -ENOSYS;
+
+	base_offset = simple_strtoul(upriv->name, &endptr, 16);
+	if (upriv->name == endptr || *endptr != '\0')
+		return -EINVAL;
+
+	ret = spi_flash_read_dm(priv->flash, base_offset + upriv->offset,
+				upriv->size, (void *)upriv->data);
+	if (ret) {
+		debug("Error: %d Failed to read %s from flash %zu.\n",
+		      ret, upriv->name, upriv->size);
+		return ret;
+	}
+
+	return upriv->size;
+}
+
+static const struct fw_loader_ops spi_loader_ops = {
+	.get_firmware = fw_get_spi_firmware,
+};
+
+static int spi_loader_of_to_plat(struct udevice *dev)
+{
+	struct spi_loader_priv *priv = dev_get_plat(dev);
+	ofnode fw_loader_node;
+
+	fw_loader_node = dev_ofnode(dev);
+	if (ofnode_valid(fw_loader_node)) {
+		u32 sfconfig[2];
+
+		if (ofnode_read_u32_array(fw_loader_node, "sfconfig",
+					  sfconfig, 2))
+			return -EINVAL;
+
+		priv->sfconfig.bus = sfconfig[0];
+		priv->sfconfig.cs = sfconfig[1];
+	}
+
+	return 0;
+}
+
+static int spi_loader_probe(struct udevice *dev)
+{
+	struct spi_loader_priv *priv = dev_get_plat(dev);
+	int ret;
+
+	ret = spi_flash_probe_bus_cs(priv->sfconfig.bus,
+				     priv->sfconfig.cs,
+				     &priv->flash);
+	if (ret) {
+		debug("fs_loader: Failed to initialize SPI flash at ");
+		debug("%u:%u (error %d)\n", priv->sfconfig.bus,
+		      priv->sfconfig.cs, ret);
+		return -ENODEV;
+	}
+
+	return 0;
+}
+
+static const struct udevice_id spi_loader_ids[] = {
+	{ .compatible = "u-boot,spi-loader"},
+	{ }
+};
+
+U_BOOT_DRIVER(spi_loader) = {
+	.name		= "spi-loader",
+	.id		= UCLASS_FIRMWARE_LOADER,
+	.of_match	= spi_loader_ids,
+	.of_to_plat	= spi_loader_of_to_plat,
+	.probe		= spi_loader_probe,
+	.ops		= &spi_loader_ops,
+	.priv_auto	= sizeof(struct spi_loader_priv),
+};
-- 
2.55.0

