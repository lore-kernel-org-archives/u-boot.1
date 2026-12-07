Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F4A5606A690
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 15:14:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=lIYYnwdV;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=oJif/Hw2
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7909D406DD;
	Mon,  7 Dec 2026 15:14:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fTfNgkXUZ9me; Mon,  7 Dec 2026 15:14:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1AD99406CD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796656444;
	b=iG7MYs1lyKkghHFzuZJttdXoZcvRbhr2+/aaRP/XJdI70fZnymQz/UryGpW43DQ8TbN3
	 ILvqlYqh2gs3KcYpO+vGyPgxl01XcGTzZ16QD/Wbsa5+QKbV+NKTyGjWV7m4BmcEQRQU4
	 rAh6Gkxd8PoXHLtruiOy9isGCifGL/qKPgWepkvjVqdkpwTfs9Ut/6uXJ9vEL2uevV07m
	 YCf0j37yvI1sWKqNNoGh0IxgJmA/X6b/BWGXlxmrbig9AwofXWathIObuWBpNVwUODVYV
	 o5Bbb5xuaWJF4DYvJUTvY0R6JaqW0gEdxLDudhVheD7zT5PdkzhqHCfIL7nRMKdxrSg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796656444;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=+oMgUpMOPuXBrxcjdOFKqluCR1UjVDKeKNlf9K/Ko0k=;
	b=XGn8174Bvcmrb5d5/nTIWr2iL6Y8lHiqzNlCb1OjZj/XVWpK+RLSmbE0KHIEv2SZAq7j
	 FNOmphxGF16Bs8P70+DD/p7Txav5e7bIEOet3zyT9GKOhQqm2bAQnfnkTj+CYsl9MdzgH
	 GdA8vRHFgw7q5cOeGeP0VlkokRRTJqErXGHwIogcGvlW4b9eZkuhmWQZtBCaliN36l28o
	 uOYbFd3Ax0Uhz+U3kOD8HbQl/X/dhfX8y8lk9m9nw0NlCEXYYhfCVkxU7ZXla34vSz7YN
	 mJsxkwj2Rg3Bf+JcsGbwjNUk/zH0yiJQLbHOOiU7jxg9FXgklpqvebfRqQQCZEOw/Xg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b="oJif/Hw2";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796656444;
	bh=+oMgUpMOPuXBrxcjdOFKqluCR1UjVDKeKNlf9K/Ko0k=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=lIYYnwdV1epMQkLLyBNeHGN7ZZGJQuC60Ysw7nnoZBo2LSowt1hOsHT80cGLBhoYM
	 tQ3Elxysp4X0XdvenxdbLbhS8Va675DCwVNEzJczK0fX1fpUlRy6WsaE9gvwN7xHMa
	 dC02JI6PmF2zHiG5GHkMhl4o3Wpz+fPYuZ3gVd2yrEJLBxVEKe8b0yobZkETT6iAc1
	 bV4AX61UDghDDJfIqmGkc3K/vvXYXk98ij12rP4LbqheDoMazAcPJPMYbmu6PV5Aaw
	 LRl7+TDgiZXRc2AHeZ77KHhXsN7Sfmr8KmyemPRDfZHNMLHlkHNsiUYIDry4xajkpf
	 hFiKDV8u0hrRg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1AD99406CD;
	Mon,  7 Dec 2026 15:14:04 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id CCCB4E0
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 15:14:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id CA648406CD
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 15:14:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6Fi9Wg7dKrnd for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 15:14:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 019ED406BD
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:4b7e:0:8::81"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2001:4b7e:0:8::81;
 helo=mail11.truemail.it; envelope-from=francesco@dolcini.it;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256
 header.s=default header.b=oJif/Hw2
Received: from mail11.truemail.it (mail11.truemail.it [IPv6:2001:4b7e:0:8::81])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 019ED406BD
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 15:13:57 +0000 (UTC)
Received: from francesco-nb.. (xcpe-178-82-167-143.dyn.res.sunrise.net
 [178.82.167.143])
 by mail11.truemail.it (Postfix) with ESMTPA id 775F61F8D0;
 Mon,  7 Dec 2026 16:13:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
 s=default; t=1796656433;
 bh=+oMgUpMOPuXBrxcjdOFKqluCR1UjVDKeKNlf9K/Ko0k=; h=From:To:Subject;
 b=oJif/Hw2fz31F9mq561LHGCQ5O/J5WcKhj3R2XqYQNiovT/7LUaWqVrLJcCdcX0ww
 gsEQ4n0ImwFK5bSJmAP9n4RRWY2bzPY2Y+JUlamPt2+8i+QGRq+vufKKflhU0ja+Cw
 Zr+hBJzqECmMBN/9N2BdSVWyfnB+T/DMu+H9LIJN/D5CC9jyjMNRcv34Qa0vA07JyE
 8b9Sc2vq4ibobAoDMzy9Dz21Dx8M/HgNOQf6V4W6XL8xuf//WwGHz3L1MfS8yZ0UtU
 FfOKauk8b3QEYLEKXucynD28HX2B/bBv+qGOjBgwYSMiNpgiwIMLGYO9KiUBi8b774
 fVxDDF3VdRIEA==
