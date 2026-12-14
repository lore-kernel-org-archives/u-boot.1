Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F57C606A32C
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 22:24:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=w67qNYxX;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uCaqZILq
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id F26AF80DF7;
	Mon, 14 Dec 2026 22:24:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uIuv1z2DAxJn; Mon, 14 Dec 2026 22:24:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9398C80E05
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797287052;
	b=rD6N5cHedOVhVodFGvQX1pxUIeRhunW/0WAR6OfulxJEUsGY+KZWIeCA0VoL3ToO2k38
	 /ibE7UiYl5kG5KI4WC4AJwpzHzlnbNy0nTjANFD0cdKADa5UshKwO1DtLjS4/mwcB9OkP
	 nvcf0LKmixuegxjWbL5oUti93AAjoQjbBQgu5Y+Ak95itEA/83y6JHcW5gWEVze3iNTA0
	 gEm/DxBg4wOUUPe6m3R2LszMnawPPksGFkJM2ObZfpuRchhVdxO4Gq9ubvOmLCcYEGc/T
	 qP5F33HCXXIRl+zSd6oc6559Fh6uEzIdUgyyqR2uNMZycLykqDqt/ki/DqQnZHei34Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797287052;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=8tPHL/riZ7xIUACi/UCtLHoewpNYM4ZC4WbnyIYIPKM=;
	b=QJaVaBohBM6uS24st90CyR1DS9pdjImUdcAoYt7FcoaKArwOEbjiJTu4IusrqDheSxv+
	 KO6wRIlRF34ZPfybKLgzT9xeRDCVMsnGS0WrsL0z37daNsq5GSuSN9/lteIWPzH3IyuLZ
	 DlrttZzYXpPo9wvq+uvWBjfm+wIFR0umJuazKYvPTH7ITyrVlUx4Ci8WDSXptbak06EaZ
	 Gy11B51I+RwlXT51HKIrgM05UBkMqoSb9T0OIcKddnRl/VDIHU4x+MdYQ63tygQW78+B7
	 olLVzAtvNu4AsqdYZBW1G2bJceDUyycEPt2c+kK/wrBJsX5rzTp+Xb6WPfL31MDOF7A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uCaqZILq;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797287052;
	bh=8tPHL/riZ7xIUACi/UCtLHoewpNYM4ZC4WbnyIYIPKM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=w67qNYxXSO5Lwd0Ho9dARVvLaB0fC62o22h6bvsRsIIkeu4RANwp3h8mpyUcW0Zn6
	 Ei4oFFIhPASmbaIVWOUN6FxrxFpQ/Kyz7u9vJpsYAx9xQLOEpRF/mmAE8/V1EmrXr0
	 GPTXgukCBiRsygvnqsKYB8vWI7hYi8uO0ppnw+tDS06xrTSe3gwMbdOpoPl5H/HwhN
	 eDJUnmyYOhhAdcwHgJWI9jdT6zeKRkvGVYGiRhRK94uxoruaQGagGppQ1tPa+LP7vL
	 wv/e0808PR8QwSaGsJnaPU4d59HesVKuNQVdZSMHweZcenFYC4eejo52glZgPO0YLt
	 AuA4nHRn+HePw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9398C80E05;
	Mon, 14 Dec 2026 22:24:11 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id EA962D3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 18:35:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D0BC080D44
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 18:35:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V1vcivWlzYpN for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 18:35:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7686580D2D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=ansuelsmth@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=uCaqZILq
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7686580D2D
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 18:34:59 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bd8159a322so12278335e9.1
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:34:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797273297; x=1797878097;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8tPHL/riZ7xIUACi/UCtLHoewpNYM4ZC4WbnyIYIPKM=;
 b=uCaqZILqfMYE3/Z3A9hnMB+uJdIOhOUuVCcA2zQK2PzaDfSPfgEVoZ2CzxmXnPD0oJ
 sELPwXjtXeYb9zDwYMpruoNA7VJ/U3UivH9Jc1w711mYEG0+FdugFmlOOCt6DZzng4nC
 VjrGeVmKfxFEJAv53bWawnRVV0mB8LezZ2j+Q25ib2f70rHRxOz+uJRkuB7LDZD0kHUC
 aKwGPpQan/sTIkv6QMF4iO+OoeT/+zXlzj6S3e8GIAVXbckeBhOj36qiXqHD4LF20ndI
 9buO6mb6rdSyEfrcNPkgQNMvttV2xzlN4YQxrotqkzutBMcDebMn+cvV31M4zi3liKFT
 QqLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797273297; x=1797878097;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8tPHL/riZ7xIUACi/UCtLHoewpNYM4ZC4WbnyIYIPKM=;
 b=H17H69xqcO5h7TUwcMghxObZLf4401JOe3RWPkgPMtDLa95n/ikeLg2XzXtpUqhVup
 Gv3lHKMgkzjtRSX3Bd9+Cu78tY60IfUikmhPXGynMw/VgN+49kroHnNdzrDR6mnd+yo1
 PCQCEJHT4/hLY+xDc7LWtN5al3UeogD0269dHeRG4228yQXnljpTg0y/ahfan+EfziMK
 IQCpqzBKbziZ0+BA6Of0WImVcKzIt5YviZEYAjNRZGPbF8qwLrU3OQUBjFT3/XHar4BG
 WuD0FLjvVZhJrG6mVKSM4fKs9IMg/iMOTQPo2nxLOF4ooGU7SICSpJg8bMqNvoeJzl/I
 UKCg==
