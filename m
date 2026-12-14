Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C49A606A327
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 10:55:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QuyNM55A;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UHgz8bFE
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5F55C6070E;
	Mon, 14 Dec 2026 10:55:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U_nxndoa6B1W; Mon, 14 Dec 2026 10:55:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7C67F606EE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797245748;
	b=Zqi7+LBnZYjr7gKhdnH1gSTNEZWuUQZVlN+ZDYqquihMxTgotio1uUCNKEZFhg+OSrfi
	 qwlx1c6IH/RU/Jo2YH6LzambSgRjtA1Ut6bu9EWyXpudXVlaepJdi9wOkAdw3A0riBWcU
	 PE8TZQjzHQi7aCOb8XUUfa0bxhZp1osKIgYpRb4p9DYfIRZkfVKg4OITPPpsVwpRAt3iO
	 C/ZBapoik/XNUPZD+6bjYPlZpJJx1EZLKJ6KaLKpA3UcSYzZ0w7n03oAtUdS+zUJijn89
	 FPaqJK95k2OJ1gVGxhEMzjfGdX/8Q+ajVxtK7zfY+DX4BBgFJlBpSYR6V2jd8xIDgIg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797245748;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=jET4wWVaRjbE/bO/hl7CfbWGsPQteFYElcIfpySX7BQ=;
	b=AfgXevOmS7RaBSTbnnHxVboM5QWgiCbgevQDFTSKR64PktIElSMvn0bmcLumCdz7KjPH
	 V+uFQnbXFua6B/FxYAu3WJjlPLAmkBATmJV/zyZ3XrEff12+rRct1E2Bi73AjFAvLE7dL
	 OcHAYHy6kFN6qhTrAywF095bdmzThSfB22EOFBWuJ3ve6otthW7fv6sIm9uSGyOIYfWcv
	 Vl00vsvyS2REOh6N1LWLZthZ9hM2ho3akykMl0/GUZ1aLfeHCHbhy97vCanlZHCzjU3T1
	 QPoiC7RoSD6Mf+8rPPthoxLY3EIqlpee3Pa8IAhSzk8qoi55Smyj67voRsVYGvW3XOg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797245748;
	bh=jET4wWVaRjbE/bO/hl7CfbWGsPQteFYElcIfpySX7BQ=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=QuyNM55A7lRzlG0f9W+1PqQEvanBoDpzGaAmeRNi3FeJD4eyhZotvwdP+aZWp/1NH
	 sYbLOXEHiwnnn25TtCYDOXhXntMzCPE7HZHvACmSrsy6R0rprihBpOsXpX/UbpwZo5
	 k6dBrE244vfYtEjeCOM7FG2GC8ZlBdPTuFZd39f0R/jNAnAARdzRxGrBXJ0kur6uS3
	 KW33KEvsHH0Or8OR8YKeeo4NeZL2NjOk4DzRuhoHkJsegp/posMCWy4MYOIJ5v17x3
	 q1pwQGRK2o9vsqgRHjjQLRtkD0IoPXzkqvK+kxGwXiqEbUfQ7PKZq01vAbxSU+eDBa
	 3xOgHKR0oaemQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7C67F606EE;
	Mon, 14 Dec 2026 10:55:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4F455111
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:55:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 410F480E0B
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:55:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oVM-fQ8hvr5a for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 10:55:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 380E180DEA
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com;
 envelope-from=mehmet.fide@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=UHgz8bFE