From: Francesco Dolcini <francesco@dolcini.it>
To: Francesco Dolcini <francesco.dolcini@toradex.com>,
 Stefano Babic <sbabic@nabladev.com>, Fabio Estevam <festevam@gmail.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, Tom Rini <trini@konsulko.com>
Cc: linux-bsp@toradex.com,
	u-boot@lists.u-boot-project.org
Subject: [PATCH v1] board: toradex: Add linux-bsp@toradex.com to MAINTAINERS
 file
Date: Mon,  7 Dec 2026 16:13:40 +0100
Message-ID: <20261207151342.327508-1-francesco@dolcini.it>
X-Mailer: git-send-email 2.47.3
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Francesco Dolcini <francesco.dolcini@toradex.com>

Add linux-bsp@toradex.com to all the Toradex boards MAINTAINERS file.

Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
 board/toradex/apalis-imx8/MAINTAINERS     | 1 +
 board/toradex/apalis-tk1/MAINTAINERS      | 1 +
 board/toradex/apalis_imx6/MAINTAINERS     | 1 +
 board/toradex/apalis_t30/MAINTAINERS      | 1 +
 board/toradex/aquila-am69/MAINTAINERS     | 1 +
 board/toradex/aquila-imx95/MAINTAINERS    | 1 +
 board/toradex/colibri-imx6ull/MAINTAINERS | 1 +
 board/toradex/colibri-imx8x/MAINTAINERS   | 1 +
 board/toradex/colibri_imx6/MAINTAINERS    | 1 +
 board/toradex/colibri_imx7/MAINTAINERS    | 1 +
 board/toradex/colibri_t20/MAINTAINERS     | 1 +
 board/toradex/colibri_t30/MAINTAINERS     | 1 +
 board/toradex/colibri_vf/MAINTAINERS      | 1 +
 board/toradex/osm-imx95/MAINTAINERS       | 1 +
 board/toradex/smarc-imx8mp/MAINTAINERS    | 1 +
 board/toradex/smarc-imx95/MAINTAINERS     | 1 +
 board/toradex/verdin-am62/MAINTAINERS     | 1 +
 board/toradex/verdin-am62p/MAINTAINERS    | 1 +
 board/toradex/verdin-imx8mm/MAINTAINERS   | 1 +
 board/toradex/verdin-imx8mp/MAINTAINERS   | 1 +
 board/toradex/verdin-imx95/MAINTAINERS    | 1 +
 21 files changed, 21 insertions(+)

diff --git a/board/toradex/apalis-imx8/MAINTAINERS b/board/toradex/apalis-imx8/MAINTAINERS
index 761034a516aa..f728fe9d8cc1 100644
--- a/board/toradex/apalis-imx8/MAINTAINERS
+++ b/board/toradex/apalis-imx8/MAINTAINERS
@@ -1,5 +1,6 @@
 Apalis iMX8
 M:	Francesco Dolcini <francesco.dolcini@toradex.com>
+L:	linux-bsp@toradex.com
 W:	http://developer.toradex.com/software/linux/linux-software
 S:	Maintained
 F:	arch/arm/dts/fsl-imx8qm-apalis.dts
diff --git a/board/toradex/apalis-tk1/MAINTAINERS b/board/toradex/apalis-tk1/MAINTAINERS
index 6ac3df370e7a..75c97a28db54 100644
--- a/board/toradex/apalis-tk1/MAINTAINERS
+++ b/board/toradex/apalis-tk1/MAINTAINERS
@@ -1,5 +1,6 @@
 Apalis TK1
 M:	Francesco Dolcini <francesco.dolcini@toradex.com>
+L:	linux-bsp@toradex.com
 S:	Maintained
 F:	board/toradex/apalis-tk1/
 F:	board/toradex/common/
