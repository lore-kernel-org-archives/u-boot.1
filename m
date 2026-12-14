Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EF15606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 22:23:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=csJNwtqs;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=utYZvIx4
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id EC94C60A88;
	Mon, 14 Dec 2026 22:23:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J3jSR47TuPe1; Mon, 14 Dec 2026 22:23:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A193560A80
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797287037;
	b=boVXtsr8xioEunxS4X9YVqVexkb1q+p7eBQV2YvCvLA+4botVeDf8x7BrkY1617eUFDo
	 WB1d0Z1onxA+AYVr+esHRbYoon8Zj9DHCt6HxMW1RyH1PXuYoY4VTpIV4rpESBeV7bfS1
	 rlM3MKwm6z0hHA2T9G2drOZH0YRaIVMHh8mjgTTETit0z0jJ8EEpzvCIEG42Ply0BaH35
	 SuiClpvoHh26j1f4mLypDjK0GoGttINHuFE2RNdeQNPTyK5Mtq3WV0lmU0epcTnm++Yuq
	 qztl0pVQuxjdF3h9OL1hrkyurImri5X5aO4MWf0e0RRZvVa131AciH9v2Xg5Zd7sL2Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797287037;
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
	b=sf8jgegd6JNoHVBnph5VzHbzWBKhudZIa8c8fUcneflY2tY7AIlQ+vJYEZyXKom+UFcq
	 dhRrs7+1+F4cksNQp/WdGw9Y1gEHqmbJUN+YT9iWktzlAHBHRPqi3zEujQVyRTwb0W8OF
	 8AoSKMVXRzmul9DzJm1W6BZJZUa+OApC1hdcFtG/19BrFNp7r+R9NZIT3m/SnbNo2YKpo
	 1zBH9QmOVIm4wSiIWKEUm1PSrDxM0UelW/iGhp/sNHMnbwKDmeKPxCjj+aI9OjqezniXx
	 3hRn+ZoPPFfTw7kiJY+vbXvBH9SuC9FV/Jb8WtfLPLbwe8i5TbfaE3RrYcIH9Ym8hxQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797287037;
	bh=e70GAvjFEWxRzR8NNl2lbdW0UwZB4OWny8O0BHrH0UY=;
	h=From:To:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=csJNwtqsggk53zDdPach3LKmGivGMBF+TD6jk/mNuJlXQiWReL/zFzvBrSOF+njBo
	 KunUn47qyWAnZY80RhaT0pYwoBuJKnnkAVXdW0+Q8lSdyVzfaw+rRC0z45K6jeJd1Q
	 QhaG4ni8tPTtyNBWAP52nAv1+YHckFttcr7sEoA0JkhEKhhYrE7h9qwr86DcxE7Nyf
	 7GPOV8S69PTgZKcqBtfAb7G5gioIBcW49fj+8uqgkqD7FbXogC+suTsv2OmK12FrUF
	 xZh9/Ipbk//lszoLf/Tkwn7jaaVTCPRCxpfMLmfhiKfzegR7Ok7yBXwCZtM+16EtDN
	 PKVapP//xf6ew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A193560A80;
	Mon, 14 Dec 2026 22:23:57 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 08A7ED7
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 18:34:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EF1E980D44
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 18:34:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wpKs8g4wXrHt for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 18:34:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A859E80D2D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com;
 envelope-from=ansuelsmth@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=utYZvIx4
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com
 [IPv6:2a00:1450:4864:20::335])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A859E80D2D
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 18:34:39 +0000 (UTC)
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bd8154f27bso11893665e9.0
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:34:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797273277; x=1797878077;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=e70GAvjFEWxRzR8NNl2lbdW0UwZB4OWny8O0BHrH0UY=;
 b=utYZvIx4Quq78+JBB8nhaSBjxMNKHVqVYAGUOcu164rngO1xhOXmYM9CWjWkfRXqP9
 +jMS+9vlZfHOUVM966Cs3B4Fh3VAy8FrMaxF/hTTxzNBLuveTh0rycitE0FcNsutxZEG
 EfPk7TbhpujMdka1BnCh6y98Gj4BhmnhXl9uOm+4ROcIgMDs5UAsBBYjo5pCYenVUBz2
 JHeOkrf4DKkwojtplOX8dKn8Jic7HxbDswDwCsnlpVoMdt5v6helt76xK8H/C0t+H/NV
 QGwrNwFhWO7D4egjIOY0KthkKL7vXRyAUhr+/GlKJ5l8CaafCJdrI2o7x96rDKgXFs7C
 q7PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797273277; x=1797878077;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=e70GAvjFEWxRzR8NNl2lbdW0UwZB4OWny8O0BHrH0UY=;
 b=cYkSF4cbzrDQks3AVATGpmTJCVuYtrqJfofYhHt8hyd3rpxY/zv1Wos9JktLAXX0NY
 6UZfER0ELh8AAwXfR1snQHbGb7pz1VV0b2FRsRYyacDBC3LlG+5/uFZ3le+Dk2GzdkxK
 qi3b/TvRjtCXQ0Dihsgw6p0MXSU/ahj3mcrOjYf2zd54aljQlnOwH5Lwr0KBsYxmcU9X
 ibcCFtf+RqUY4PzPxc37ss8D2cFWfhdRjbOP4TYQVFERd5AaEzJH1IcfmpMZdBcUfcQf
 k+aJFiit8W0dqoQOFInEVmQuLpW8KqPpYMOuTYRRvhx7actFCZlGvNTOe0FzuOhn6GRB
 Trdw==