Received: from mail-wr1-x42f.google.com (mail-wr1-x42f.google.com
 [IPv6:2a00:1450:4864:20::42f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 380E180DEA
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:55:45 +0000 (UTC)
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4a7b8abe209so2295151f8f.0
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 02:55:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797245744; x=1797850544;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=jET4wWVaRjbE/bO/hl7CfbWGsPQteFYElcIfpySX7BQ=;
 b=UHgz8bFEd0vq46a6xzC3PwtaC6WjtJJaPPl6Z4pkgLBoq7Gvb27hhKo6iWDWTSDCzv
 8zIxHtZ1q+D/CZvR1yL1Pq2xXljU8/mVIezDUbmoRSO3LNc82TQXHH6SztDHSBET+2G/
 2Jsvz2Dem9UzjiT3qfX++k1o0cseTrUzKILce+hZF8rovUDhBgaBaUrFoTFARrw+F5Ex
 g/hoAScVR+xg757I4MsZodh/2E5J+HnTyRGGqVDjsuWJ/ozM/n/vellIlhgApZQD0YZB
 7CXuoyvRO3pG8artkQ3bOhHMXaK3kkW1l6v3NQIc2RXbBrcCfsJFKQDUVRowvhwLPfgu
 y26A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797245744; x=1797850544;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jET4wWVaRjbE/bO/hl7CfbWGsPQteFYElcIfpySX7BQ=;
 b=WVBt1ag4u14AO+7rDxjWAYTwzijrqoHHwNDb+mRo6+sp04Fn1CtjiPwAX90dZ8+eGL
 nzEmQ3z/hSja9JjlSTm7jjqDxmqYOvcbArkYrY4//qWM1Jv37cVOMMN0AMdGdBtSsw33
 2CW06ZZXSIuod7Y3gOuBsf7/MU+75kbPrupDPpUww/Wn+ucxFxttBbfHF2VQCgNgzVTX
 BV0/0hAnQ9LeKiWBrH0TpXnQ9WbiEGiS6kYbmidcLAHt/lkxoGGqKwfO6feN1uLn/u6p
 b91moe/REOb1it9L6ZVLJ4B52AIAlvMP+PfqXvwcq4F5txqTP6TWaoisCb4Etk6pPOks
 OHpQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE7J3iQkZpGsXc+6smnxYTeBV9+aot7Ekq4Gqd9Qo0GdS8qz/nqOHsoK8HHbmaXKxRZ2X1iNVE=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uE5uJcR39kPv27FolpHrHI6rAAuwBRLxFIvdFrY9Feadk1mWXZy
 shNVpTnAUDVBTy7lzWCQcXrJ47FLvVgzpDPSBnF3CH8hhiIA2SvtAaZF
X-Gm-Gg: AZFdTZcvY3OYYPpEAk3ew0PqPcqAhWu2qAh3qURM3ZdGC45OqUYmjoQrexoP4H5akGX
 eXQ0LQaG2ii+PfJ6ys/5RQF38WBOn1bB6CcSSXnqQ+iT/rcfPuyL+04Pps+S1520Wf8oj1KPUXk
 Kz0LwxJoPHaqghQ98QTxY52pkivWjdbddRzcao53bUy4C2wRrmgvCjGeUGnPurDGHLq+3+QiSeK
 ibA1UdkLJkgFQhu7JJmy8MhL2neI1T+v/6W8ox7HPP0yX6FoT7rqVSgPFBS3Wu9TjIWOIKgj/Tv
 YYNXk6zUFKANO9CoZEJt/D7/5R/8+D85/xyoKlzqtYCiWF/OHIBD19aRwDVZWUN8aQdgNNDuDfi
 oy+RM89obpl2Cdu8u13OHcaInECXl3JNDIpaDGB5tM6XDIL2myqPqdcViS55deVya3Evnx2tl6I
 LeldnU+rXDFAkqlgaDf1+Qqv++ce+NLG01qiqwJCE80VjZgma5mVbGADFI3ZbJHrnnErIogaxGM
 9cr+MD5xrASDJgSjvOplKNIVZ6PtB7fEBKg5OR8JNFEs6iFitKEEV+daIJX0Egiv0A6ZWrW6DAt
 JC/V6t0s/GuV3wQBl1RwVdfq5GVwikh6m14=
X-Received: by 2002:a05:6000:1841:b0:4bf:6241:aac2 with SMTP id
 ffacd0b85a97d-4e4e74283a4mr10432522f8f.33.1797245743795; 
 Mon, 14 Dec 2026 02:55:43 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c2091ecsm9655279f8f.9.2026.12.14.02.55.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 02:55:43 -0800 (PST)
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
Subject: [PATCH v4 0/9] vf610: add a clock driver,
 ehci-vf takes its clocks from it
Date: Mon, 14 Dec 2026 11:55:33 +0100
Message-ID: <20261214105542.2553543-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

The Vybrid gets a clock driver, ported from Linux to the common clock
framework, and ehci-vf takes its clocks from it instead of setting the
PLL bits of its port by hand, as agreed in the ehci-vf review [1].

Tested on a Colibri VF50 and a VF61, booted from NAND and over serial
download: console, SD, NAND/UBI, USB host, DFU and UMS, FEC, booting
Linux, 10 power cycles and 10 resets each, 100 usb stop/start cycles
each. The clock rates and the Linux clock tree are the same as without
the series. Outside the Vybrid only patches 1 and 2 reach other boards
(PLLv3, about 280 bytes on i.MX6 and i.MX RT); buildman builds the 58
affected boards without new warnings.

v4:
- 8/9: name the controller clock core_clk (Marek)

v3:
- 6/9, 8/9: disable the clocks on failure and in remove (Marek), so
  no Reviewed-by on 7/9 and 8/9
- 2/9: new, wait for the USB PLL to lock (usb start after usb stop
  hung a VF50)
- 3/9: sys_bus and ddr_sel critical, const clk_ops, Freescale copyright

v2:
- 2/8: PLL count macro, 100-column calls (Peng); 5/8: comment (Marek)

[1] https://lore.kernel.org/u-boot/20261023111559.4081795-1-mehmet.fide@gmail.com/

Mehmet Fide (9):
  clk: imx: pllv3: add the PLL types of the VF610
  clk: imx: pllv3: wait for the USB PLL to lock
  clk: imx: add a clock driver for the VF610
  serial: lpuart: take the ipg clock on the VF610
  colibri_vf: use the VF610 clock driver
  usb: ehci-vf: enable the PHY clock through the clock driver
  usb: ehci-vf: drop the port number
  usb: ehci-vf: enable the controller clock
  colibri_vf: leave the USB clocks to the drivers

 .../arm/dts/vf610-colibri-eval-v3-u-boot.dtsi |  13 +
 board/toradex/colibri_vf/colibri_vf.c         |  14 -
 configs/colibri_vf_defconfig                  |   2 +
 drivers/clk/imx/Kconfig                       |   9 +
 drivers/clk/imx/Makefile                      |   1 +
 drivers/clk/imx/clk-pllv3.c                   |  60 ++-
 drivers/clk/imx/clk-vf610.c                   | 405 ++++++++++++++++++
 drivers/serial/serial_lpuart.c                |   2 +-
 drivers/usb/host/Kconfig                      |   2 +-
 drivers/usb/host/ehci-vf.c                    | 109 ++---
 10 files changed, 522 insertions(+), 95 deletions(-)
 create mode 100644 drivers/clk/imx/clk-vf610.c


base-commit: 673981ba9307e7b48ff1ee7882535c1cc86cf49a
-- 
2.56.0

