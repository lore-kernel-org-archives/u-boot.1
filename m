Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0A51606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 17:10:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zA7z7kyZ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J1B3Qro8
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8AED440765;
	Mon,  7 Dec 2026 17:10:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KAwvIQWtlvDw; Mon,  7 Dec 2026 17:10:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8F53140735
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796663445;
	b=CsQeQAn+5tSj2KGi47IUs9pNVb92IqU5kI098KTF3LfcuP6TsooTz8I14P5vQfAwFxhr
	 +lu/AVQCzvUTDPio+Rr79gMtzey/F4ssGNodJmlziiO+jsR+d+DqADBdFIsFmq9zxy9eG
	 aErLiY/f4rL6W6bb/yLKDk7ELwgWk0y0J0HXJOKXeUh6Xt0pRys5ZQ2vqYyeRoI2/7YuI
	 ty+4SnyxWw2ynwF8mHOw5k8lsNpn3nEOQLcCujoS7MZfsV68QiydHqKFxhQ4EsTnX8dBP
	 toWm4IfJKnL0kERon4m4DoOMbXm0X4ePJhXDZsuZi1P4VJpDZ8ikI31WdunsZfr+xyA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796663445;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=hluJhgmmpZGlVidW6M33zDkDHFNk7hLNwgRtkCguyjc=;
	b=UfENEa071Z5KRW1KCSPWk/TOWDMVZrgqq+lrqvT6o7tnQa3wCJOy7Fs5Na9BlebFGG2M
	 TQPI7BXRl28hQmftVg4Ynbn9L1Sxm5pJxb3Fe9iiLYYnEv8yfk5eMl9DNFn8EDko0kAq6
	 Qr3F28ILKp8FwRrn9H4448JBV43ttp4v4uis5MJynF59hf9upLmY6kWZj2EIf/1UV6juf
	 frUsSpkYLekM/By9sLzRWfRczu7Ngp7IFgchiOUvcRDH6WjMfF1GMlOJnYuiQ8NjrbTVA
	 GHPq1wdN/zI1w8Jn1pH2No614g4+PudZ+12WJHLug1CP6LMFt7Bo+xpXOFq0cF6q2AQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796663445;
	bh=hluJhgmmpZGlVidW6M33zDkDHFNk7hLNwgRtkCguyjc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zA7z7kyZoZce0AtPI4FnQmM7xuMdFFa42w7xvf6Xxb40yS8cP6TgW+LJ338I2XfMC
	 +5lz4ClRv7ArXkyachc4Xz0DAbVgUhffDm/ART/dzrLMnun7mgkJHTKgrVUvTqw1pm
	 CVCekOFO4ZvJEvRUcJxf2djXI/bSBkYUic18gpg6oMZ58POj5PoXornGAGpirm9M6O
	 kQyCCTiNVhFY5ew/0ES0J6Njc1WULkfHftD5djeKkhlFxsaILxeXHyuZ1rhxVLtL3R
	 wtDZ431ebXeFMbUQqhILKk8//bZdHd02QIckfSSmnHN7Oz3qnPdAlGl13pJN3FRSs+
	 0M/VeRzDh7XSQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8F53140735;
	Mon,  7 Dec 2026 17:10:45 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 59216158
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 17:10:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3F3E8400C1
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 17:10:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dsxSD1cd9Yiq for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 17:10:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5C60F40085
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=mehmet.fide@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=J1B3Qro8
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5C60F40085
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 17:10:38 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bb70074ab2so28391725e9.0
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 09:10:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796663437; x=1797268237;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hluJhgmmpZGlVidW6M33zDkDHFNk7hLNwgRtkCguyjc=;
 b=J1B3Qro86WMYrJg0DaRRUDQlLTMtQMmQyWlQ8uzaghFeL0YSsiTgHMntc85LSqIdDZ
 XIhLdYhLaBhzNPaguQJyWz+fZqx2XRru9kYPEyLpLy9GWIgJOhkvPnCj/40cvtoa0p0D
 Eo5qwX+FpoTQozBnp1lrVo41IJ69KL6e0J7iMcx2KDFhj1mhoFSogoFkFdqi5N5IA89p
 iDnCk5a09pCUrz08+kdp4dd/z3tBvr0HDzSl9RnT4FKTT+QP98iYX8h8uVlZfTzIAds5
 NZfAEOuF7b2UnfxsEBftjUbS9zAdq3UYqLa4GrlTdI5ItdSRm7leAWEJ3tbTe6H5CZvN
 J1aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796663437; x=1797268237;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=hluJhgmmpZGlVidW6M33zDkDHFNk7hLNwgRtkCguyjc=;
 b=isQDnkRgO76a0zGwlR0DSfz1NfRfTtGJsWSmkocnbznj+QOQ46uXeBiXUyWMg+9yV8
 iO2jywFB215o6LRRAQQ8Xe75Ra8K/dUsIPMGppif0SIfohfzjTQHFV/UoemLbNH4jOt1
 dJ5hmyMpKaS1r79rZ+OqmzdD+B0HWHtSTGcu+BTg03qrwwWMW20JAaBecIDPzJW1CPl0
 QfoHiozr7da0wXdXndOqj9brdaAxdbh+XLLoSZeHQBctLOkmoY2cklMViSRTVKDbNItY
 FVTOdt+xqkenrspsT5TqOR4YFQG+rnef3HPNZHaIhej4YVQlKK1WlTcX4NYdl4EII39U
 mDSw==