X-Forwarded-Encrypted: i=1;
 AL+hErHND+ZH2LIINfC3xMpLStOqlPS9fnPdjx6neUzm0xpTmYLfy/t7/NvGZiORzeuEThF7glTwSjU=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9aildR5qoFZyAWvDnbpupWGD7FQKBDoJJ0OTD9ZOE/2q3G5RZf
 1flTkLZn/gbcX9LM9W+7sLndrHYKUdVM6K4wahFmF0++ccnvftHFSDPz
X-Gm-Gg: AZFdTZcuxeL03eOJPTudVnwDLkR13kX1BY6ACX7wHpPA0oDeQFKbZJ/KzdraKmrtJKZ
 Xul6qkcpyVcQywY3ykgLlPq0IilPSzlpyI+MYmIa+4WUu+wN6sFqYgjvW24nXbWKthDBpxDu9A8
 yMhD9tcRLJUOgQooVownMjHCIbjLT6VU23ZFWDB8TnNRSmBbrciru1ZQjt6+rBrPZcxH1rJdHFO
 gEEzaVEsC/b2aqH90oZykqJmxwAtXGm/z+1KRR0xvE1rNUbSwEGXQwusDKKyCpLq8f64D1pMg+q
 cTXQl2C1mKWUulSTYNYGX1G+3wHwXJFhlz0haySGzIARxdk4KHyNrX0hb1oyeGPsdZjVexec+LQ
 QwZz/0gf4iJGf5pejlQ25WGBFj14GJjW/Iks/37gZ/f8/GLmEAkGkI6PKvGKuRFl1VTo9df0WwV
 idCoBh9jKIUmKqtgiJb/OPOL872q2nw/7+Gs1cMBJxF880QVpolPz9AOYgvAzjS3QpsqXtumMWp
 vso21KOy3d4387y4wiBUkfAQzfsKLaReUU1uN+/yisdvtXf5xo3RNuCJHHab/rOFstCHxzZoxqx
 72dm3M8kMzZ7jBmYDeq4fRvn+vzNrJxUJCNgia4IRKqf6EfXZY3NLZRUfCiScSkptPtScpP05rV
 Q1n3KWUriKTA3ate8/DBNilmRfIpfqx4lEg==