diff --git a/board/toradex/apalis_imx6/MAINTAINERS b/board/toradex/apalis_imx6/MAINTAINERS
index d84527c06783..25a750fae168 100644
--- a/board/toradex/apalis_imx6/MAINTAINERS
+++ b/board/toradex/apalis_imx6/MAINTAINERS
@@ -1,5 +1,6 @@
 Apalis iMX6
 M:	Francesco Dolcini <francesco.dolcini@toradex.com>
+L:	linux-bsp@toradex.com
 W:	http://developer.toradex.com/software/linux/linux-software
 W:      https://www.toradex.com/community
 S:	Maintained
diff --git a/board/toradex/apalis_t30/MAINTAINERS b/board/toradex/apalis_t30/MAINTAINERS
index a5db24f0036b..813bbc2d651b 100644
--- a/board/toradex/apalis_t30/MAINTAINERS
+++ b/board/toradex/apalis_t30/MAINTAINERS
@@ -1,5 +1,6 @@
 Apalis T30
 M:	Francesco Dolcini <francesco.dolcini@toradex.com>
+L:	linux-bsp@toradex.com
 S:	Maintained
 F:	board/toradex/apalis_t30/
 F:	board/toradex/common/
diff --git a/board/toradex/aquila-am69/MAINTAINERS b/board/toradex/aquila-am69/MAINTAINERS
index 014e7e99b0b0..d1cd9c0e440b 100644
--- a/board/toradex/aquila-am69/MAINTAINERS
+++ b/board/toradex/aquila-am69/MAINTAINERS
@@ -1,5 +1,6 @@
 AQUILA AM69
 M:	Francesco Dolcini <francesco.dolcini@toradex.com>
+L:	linux-bsp@toradex.com
 W:	https://www.toradex.com/computer-on-modules/aquila-arm-family/ti-am69
 S:	Maintained
 F:	arch/arm/dts/k3-am69-aquila-dev-u-boot.dtsi
diff --git a/board/toradex/aquila-imx95/MAINTAINERS b/board/toradex/aquila-imx95/MAINTAINERS
index 5916ecaf8ea8..a78fdc7efe4e 100644
--- a/board/toradex/aquila-imx95/MAINTAINERS
+++ b/board/toradex/aquila-imx95/MAINTAINERS
@@ -5,5 +5,6 @@ F:	configs/aquila-imx95_defconfig
 F:	doc/board/toradex/aquila-imx95.rst
 F:	include/configs/aquila-imx95.h
 M:	Francesco Dolcini <francesco.dolcini@toradex.com>
+L:	linux-bsp@toradex.com
 S:	Maintained
 W:	https://www.toradex.com/computer-on-modules/aquila-arm-family/nxp-imx95
diff --git a/board/toradex/colibri-imx6ull/MAINTAINERS b/board/toradex/colibri-imx6ull/MAINTAINERS
index 5afcabdced1c..d3a9e27c7687 100644
--- a/board/toradex/colibri-imx6ull/MAINTAINERS
+++ b/board/toradex/colibri-imx6ull/MAINTAINERS
@@ -1,5 +1,6 @@
 Colibri iMX6ULL
 M:	Francesco Dolcini <francesco.dolcini@toradex.com>
+L:	linux-bsp@toradex.com
 W:	http://developer.toradex.com/software/linux/linux-software
 W:	https://www.toradex.com/community
 S:	Maintained
diff --git a/board/toradex/colibri-imx8x/MAINTAINERS b/board/toradex/colibri-imx8x/MAINTAINERS
index 1aadf5450b3c..915870e4cd26 100644
--- a/board/toradex/colibri-imx8x/MAINTAINERS
+++ b/board/toradex/colibri-imx8x/MAINTAINERS
@@ -1,5 +1,6 @@
 Colibri iMX8X
 M:	Francesco Dolcini <francesco.dolcini@toradex.com>
+L:	linux-bsp@toradex.com
 W:	http://developer.toradex.com/software/linux/linux-software
 S:	Maintained
 F:	arch/arm/dts/fsl-imx8qxp-colibri.dts
diff --git a/board/toradex/colibri_imx6/MAINTAINERS b/board/toradex/colibri_imx6/MAINTAINERS
index c1067502c082..995155fff0fe 100644
--- a/board/toradex/colibri_imx6/MAINTAINERS
+++ b/board/toradex/colibri_imx6/MAINTAINERS
@@ -1,5 +1,6 @@
 Colibri iMX6
 M:	Francesco Dolcini <francesco.dolcini@toradex.com>