X-Forwarded-Encrypted: i=1;
 AL+hErGJoCzEVFhQ69NnPBLk3+hG4Lh/LYv9yLX4cEuoUuwgKdSdKqh17I7PE9LI2hM0JqkD/r09XHc=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+AMdLbEKY1bCjDjQEsEK89/StFa1id0d5FdN1ofKBYlO1ogr/z
 r8WtHF/WVQT23jTPzvZG95SkI2EKUvbsZv/qdo0MS3rzdVDwkXUCIQQv
X-Gm-Gg: AZFdTZe43PoKDPc7QbdVf+foFVJKTfi/d2EnhQOFxZUWCJSqzmx2yfH+u27ULg6K27d
 WyBP1jk8bwIROrws9ZTWNqkCnCw3nNEzSKNZzNoCR3sYM0rBaHmdt73L7KNbDAiyJAn7k5LxnpO
 q7L0p3ImFOgLTpPuDcOsuX4zIWTSfApqTS0nf9QOGoQutomCsQ7V22OIwYoBy0f+uVHw02ZS+6J
 VK9m8Oc6fRE6RV6nwhoP2cXBBv+NWYIVYD4mGWyaJjWRsTIl2ayuGTH8t2uvXkH9+AJ0y/ua/fA
 zC5NTExfPExHVkDrpDkCgTKYA1n9o6rFIxI8gbJS0jMbX8ofulMRYpgyL4hhs1VlTKVgcbA7pVi
 6CfpC3t1QZsweRy+HbDrUZupqzQzy0R5xC/XpOPW2Fqf/mfk7aFYA3WOf4bw7MbiFVV0c4zizFd
 tt/728pTMC0UWeZ2Fjml1AqtGmSHTlxibYLiryKXF1ZnlHTTfi7qBNx3LhhQU6xuRalcEpvHnMs
 rCA00ykGO5KGJrhJPsuxBlpABDeiMSMT39a5zge+peu8tLz6OMlYuVXL5MclbYq8CxwcvxSoza3
 asFxYQLjAiUFf7fM9Xyx
X-Received: by 2002:a05:600c:4505:b0:4b7:6a8b:9df2 with SMTP id
 5b1f17b1804b1-4bbeb8e0e7dmr236665585e9.25.1796663436152; 
 Mon, 07 Dec 2026 09:10:36 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06aac323sm4642815e9.0.2026.12.07.09.10.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 09:10:35 -0800 (PST)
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
Subject: [PATCH v3 5/9] colibri_vf: use the VF610 clock driver
Date: Mon,  7 Dec 2026 18:10:25 +0100
Message-ID: <20261207171029.3605814-6-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207171029.3605814-1-mehmet.fide@gmail.com>
References: <20261207171029.3605814-1-mehmet.fide@gmail.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

Enable the clock driver, also before relocation, where the console asks
it for its rate, and give the early malloc area room for the clock tree.

Drop the 50 MHz NFC rate of the device tree, the VF61 one, so that the
board code keeps setting it per module. The other assigned clocks now
apply as in Linux, which moves the FEC timestamp clock to the 50 MHz
ENET clock.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
Reviewed-by: Peng Fan <peng.fan@nxp.com>
---
 arch/arm/dts/vf610-colibri-eval-v3-u-boot.dtsi | 13 +++++++++++++
 configs/colibri_vf_defconfig                   |  2 ++
 2 files changed, 15 insertions(+)

diff --git a/arch/arm/dts/vf610-colibri-eval-v3-u-boot.dtsi b/arch/arm/dts/vf610-colibri-eval-v3-u-boot.dtsi
index a4dabc69428..4413ca6b06f 100644
--- a/arch/arm/dts/vf610-colibri-eval-v3-u-boot.dtsi
+++ b/arch/arm/dts/vf610-colibri-eval-v3-u-boot.dtsi
@@ -19,10 +19,23 @@
 	bootph-all;
 };
 
+&clks {
+	bootph-all;
+};
+
 &dcu0 {
 	bootph-all;
 };
 
+/*
+ * The same device tree runs the VF50 and the VF61, whose NAND controllers
+ * take different clock rates; the board code sets the one of the module.
+ */
+&nfc {
+	/delete-property/ assigned-clocks;
+	/delete-property/ assigned-clock-rates;
+};
+
 &iomuxc {
 	pinctrl-names = "default";
 	pinctrl-0 = <&pinctrl_ddr>;
diff --git a/configs/colibri_vf_defconfig b/configs/colibri_vf_defconfig
index fcff654e4e1..0a3977673be 100644
--- a/configs/colibri_vf_defconfig
+++ b/configs/colibri_vf_defconfig
@@ -4,6 +4,7 @@ CONFIG_SYS_THUMB_BUILD=y
 CONFIG_ARCH_VF610=y
 CONFIG_TEXT_BASE=0x87800000
 CONFIG_SYS_MALLOC_LEN=0x0220000
+CONFIG_SYS_MALLOC_F_LEN=0x10000
 CONFIG_NR_DRAM_BANKS=1
 CONFIG_ENV_SIZE=0x20000
 CONFIG_ENV_OFFSET=0x180000
@@ -69,6 +70,7 @@ CONFIG_NETMASK="255.255.255.0"
 CONFIG_USE_SERVERIP=y
 CONFIG_SERVERIP="192.168.10.1"
 CONFIG_NET_RANDOM_ETHADDR=y
+CONFIG_CLK_VF610=y
 CONFIG_DFU_NAND=y
 CONFIG_SYS_DFU_DATA_BUF_SIZE=0x100000
 CONFIG_VYBRID_GPIO=y
-- 
2.56.0