X-Received: by 2002:a05:600c:3555:b0:4bc:2e67:cad4 with SMTP id
 5b1f17b1804b1-4bc368f5775mr129073025e9.33.1797273297177; 
 Mon, 14 Dec 2026 10:34:57 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it.
 [93.34.92.103]) by smtp.googlemail.com with ESMTPSA id
 5b1f17b1804b1-4bc27bf1a3asm216081365e9.1.2026.12.14.10.34.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 10:34:56 -0800 (PST)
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
Subject: [PATCH v13 10/10] test: dm: Add test for FW Loader feature
Date: Mon, 14 Dec 2026 19:34:11 +0100
Message-ID: <20261214183418.1308958-11-ansuelsmth@gmail.com>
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

Add basic test for FW Loader feature for the Filesystem way and FIP.

Additional MMC testing image are added that loads a dummy firmware.bin in
a fat partition or a simple FIP blob.

Reviewed-by: Simon Glass <sjg@chromium.org>
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 arch/sandbox/dts/test.dts          |  38 +++++
 configs/sandbox64_defconfig        |   2 +
 configs/sandbox_defconfig          |   2 +
 configs/sandbox_flattree_defconfig |   2 +
 configs/sandbox_noinst_defconfig   |   2 +
 configs/sandbox_spl_defconfig      |   4 +
 configs/sandbox_vpl_defconfig      |   4 +
 test/dm/Makefile                   |   1 +
 test/dm/fw_loader.c                | 254 +++++++++++++++++++++++++++++
 test/py/tests/test_ut.py           |  58 +++++++
 10 files changed, 367 insertions(+)
 create mode 100644 test/dm/fw_loader.c

diff --git a/arch/sandbox/dts/test.dts b/arch/sandbox/dts/test.dts
index 4e4bc871be0b..436bd6efb047 100644
--- a/arch/sandbox/dts/test.dts
+++ b/arch/sandbox/dts/test.dts
@@ -191,6 +191,18 @@
 		};
 	};
 
+	fs_loader: fs-loader {
+		bootph-all;
+		compatible = "u-boot,fs-loader";
+		phandlepart = <&mmc14 1>;
+	};
+
+	fip_loader: fip-loader {
+		bootph-all;
+		compatible = "u-boot,fip-loader";
+		phandlepart = <&mmc15 1>;
+	};
+
 	cedit: cedit {
 	};
 
@@ -1431,6 +1443,20 @@
 		filename = "mmc13.img";
 	};
 
+	/* This is used for FS Loader tests */
+	mmc14: mmc14 {
+		status = "disabled";
+		compatible = "sandbox,mmc";
+		filename = "mmc14.img";
+	};
+
+	/* This is used for FIP Loader tests */
+	mmc15: mmc15 {
+		status = "disabled";
+		compatible = "sandbox,mmc";
+		filename = "mmc15.img";
+	};
+
 	pch {
 		compatible = "sandbox,pch";
 	};
@@ -2218,6 +2244,18 @@
 		ethphy1: ethernet-phy@1 {
 			reg = <1>;
 		};