+L:	linux-bsp@toradex.com
 W:	http://developer.toradex.com/software/linux/linux-software
 W:      https://www.toradex.com/community
 S:	Maintained
diff --git a/board/toradex/colibri_imx7/MAINTAINERS b/board/toradex/colibri_imx7/MAINTAINERS
index afdbb9b104ad..21becff1a1c0 100644
--- a/board/toradex/colibri_imx7/MAINTAINERS
+++ b/board/toradex/colibri_imx7/MAINTAINERS
@@ -1,5 +1,6 @@
 Colibri iMX7
 M:	Francesco Dolcini <francesco.dolcini@toradex.com>
+L:	linux-bsp@toradex.com
 W:	http://developer.toradex.com/software/linux/linux-software
 W:	https://www.toradex.com/community
 S:	Maintained
diff --git a/board/toradex/colibri_t20/MAINTAINERS b/board/toradex/colibri_t20/MAINTAINERS
index 1a86230a0c1e..bf5290f49b8c 100644
--- a/board/toradex/colibri_t20/MAINTAINERS
+++ b/board/toradex/colibri_t20/MAINTAINERS
@@ -1,5 +1,6 @@
 COLIBRI_T20
 M:	Francesco Dolcini <francesco.dolcini@toradex.com>
+L:	linux-bsp@toradex.com
 S:	Maintained
 F:	board/toradex/colibri_t20/
 F:	board/toradex/common/
diff --git a/board/toradex/colibri_t30/MAINTAINERS b/board/toradex/colibri_t30/MAINTAINERS
index 026ea0a3b3a1..c6b39ab9636a 100644
--- a/board/toradex/colibri_t30/MAINTAINERS
+++ b/board/toradex/colibri_t30/MAINTAINERS
@@ -1,5 +1,6 @@
 Colibri T30
 M:	Francesco Dolcini <francesco.dolcini@toradex.com>
+L:	linux-bsp@toradex.com
 S:	Maintained
 F:	board/toradex/colibri_t30/
 F:	board/toradex/common/
diff --git a/board/toradex/colibri_vf/MAINTAINERS b/board/toradex/colibri_vf/MAINTAINERS
index 330324ff1d1e..5f1ce3c18b0e 100644
--- a/board/toradex/colibri_vf/MAINTAINERS
+++ b/board/toradex/colibri_vf/MAINTAINERS
@@ -1,5 +1,6 @@
 Colibri VFxx
 M:	Francesco Dolcini <francesco.dolcini@toradex.com>
+L:	linux-bsp@toradex.com
 W:	http://developer.toradex.com/software/linux/linux-software
 W:	https://www.toradex.com/community
 S:	Maintained
diff --git a/board/toradex/osm-imx95/MAINTAINERS b/board/toradex/osm-imx95/MAINTAINERS
index 65379ac332e7..d0d6dbdbca93 100644
--- a/board/toradex/osm-imx95/MAINTAINERS
+++ b/board/toradex/osm-imx95/MAINTAINERS
@@ -7,5 +7,6 @@ F:	configs/toradex-osm-imx95_defconfig
 F:	doc/board/toradex/osm-imx95.rst
 F:	include/configs/toradex-osm-imx95.h
 M:	Francesco Dolcini <francesco.dolcini@toradex.com>
+L:	linux-bsp@toradex.com
 S:	Maintained
 W:	https://www.toradex.com/computer-on-modules/osm-arm-family/nxp-imx95
diff --git a/board/toradex/smarc-imx8mp/MAINTAINERS b/board/toradex/smarc-imx8mp/MAINTAINERS
index 77255a3e35aa..50378f733cf5 100644
--- a/board/toradex/smarc-imx8mp/MAINTAINERS
+++ b/board/toradex/smarc-imx8mp/MAINTAINERS
@@ -6,5 +6,6 @@ F:	configs/toradex-smarc-imx8mp_defconfig
 F:	doc/board/toradex/smarc-imx8mp.rst
 F:	include/configs/toradex-smarc-imx8mp.h
 M:	Francesco Dolcini <francesco.dolcini@toradex.com>
+L:	linux-bsp@toradex.com
 S:	Maintained
 W:	https://www.toradex.com/computer-on-modules/smarc-arm-family/nxp-imx-8m-plus
