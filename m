Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA6C606A323
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 10:28:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BuWLVvC0;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=FL0EUIgL
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0284A40AAE;
	Wed,  2 Dec 2026 10:28:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Lu5JPUm3DAiN; Wed,  2 Dec 2026 10:28:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 61260407C4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796207301;
	b=SVXLKRtNGl7TCx42mbP9Dk9MfpnNYcqiqU7J4vQcx257XkZOLtRmt/e+XnyJq428WSh9
	 qtwguLwCgmygMnWzvPo3+L7iRQLWO4nV1qAwy8BKxEB1AEzzdsR1SeZbnVKlQv1DPlt0x
	 xHW2mH6JzOVmEfHeuRWUOh9FkCdywc0YIjchkcmDj0gbxg8EX4GhWrf5U3RFImla3jZfk
	 xlpQETSKeWaq7hcYnGPHLOT5b84BX6FP3wceg8iiYE1W2UpLlX8NLbDNzvtd6RlTtbjiH
	 tFbcqYCuIKvoeJZ4yHHAcldMXA3UT/5Mobcv6wbk5UWN0SDcON4ahcIxDJ7Req+KM5Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796207301;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=LdMVktRqQ+G1lUImiErS59B2EoeiL3V2psUL7JeXibo=;
	b=gUbIZvQ6ZKVx7vT3/R5wUsCG6oO+jHBQfj8+MG7KXcLyS2m+7c2W1lXzGyCFj6ilaeCb
	 5WQRMv1fmekdYd2c+g12cFSTaAfT8dDZOXikI+AJVvD8lxIf2uHSPsrkD1H+G/eS2EEIF
	 qEiOkIaIglm8II2RsTvgWVVmUFLU5ylxPMFkLYy0A4rx+1AppurIDGAXr5V+x2S2e8QmU
	 zZxfprPN0unWcnWdwgk5PmnVFRSUMtlA7d9oNXqXjQU/v2+yDidGU2kR0798ReNnmI4fZ
	 jE31mpOzqRi0HLFr9EOHfqbnOEw+YpvhIS4p+fRkYy7jkcw/A4njk0tBqKZF81ARl8g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=FL0EUIgL;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796207301;
	bh=LdMVktRqQ+G1lUImiErS59B2EoeiL3V2psUL7JeXibo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BuWLVvC0CyOmOKVYc4ZIp5sST3vKd8Z8+kmdTGvwOzkf39YaPxcLm+VpelH86xpbn
	 so71hdU6ud22tFR1HnG6KDXMWjqzEw75TcBHRmWKQiGJEoiaay3uUQ9evQz8A/rR2M
	 OnUmd3zn5ajdE8pZMDLk8py51AYvOlPA3tjILJixhPC5dbJstpot8TO5BnxzwBLEov
	 NalptmXRvdOotYFjnYCA+w+lFcwA3gRdff4DNMUR4VcvhYKfqt2WkOdPvHkN3Q+UIw
	 Cu23WDhNq3Qhgib9tXYG0HVsS5nSSTEhAE8rPmzInHu1GNWo6+tUCA8weEJuBH1wE1
	 no8yPx0BDjCPQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 61260407C4;
	Wed,  2 Dec 2026 10:28:21 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 745D0325
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:28:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5698D409E8
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:28:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W3zHnwRPYmsm for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 10:28:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2BB1F40963
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=FL0EUIgL
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com
 [IPv6:2a00:1450:4864:20::335])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2BB1F40963
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:28:06 +0000 (UTC)
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bb72b44a97so111443425e9.0
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 02:28:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796207285; x=1796812085;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LdMVktRqQ+G1lUImiErS59B2EoeiL3V2psUL7JeXibo=;
 b=FL0EUIgLErL+B1KCS/qE+Pumr56n8zOJZMY6VnK6WSTDlw4YkpcOn/1eKD+cNVW0hB
 Hqhg3HKwfJ8Bl1ngNDymd0M+49WWUtOx0puj4VIVFzca1t2PWSGHlTooEUiiPQlAG8Od
 GSD7CQqLhRoiAtlO5J5MYo6WcVatG3ljLRl/U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796207285; x=1796812085;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=LdMVktRqQ+G1lUImiErS59B2EoeiL3V2psUL7JeXibo=;
 b=w7MQQU0JFjs5mQErGQALLWDYZMaDRigUC2GHaiT6bGbXS4SpVIpdxelo86A2L52ELs
 XbJub315yoF8BM43tjiOi580PkwdQztRH2Yfmw2rUWeDjTgm1u9fi3191UEyK7of1zd7
 H1bcI3BQlAErNSNGzyUtOeXyOMGVnNkRb/+Y1+/bjqBWLFJQKRlbS5nVYPnA5KyKoDri
 E4XHXfsV7ylBgn4oHaztsy9Ci1qvwnjyGnfkWuo6IrUDCBXbYkeEvfbl1SpN4o+JA2R6
 zciOup8t8DQgd10Heb/8x45YLS57IXsLgAB+TjyiQqstw/9No++9FD+lb76Ews6L8aJN
 muwA==
X-Gm-Message-State: APuU4Z/G6AHJ5To0Qj8UACvIXbGW/96acd0O93LwyEB454h1Cl6TvIIG
 0oj9omYtC4D63SumEdFM9FbWKF80PfWMtpGSTXofcJfiEOwPeVEuavVxTEGQvhno5HOhsxTNzt4
 Y2XOy