X-Forwarded-Encrypted: i=1;
 AL+hErFejh4NVe1nK2WiJaKkEWFAORKVBW2RJe/YN8Q3UIKWDMRU0LH1auNTTOUaSdz2uPZdkBc858A=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z83GmUBVY+Ak3ftACdedYlidZlyJNd+eXZiUfMYXI8jEIYZD8+t
 bdLPU+1YSpDvql5B2gG1dkx3oZacunbRvk3JVn4umG3L4x7kfSI7j3xX
X-Gm-Gg: AZFdTZdjUp5QADUL9F0kgi5o2UwC71qGFs1gLBNa7KTtKZlmPd5JskGAbhLmfyketN8
 +UepwrZCe837lXTBfi1MJTm4UAEXrCWdcmYyiI9fXUfbxhtUDSnvElSohITHSmBeR96QAL7izTN
 NQv5lcgFR5FtA4itvlOgZf0ZgeXVgSwX+rAFfvod0NWXj/gTFGjTYG0t6PAMjHpY1NqDNDrYeIW
 unlYl5T8sWrQiI8I4RJFZj+Jk43C27LmOM3b7nId1PIbI89RUAMAWV7nhb/N40I4pk96XrKHJBE
 iJHG4ZrOJ7adZhyTG2O+dK58SgexJy3UeX7hViqGEMj9bP78VGvoID6scSUnQpiE+yWsON7znLK
 Wo3II94Ne65kJirn0qlzznvI5CsaVWDGCjtgtpd6kNWcZ4GnowBM/PAkstrNPgGiYA+ItBTbNJD
 HkRjWRt2swJNoDo1gmwOCYUsp/i6rCzibAKPzm5YEzb3O27pkY4pZHJFgxjt/WAl5CQeS79cLSV
 Olm2jvlN3hUQeh+lg1OSvUKFbKrI3u94wsQkG6PLedRjdmkJR5g0hCTHeoz3smLVPSKh7GgjOK2
 ji3Gc/iRpcQPu3qpTX/pHmcMwjkb/X1PNPo3R3y7jgF23KHsuFkpPcLvxXkKQD64Nlbo4GffDZK
 StLnEujo7j9drxVTOPRPQ0dUjl09jJu0JSA==
X-Received: by 2002:a05:600c:34c8:b0:4bc:2bfe:978c with SMTP id
 5b1f17b1804b1-4bc34d87addmr135233545e9.26.1797273277422; 
 Mon, 14 Dec 2026 10:34:37 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it.
 [93.34.92.103]) by smtp.googlemail.com with ESMTPSA id
 5b1f17b1804b1-4bc27bf1a3asm216081365e9.1.2026.12.14.10.34.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 10:34:37 -0800 (PST)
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
Subject: [PATCH v13 03/10] misc: fw_loader: detach raw SPI from FW loader to
 dedicated one
Date: Mon, 14 Dec 2026 19:34:04 +0100
Message-ID: <20261214183418.1308958-4-ansuelsmth@gmail.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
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