diff --git a/board/toradex/smarc-imx95/MAINTAINERS b/board/toradex/smarc-imx95/MAINTAINERS
index 96d349c06b20..74caa139c120 100644
--- a/board/toradex/smarc-imx95/MAINTAINERS
+++ b/board/toradex/smarc-imx95/MAINTAINERS
@@ -5,5 +5,6 @@ F:	configs/toradex-smarc-imx95_defconfig
 F:	doc/board/toradex/smarc-imx95.rst
 F:	include/configs/toradex-smarc-imx95.h
 M:	Francesco Dolcini <francesco.dolcini@toradex.com>
+L:	linux-bsp@toradex.com
 S:	Maintained
 W:	https://www.toradex.com/computer-on-modules/smarc-arm-family/nxp-imx95
diff --git a/board/toradex/verdin-am62/MAINTAINERS b/board/toradex/verdin-am62/MAINTAINERS
index 3f69ea88c00e..1eb18fa34d7c 100644
--- a/board/toradex/verdin-am62/MAINTAINERS
+++ b/board/toradex/verdin-am62/MAINTAINERS
@@ -9,5 +9,6 @@ F:	configs/verdin-am62_r5_defconfig
 F:	doc/board/toradex/verdin-am62.rst
 F:	include/configs/verdin-am62.h
 M:	Francesco Dolcini <francesco.dolcini@toradex.com>
+L:	linux-bsp@toradex.com
 S:	Maintained
 W:	https://www.toradex.com/computer-on-modules/verdin-arm-family/ti-am-62
diff --git a/board/toradex/verdin-am62p/MAINTAINERS b/board/toradex/verdin-am62p/MAINTAINERS
index 0842df3f0374..b89e15368e53 100644
--- a/board/toradex/verdin-am62p/MAINTAINERS
+++ b/board/toradex/verdin-am62p/MAINTAINERS
@@ -1,5 +1,6 @@
 Verdin AM62P
 M:	Francesco Dolcini <francesco.dolcini@toradex.com>
+L:	linux-bsp@toradex.com
 W:	https://www.toradex.com/computer-on-modules/verdin-arm-family/ti-am62p
 S:	Maintained
 F:	arch/arm/dts/k3-am62p5-verdin-lpddr4-1600.dtsi
diff --git a/board/toradex/verdin-imx8mm/MAINTAINERS b/board/toradex/verdin-imx8mm/MAINTAINERS
index 0d58a73b9303..c28608889786 100644
--- a/board/toradex/verdin-imx8mm/MAINTAINERS
+++ b/board/toradex/verdin-imx8mm/MAINTAINERS
@@ -1,5 +1,6 @@
 Verdin iMX8M Mini
 M:	Francesco Dolcini <francesco.dolcini@toradex.com>
+L:	linux-bsp@toradex.com
 W:	https://www.toradex.com/computer-on-modules/verdin-arm-family/nxp-imx-8m-mini
 S:	Maintained
 F:	arch/arm/dts/imx8mm-verdin-wifi-dev-u-boot.dtsi
diff --git a/board/toradex/verdin-imx8mp/MAINTAINERS b/board/toradex/verdin-imx8mp/MAINTAINERS
index a68344885395..6a15d8c65484 100644
--- a/board/toradex/verdin-imx8mp/MAINTAINERS
+++ b/board/toradex/verdin-imx8mp/MAINTAINERS
@@ -6,5 +6,6 @@ F:	configs/verdin-imx8mp_defconfig
 F:	doc/board/toradex/verdin-imx8mp.rst
 F:	include/configs/verdin-imx8mp.h
 M:	Francesco Dolcini <francesco.dolcini@toradex.com>
+L:	linux-bsp@toradex.com
 S:	Maintained
 W:	https://www.toradex.com/computer-on-modules/verdin-arm-family/nxp-imx-8m-plus
diff --git a/board/toradex/verdin-imx95/MAINTAINERS b/board/toradex/verdin-imx95/MAINTAINERS
index cb7bf125c223..3f36b382fdaa 100644
--- a/board/toradex/verdin-imx95/MAINTAINERS
+++ b/board/toradex/verdin-imx95/MAINTAINERS
@@ -5,5 +5,6 @@ F:	configs/verdin-imx95_defconfig
 F:	doc/board/toradex/verdin-imx95.rst
 F:	include/configs/verdin-imx95.h
 M:	Francesco Dolcini <francesco.dolcini@toradex.com>
+L:	linux-bsp@toradex.com
 S:	Maintained
 W:	https://www.toradex.com/computer-on-modules/verdin-arm-family/nxp-imx95
-- 
2.47.3