X-Gm-Gg: AZFdTZeTt3CRHdeF3tUhRSeX0vkHUCxqSHD7dRj63SOwc+axYGkfD/oPE1Fld7WGOEb
 iOI4Rdwcpp/UEYTvu2kT/2B+gwrYp7taNF6s3DgUxQ7ssK8KztWZYxRyhkIgOzykMXFqYD3sQF8
 QpXQuNLUD7bkw40lGBsQ/o2/kXsFuuB3p7zuu5rHObE9canYISMUDas6YtrMSe+Y4dZp6bTnsQU
 lREIMKgfNv6VNnPlXaMNqGsUagJj9qUc1mTuPDnGin7wBaVF5NDdK5ClFoM2mbsr8SE6Oo9UN0s
 MdweST6jxYebu/c50k6kWbfcMesiJyYI3G/XJrEtPUVrYGmJu5It5DGHwbJEtCnMDwvSu7PjCxQ
 9bqfKIioSIH7nvPI9njP56vjyAfUCnrkIL4MgqDYVA6TJKADYxJY2JpXo25b9GWbmIPGTM5kmM4
 ms2g2IVyJv+comygSTmN7PZ7H1bCG9U/U8v6DkEQTxeR/GTHdd7kq1beb5Zbgfm0yfQEmpQHd1Y
 mSrc7BGwyzctCpkKd60tZQBZAp1gQzWqBuyuAWzQwQQR3CBq/MxTLS289gR8Koz+/C1yRprEnHJ
 FtTpGmkVxZaLDhneUde+t/8GXpkGYMCj2NsxRUfsz26TWo+OgPjm5BvXcF7m2rdHGute+cuWilv
 UuR0YFTe79GebBodrkYqR
X-Received: by 2002:a05:600c:c8c:b0:4b7:6942:39bd with SMTP id
 5b1f17b1804b1-4bb88820e06mr795964155e9.26.1796207284996; 
 Wed, 02 Dec 2026 02:28:04 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbbaeb1e4csm366823865e9.13.2026.12.02.02.28.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 02:28:04 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: Heiko Schocher <hs@nabladev.com>, linux-amarula@amarulasolutions.com,
 Peng Fan <peng.fan@nxp.com>, simon.holesch@bshg.com,
 Marek Vasut <marek.vasut+renesas@mailbox.org>, Valeriy.Yatsenko@bshg.com,
 Leonhard Hesse <leonhard.hesse@bshg.com>, michael@amarulasolutions.com,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Fabio Estevam <festevam@gmail.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v3 25/26] imx8mn_bsh_smm_s2/pro: enable simple frame-buffer
Date: Wed,  2 Dec 2026 11:26:36 +0100
Message-ID: <20261202102716.572884-26-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202102716.572884-1-dario.binacchi@amarulasolutions.com>
References: <20261202102716.572884-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Co-developed-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

(no changes since v1)

 configs/imx8mn_bsh_smm_s2_defconfig    | 3 +++
 configs/imx8mn_bsh_smm_s2pro_defconfig | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/configs/imx8mn_bsh_smm_s2_defconfig b/configs/imx8mn_bsh_smm_s2_defconfig
index f63948806ed0..fd463981d91f 100644
--- a/configs/imx8mn_bsh_smm_s2_defconfig
+++ b/configs/imx8mn_bsh_smm_s2_defconfig
@@ -28,7 +28,9 @@ CONFIG_FIT=y
 CONFIG_FIT_EXTERNAL_OFFSET=0x3000
 CONFIG_SPL_LOAD_FIT=y
 CONFIG_DISTRO_DEFAULTS=y
+CONFIG_OF_BOARD_SETUP=y
 CONFIG_OF_SYSTEM_SETUP=y
+CONFIG_FDT_SIMPLEFB=y
 CONFIG_DEFAULT_FDT_FILE="freescale/imx8mn-bsh-smm-s2.dtb"
 CONFIG_SYS_CBSIZE=2048
 CONFIG_SYS_PBSIZE=2067
@@ -122,6 +124,7 @@ CONFIG_VIDEO=y
 CONFIG_VIDEO_LCD_SYNAPTICS_R63353=y
 CONFIG_VIDEO_BRIDGE_SAMSUNG_DSIM=y
 CONFIG_VIDEO_MXS=y
+CONFIG_VIDEO_DT_SIMPLEFB=y
 CONFIG_BMP_16BPP=y
 CONFIG_BMP_24BPP=y
 CONFIG_BMP_32BPP=y
diff --git a/configs/imx8mn_bsh_smm_s2pro_defconfig b/configs/imx8mn_bsh_smm_s2pro_defconfig
index 713121eda886..304e8dd0266b 100644
--- a/configs/imx8mn_bsh_smm_s2pro_defconfig
+++ b/configs/imx8mn_bsh_smm_s2pro_defconfig
@@ -29,7 +29,9 @@ CONFIG_FIT=y
 CONFIG_FIT_EXTERNAL_OFFSET=0x3000
 CONFIG_SPL_LOAD_FIT=y
 CONFIG_DISTRO_DEFAULTS=y
+CONFIG_OF_BOARD_SETUP=y
 CONFIG_OF_SYSTEM_SETUP=y
+CONFIG_FDT_SIMPLEFB=y
 CONFIG_DEFAULT_FDT_FILE="freescale/imx8mn-bsh-smm-s2pro.dtb"
 CONFIG_SYS_CBSIZE=2048
 CONFIG_SYS_PBSIZE=2067
@@ -111,6 +113,7 @@ CONFIG_VIDEO=y
 CONFIG_VIDEO_LCD_SYNAPTICS_R63353=y
 CONFIG_VIDEO_BRIDGE_SAMSUNG_DSIM=y
 CONFIG_VIDEO_MXS=y
+CONFIG_VIDEO_DT_SIMPLEFB=y
 CONFIG_BMP_16BPP=y
 CONFIG_BMP_24BPP=y
 CONFIG_BMP_32BPP=y
-- 
2.43.0