+
+		ethernet-phy@2 {
+			reg = <2>;
+
+			firmware-loader = <&fs_loader>;
+		};
+
+		ethernet-phy@3 {
+			reg = <3>;
+
+			firmware-loader = <&fip_loader>;
+		};
 	};
 
 	pm-bus-test {
diff --git a/configs/sandbox64_defconfig b/configs/sandbox64_defconfig
index c54e1d8141b8..820cc12c19b9 100644
--- a/configs/sandbox64_defconfig
+++ b/configs/sandbox64_defconfig
@@ -176,6 +176,8 @@ CONFIG_CROS_EC_SPI=y
 CONFIG_P2SB=y
 CONFIG_PWRSEQ=y
 CONFIG_I2C_EEPROM=y
+CONFIG_FIP_LOADER=y
+CONFIG_FS_LOADER=y
 CONFIG_MMC_SANDBOX=y
 CONFIG_DM_MTD=y
 CONFIG_MTD_RAW_NAND=y
diff --git a/configs/sandbox_defconfig b/configs/sandbox_defconfig
index 626daa3f624a..88c96534bf13 100644
--- a/configs/sandbox_defconfig
+++ b/configs/sandbox_defconfig
@@ -266,6 +266,8 @@ CONFIG_CROS_EC_SPI=y
 CONFIG_P2SB=y
 CONFIG_PWRSEQ=y
 CONFIG_I2C_EEPROM=y
+CONFIG_FIP_LOADER=y
+CONFIG_FS_LOADER=y
 CONFIG_SPI_EEPROM=y
 CONFIG_MMC_PCI=y
 CONFIG_MMC_SANDBOX=y
diff --git a/configs/sandbox_flattree_defconfig b/configs/sandbox_flattree_defconfig
index 0b048ac085b7..d1a61538317d 100644
--- a/configs/sandbox_flattree_defconfig
+++ b/configs/sandbox_flattree_defconfig
@@ -139,6 +139,8 @@ CONFIG_CROS_EC_SPI=y
 CONFIG_P2SB=y
 CONFIG_PWRSEQ=y
 CONFIG_I2C_EEPROM=y
+CONFIG_FIP_LOADER=y
+CONFIG_FS_LOADER=y
 CONFIG_MMC_SANDBOX=y
 CONFIG_SPI_FLASH_SANDBOX=y
 CONFIG_BOOTDEV_SPI_FLASH=y
diff --git a/configs/sandbox_noinst_defconfig b/configs/sandbox_noinst_defconfig
index 4bb5c5372201..96801d774bbd 100644
--- a/configs/sandbox_noinst_defconfig
+++ b/configs/sandbox_noinst_defconfig
@@ -175,7 +175,9 @@ CONFIG_CROS_EC_SPI=y
 CONFIG_P2SB=y
 CONFIG_PWRSEQ=y
 CONFIG_SPL_PWRSEQ=y
+CONFIG_FIP_LOADER=y
 CONFIG_FS_LOADER=y
+CONFIG_SPL_FIP_LOADER=y
 CONFIG_SPL_FS_LOADER=y
 CONFIG_MMC_SANDBOX=y
 CONFIG_DM_MTD=y
diff --git a/configs/sandbox_spl_defconfig b/configs/sandbox_spl_defconfig
index 869a1f9640c5..8c6ab81c0e4f 100644
--- a/configs/sandbox_spl_defconfig
+++ b/configs/sandbox_spl_defconfig
@@ -155,6 +155,10 @@ CONFIG_P2SB=y
 CONFIG_PWRSEQ=y
 CONFIG_SPL_PWRSEQ=y
 CONFIG_I2C_EEPROM=y
+CONFIG_FIP_LOADER=y
+CONFIG_FS_LOADER=y
+CONFIG_SPL_FIP_LOADER=y
+CONFIG_SPL_FS_LOADER=y
 CONFIG_MMC_SANDBOX=y
 CONFIG_SPI_FLASH_SANDBOX=y
 CONFIG_SPI_FLASH_ATMEL=y
diff --git a/configs/sandbox_vpl_defconfig b/configs/sandbox_vpl_defconfig
index e0b3a2d7112c..b48dc59a4abd 100644
--- a/configs/sandbox_vpl_defconfig
+++ b/configs/sandbox_vpl_defconfig
@@ -160,6 +160,10 @@ CONFIG_CROS_EC_SPI=y
 CONFIG_P2SB=y
 CONFIG_PWRSEQ=y
 CONFIG_SPL_PWRSEQ=y
+CONFIG_FIP_LOADER=y
+CONFIG_FS_LOADER=y
+CONFIG_SPL_FIP_LOADER=y
+CONFIG_SPL_FS_LOADER=y
 CONFIG_MMC_SANDBOX=y
 CONFIG_SPI_FLASH_SANDBOX=y
 CONFIG_SPI_FLASH_ATMEL=y
diff --git a/test/dm/Makefile b/test/dm/Makefile
index 253051eae969..fa8a472fce26 100644
--- a/test/dm/Makefile
+++ b/test/dm/Makefile
@@ -90,6 +90,7 @@ obj-$(CONFIG_EXTCON) += extcon.o
 ifneq ($(CONFIG_EFI_PARTITION),)
 obj-$(CONFIG_FASTBOOT_FLASH_MMC) += fastboot.o
 endif
+obj-$(CONFIG_FW_LOADER_UCLASS) += fw_loader.o
 obj-$(CONFIG_FIRMWARE) += firmware.o
 obj-$(CONFIG_DM_FPGA) += fpga.o
 obj-$(CONFIG_FWU_MDATA_GPT_BLK) += fwu_mdata.o
diff --git a/test/dm/fw_loader.c b/test/dm/fw_loader.c
new file mode 100644
index 000000000000..a1a6990f095f
--- /dev/null
+++ b/test/dm/fw_loader.c
@@ -0,0 +1,254 @@
+// SPDX-License-Identifier: GPL-2.0+
+
+#include <dm.h>
+#include <dm/device.h>
+#include <dm/lists.h>
+#include <dm/test.h>
+#include <fw_loader.h>
+#include <test/test.h>
+#include <test/ut.h>
+
+/* uuidgen -n @dns --md5 --name test = 45a113ac-c7f2-30b0-90a5-a399ab912716*/
+#define TEST_UUID	"45a113ac-c7f2-30b0-90a5-a399ab912716"
+#define TEST_INVAL_UUID	"300b74d6-cc34-4e68-ba5d-733157f633f7"
+
+static int bind_mmc(struct unit_test_state *uts, const char *mmc)
+{
+	struct udevice *dev;
+	ofnode root, node;
+
+	/* Enable the mmc node for this test */
+	root = oftree_root(oftree_default());
+	node = ofnode_find_subnode(root, mmc);
+	ut_assert(ofnode_valid(node));
+	ut_assertok(lists_bind_fdt(gd->dm_root, node, &dev, NULL, false));
+
+	return 0;
+}
+
+static int fw_loader_get_dev(struct unit_test_state *uts,
+			     const char *name, struct udevice **devp)
+{
+	struct udevice *mdio_dev;
+	ofnode mdio_node, phy_node;
+
+	ut_assertok(uclass_get_device_by_name(UCLASS_MDIO, "mdio-test",
+					      &mdio_dev));
+
+	mdio_node = dev_ofnode(mdio_dev);
+	ut_assert(ofnode_valid(mdio_node));
+
+	phy_node = ofnode_find_subnode(mdio_node, name);
+	ut_assert(ofnode_valid(phy_node));
+
+	return get_fw_loader_from_node(phy_node, devp);
+}
+
+static int dm_test_fs_loader_get(struct unit_test_state *uts)
+{
+	struct udevice *fw_loader_dev = NULL;
+	int ret;
+
+	ut_assertok(bind_mmc(uts, "mmc14"));
+
+	ret = fw_loader_get_dev(uts, "ethernet-phy@1", &fw_loader_dev);
+	ut_asserteq(-ENODEV, ret);
+	ut_assertnull(fw_loader_dev);
+
+	fw_loader_dev = NULL;
+	ret = fw_loader_get_dev(uts, "ethernet-phy@2", &fw_loader_dev);
+	ut_assertok(ret);
+	ut_assertnonnull(fw_loader_dev);
+
+	return 0;
+}
+DM_TEST(dm_test_fs_loader_get, UTF_SCAN_FDT);
+
+static int dm_test_fip_loader_get(struct unit_test_state *uts)
+{
+	struct udevice *fw_loader_dev = NULL;
+	int ret;
+
+	ut_assertok(bind_mmc(uts, "mmc15"));
+
+	ret = fw_loader_get_dev(uts, "ethernet-phy@3", &fw_loader_dev);
+	ut_assertok(ret);
+	ut_assertnonnull(fw_loader_dev);
+
+	return 0;
+}
+DM_TEST(dm_test_fip_loader_get, UTF_SCAN_FDT);
+
+static int dm_test_fs_loader_get_fw_size(struct unit_test_state *uts)
+{
+	struct udevice *fw_loader_dev = NULL;
+	int ret;
+
+	ut_assertok(bind_mmc(uts, "mmc14"));
+
+	ret = fw_loader_get_dev(uts, "ethernet-phy@2", &fw_loader_dev);
+	ut_assertok(ret);
+	ut_assertnonnull(fw_loader_dev);
+
+	ret = request_firmware_size(fw_loader_dev, "firmware.bin");
+	ut_asserteq(15, ret);
+
+	return 0;
+}
+DM_TEST(dm_test_fs_loader_get_fw_size, UTF_SCAN_FDT);
+
+static int dm_test_fip_loader_get_fw_size(struct unit_test_state *uts)
+{
+	struct udevice *fw_loader_dev = NULL;
+	int ret;
+
+	ut_assertok(bind_mmc(uts, "mmc15"));
+
+	ret = fw_loader_get_dev(uts, "ethernet-phy@3", &fw_loader_dev);
+	ut_assertok(ret);
+	ut_assertnonnull(fw_loader_dev);
+
+	ret = request_firmware_size(fw_loader_dev, TEST_UUID);
+	ut_asserteq(5, ret);
+
+	return 0;
+}
+DM_TEST(dm_test_fip_loader_get_fw_size, UTF_SCAN_FDT);
+
+static int dm_test_fs_loader_get_fw_in_buf(struct unit_test_state *uts)
+{
+	struct udevice *fw_loader_dev = NULL;
+	int firmware_size = 15;
+	char *buf;
+	int ret;
+
+	ut_assertok(bind_mmc(uts, "mmc14"));
+
+	ret = fw_loader_get_dev(uts, "ethernet-phy@2", &fw_loader_dev);
+	ut_assertok(ret);
+	ut_assertnonnull(fw_loader_dev);
+
+	ret = request_firmware_size(fw_loader_dev, "firmware.bin");
+	ut_asserteq(firmware_size, ret);
+
+	ret = request_firmware_size(fw_loader_dev, "firmware2.bin");
+	ut_asserteq(-ENOENT, ret);
+
+	buf = calloc(firmware_size, sizeof(*buf));
+	ut_assertnonnull(buf);
+
+	/* Normal read */
+	ret = request_firmware_into_buf(fw_loader_dev, "firmware.bin",
+					buf, firmware_size, 0);
+	ut_asserteq(firmware_size, ret);
+	ut_asserteq_mem("This is a test\n", buf, firmware_size);
+
+	/* Read up to size */
+	memset(buf, 0, firmware_size);
+	ret = request_firmware_into_buf(fw_loader_dev, "firmware.bin",
+					buf, firmware_size - 5, 0);
+	ut_asserteq(firmware_size - 5, ret);
+	ut_asserteq_mem("This is a \0\0\0\0\0", buf, firmware_size);
+
+	/* Read at offset */
+	memset(buf, 0, firmware_size);
+	ret = request_firmware_into_buf(fw_loader_dev, "firmware.bin",
+					buf, firmware_size - 10, 10);
+	ut_asserteq(firmware_size - 10, ret);
+	ut_asserteq_mem("test\n\0\0\0\0\0\0\0\0\0\0", buf, firmware_size);
+
+	/* Read at offset with bigger buffer but firmware ends */
+	memset(buf, 0, firmware_size);
+	ret = request_firmware_into_buf(fw_loader_dev, "firmware.bin",
+					buf, firmware_size, 10);
+	ut_asserteq(firmware_size - 10, ret);
+	ut_asserteq_mem("test\n\0\0\0\0\0\0\0\0\0\0", buf, firmware_size);
+
+	/* Read at offset equal to firmware size */
+	ret = request_firmware_into_buf(fw_loader_dev, "firmware.bin",
+					buf, firmware_size, firmware_size);
+	ut_asserteq(0, ret);
+
+	/* Read at offset beyond firmware size */
+	ret = request_firmware_into_buf(fw_loader_dev, "firmware.bin",
+					buf, firmware_size, firmware_size + 1);
+	ut_asserteq(-EINVAL, ret);
+
+	/* Non existent file */
+	ret = request_firmware_into_buf(fw_loader_dev, "firmware2.bin",
+					buf, firmware_size, 0);
+	ut_asserteq(-ENOENT, ret);
+
+	free(buf);
+	return 0;
+}
+DM_TEST(dm_test_fs_loader_get_fw_in_buf, UTF_SCAN_FDT);
+
+static int dm_test_fip_loader_get_fw_in_buf(struct unit_test_state *uts)
+{
+	struct udevice *fw_loader_dev = NULL;
+	int firmware_size = 5;
+	char *buf;
+	int ret;
+
+	ut_assertok(bind_mmc(uts, "mmc15"));
+
+	ret = fw_loader_get_dev(uts, "ethernet-phy@3", &fw_loader_dev);
+	ut_assertok(ret);
+	ut_assertnonnull(fw_loader_dev);
+
+	ret = request_firmware_size(fw_loader_dev, TEST_UUID);
+	ut_asserteq(firmware_size, ret);
+
+	ret = request_firmware_size(fw_loader_dev, TEST_INVAL_UUID);
+	ut_asserteq(-ENOENT, ret);
+
+	buf = calloc(firmware_size, sizeof(*buf));
+	ut_assertnonnull(buf);
+
+	/* Normal read */
+	ret = request_firmware_into_buf(fw_loader_dev, TEST_UUID,
+					buf, firmware_size, 0);
+	ut_asserteq(firmware_size, ret);
+	ut_asserteq_mem("test\n", buf, firmware_size);
+
+	/* Read up to size */
+	memset(buf, 0, firmware_size);
+	ret = request_firmware_into_buf(fw_loader_dev, TEST_UUID,
+					buf, firmware_size - 1, 0);
+	ut_asserteq(firmware_size - 1, ret);
+	ut_asserteq_mem("test\0", buf, firmware_size);
+
+	/* Read at offset */
+	memset(buf, 0, firmware_size);
+	ret = request_firmware_into_buf(fw_loader_dev, TEST_UUID,
+					buf, firmware_size - 2, 2);
+	ut_asserteq(firmware_size - 2, ret);
+	ut_asserteq_mem("st\n\0\0", buf, firmware_size);
+
+	/* Read at offset with bigger buffer but firmware ends */
+	memset(buf, 0, firmware_size);
+	ret = request_firmware_into_buf(fw_loader_dev, TEST_UUID,
+					buf, firmware_size, 2);
+	ut_asserteq(firmware_size - 2, ret);
+	ut_asserteq_mem("st\n\0\0", buf, firmware_size);
+
+	/* Read at offset equal to firmware size */
+	ret = request_firmware_into_buf(fw_loader_dev, TEST_UUID,
+					buf, firmware_size, firmware_size);
+	ut_asserteq(0, ret);
+
+	/* Read at offset beyond firmware size */
+	ret = request_firmware_into_buf(fw_loader_dev, TEST_UUID,
+					buf, firmware_size, firmware_size + 1);
+	ut_asserteq(-EINVAL, ret);
+
+	/* Non existent file */
+	ret = request_firmware_into_buf(fw_loader_dev, TEST_INVAL_UUID,
+					buf, firmware_size, 0);
+	ut_asserteq(-ENOENT, ret);
+
+	free(buf);
+	return 0;
+}
+DM_TEST(dm_test_fip_loader_get_fw_in_buf, UTF_SCAN_FDT);
diff --git a/test/py/tests/test_ut.py b/test/py/tests/test_ut.py
index 1eb66705f4a3..7c9a3f917d8d 100644
--- a/test/py/tests/test_ut.py
+++ b/test/py/tests/test_ut.py
@@ -15,6 +15,7 @@ import os.path
 import re
 import filelock
 import pytest
+import uuid
 
 import utils
 # pylint: disable=E0611
@@ -562,6 +563,61 @@ def test_ut_dm_init(ubman):
     with open(fn, 'wb') as fh:
         fh.write(data)
 
+def setup_fw_loader_fs_image(ubman):
+    """Create a 2MB disk image with a dummy firmware on it"""
+    mmc_dev = 14
+    fname, mnt = fs_helper.setup_image(ubman, mmc_dev, 0xc, img_size=2)
+
+    fw = os.path.join(mnt, 'firmware.bin')
+    data = b'This is a test\n'
+    with open(fw, 'wb') as fh:
+        fh.write(data)
+
+    fsfile = 'vfat1M.img'
+    utils.run_and_log(ubman, f'fallocate -l 1M {fsfile}')
+    utils.run_and_log(ubman, f'mkfs.vfat {fsfile}')
+    utils.run_and_log(ubman, ['sh', '-c', f'mcopy -i {fsfile} {mnt}/* ::/'])
+    copy_partition(ubman, fsfile, fname)
+    utils.run_and_log(ubman, f'rm -rf {mnt}')
+    utils.run_and_log(ubman, f'rm -f {fsfile}')
+
+
+def setup_fw_loader_fip_image(ubman):
+    """Create a 2MB disk image with a FIP blob on it"""
+    mmc_dev = 15
+    fname, mnt = fs_helper.setup_image(ubman, mmc_dev, 0x83, img_size=2)
+
+    fw_name = 'test'
+    data = b'test\n'
+
+    fip_toc_header_size = struct.calcsize('<IIQ')
+    fip_toc_entry_uuid = uuid.uuid3(uuid.NAMESPACE_DNS, fw_name)
+    fip_toc_entry_size = len(fip_toc_entry_uuid.bytes) + struct.calcsize('<QQQ')
+
+    fipfile = 'test.fip'
+    with open(fipfile, 'wb') as fh:
+        # TOC Header: name, serial, flags
+        fh.write(struct.pack('<IIQ', 0xaa640001, 0x12345678, 0))
+
+        # TOC Entry: UUID, offset, size, flags
+        fh.write(fip_toc_entry_uuid.bytes +
+            struct.pack('<QQQ',
+                fip_toc_header_size + 2 * fip_toc_entry_size,
+                len(data), 0))
+
+        # TOC Entry End Marker: Zero UUID + offset set to size of entire FIP
+        # Assume alignment as 1
+        fh.write(uuid.UUID(int=0).bytes +
+            struct.pack('<QQQ',
+                fip_toc_header_size + 2 * fip_toc_entry_size + len(data),
+                0, 0))
+
+        # Append data
+        fh.write(data)
+
+    copy_partition(ubman, fipfile, fname)
+    utils.run_and_log(ubman, f'rm -rf {mnt}')
+    utils.run_and_log(ubman, f'rm -f {fipfile}')
 
 def setup_efi_image(ubman):
     """Create a 20MB disk image with an EFI app on it"""
@@ -637,6 +693,8 @@ def setup_bootstd_images(ubman):
     setup_cedit_file(ubman)
     setup_cros_image(ubman)
     setup_android_image(ubman)
+    setup_fw_loader_fs_image(ubman)
+    setup_fw_loader_fip_image(ubman)
     setup_efi_image(ubman)
     setup_rauc_image(ubman, 10)
     setup_rauc_image(ubman, 13, ('boot_a', 'root_a', 'boot_b', 'root_b'))
-- 
2.55.0

