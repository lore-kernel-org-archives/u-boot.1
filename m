Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1EDA606A334
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 16:52:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=AB++qW+c;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lm+xmvF9
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A415860A89;
	Tue,  1 Dec 2026 16:52:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 97rSHFO9PxFj; Tue,  1 Dec 2026 16:52:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E3CDD60A74
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796143936;
	b=l2OVXg1HVc/jOqe/2J3vLp839l7xfJ4CsSFQiCIYmSpGhoiWXBCc5dX5TH+UwZ0bQBVd
	 bBMuysNHAkQC/fs8dZrbhbD3WLl3t3XMY5lx6485PKJEdNYQS3X/o5nRzXH6AH3Kcmjdg
	 7m0IXnFy2+Hk6DeMrHJ+PeHczlAv0op+MiLgPZvXfoJuk6V+UxZ0CAXCwOKw9SpCMd+BS
	 ENW5LZifa2jhm/RarPhd2XgLzfI0CuK0/mz5ISg3xO0IgS9hI8ZCtPfdATM7BunMl+wJT
	 OisrymEToYA22x9MeQL0WuEZe34DX2v26UU7Pgknmxby+5m34ujfbWInChxqo/+Iaiw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796143936;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=4zWZmduua1Sb17feB3VpGKt1Y+C78oftSEzyN+IRnzI=;
	b=HU7lgkH3k2N6tweT1zUasVBaFqiPn2sxQ646NZHj22TaQ6RHLpcQPsQuHTTedtmCh/Aa
	 5C/AJB6q+0NrPSzxKyzwtxaKpzX5wiV/euJ/xovdzthg7OxEufSJlkt3lFmRJcIAJ8O20
	 5r7s5rEs5uDFlsq8XY3AEcbg+n8GXIJdEGTDh/wpeOIGqjp0VIb3eq0kZMLmIO3lrHd8z
	 Y+HkTsdd799RYSDI+z7ijFr27xx6hht/6JxxgAe1A+kAYGstNBgRJM/Jp6BLWSe/JANEs
	 XHONUM5zWmPi7LItq8EzFAdSd7yJ3cXG0p7OaeI4DnK1l8nKas4TFjjNcKQFDtuH5PA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796143936;
	bh=4zWZmduua1Sb17feB3VpGKt1Y+C78oftSEzyN+IRnzI=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=AB++qW+cyy1GaPcDXB50R/Md9MtlJigWMoc9gUpNC6eoCMZPIzAtPvQ5iHmLrEu39
	 wUM4aa/UGGdZytgMslJ41W/38iNZpLwABlOhBtgY1cTxnQAgMtLFxRhWrUhsG69Dqi
	 mJ58iAOiJIDBegu38QDVJx/MmPWLEN7xSA9HMvkbWa8EYrXQnmNBxsNLJi6BJkCnRd
	 Ctg1teEV/mFgC1LjeXjkapzUkMO61i0CYH9vUgDn31UYoUQe3n6gHeh1naNXI3dVhr
	 rG1WbdeT/qulyCtsXf1kmEbQVFYg2IKwqYjFvIq9GkQ+0AQm7tWSLoZqtERVxrj7V0
	 6JxKriTrVRAIA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E3CDD60A74;
	Tue,  1 Dec 2026 16:52:15 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4F773529
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 16:52:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4113D810DF
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 16:52:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fSbBhXqiY3zg for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 16:52:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4837E810E3
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com;
 envelope-from=jpanis@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=lm+xmvF9
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4837E810E3
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 16:52:12 +0000 (UTC)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so112473125e9.1
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 08:52:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796143930; x=1796748730;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=4zWZmduua1Sb17feB3VpGKt1Y+C78oftSEzyN+IRnzI=;
 b=lm+xmvF9pQBNcEDKp61PJfY94dL23+bMC/NltDglRpJ1XTItugzwD8md4HcewBRUe+
 eF1Q+kZz0g0yurkS8sieAfC65sgwe49X2TbiskNxOa3x9CUM1mzLTY/MjfHsBg7Cf5Am
 2SMduQ/ytWBSB5POAC4kSVooX2zecZm6qXozXURTCOxvppic9+qYbe2/os4vufh3dHvM
 Bu/clh5OEbdgaD3SgOdAjw4dBEyognFtQZiZaL587YCbxqTAgEGsSBKn5qtCzx4ZfurX
 RLoYh42n7uy0w4Te6Vnk38rC/wykKxOiGMIKSfg/jTgiAJbbIZ344t/ZdJS5w+d1f7Fw
 zOZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796143930; x=1796748730;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=4zWZmduua1Sb17feB3VpGKt1Y+C78oftSEzyN+IRnzI=;
 b=zQwL9Y5EHKumJtwjN36My0dasUmR8SOKFZtJ2PQOh4ooOyVWr64S1dmq7gNM6hu4x8
 UmTO7MzrRQrywDV09ECGIeK8dqhjdq4YdmRk5yBeHEwuZQ86pFfmvsS3IqGTKYL2bu7W
 C5Cb1oAZoBZAjIo3AjvGL3PBFwRKbrKwTOWWt0qxTohOdmWk9YI686mZI81aKsC4N4L4
 crrGQhWkeIy6IFeqBNFEJM56PYL2glegy/UeKOGTYBp8+qHGsFPRd4iyYZW/AUL5e7s7
 M2/eTPcVgAfofe5h0Ies71kLYpypVDynJue3fdDXUrVVL3+jL6Ce3SEO7lRidl2d/9Tz
 dGow==
X-Forwarded-Encrypted: i=1;
 AL+hErGZh9m9HxqWVOA3SZSfwgKbW0rYXW3hri0LYA1Pq+5cuP0FMfCp7X6d4s6gRFaUxWEFUBIZPHM=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8GFdPBPCQrEYG5snub4t5gJ5ID9tH53EJf0StGQbtiAHBUKAy3
 2is6A5getSGAC6f5UCq56C1Xw/6rLdET5PtpI4aujs/wsL95yH72ImW44F/Xhk0GLyI=
X-Gm-Gg: AZFdTZeT2Ak205vk2zeXVk69opC9fO9iP9pWU0HVfeiCn8OLvz91mkE7hK+Ta27UoCu
 HqRCiD9mdmVCZb3cCJ2LnuMp/d8wN+rt2DVQ+xzZ2aAF1WZh0QtQQfOxvWoRm1IFg/CbcSyrZAt
 yeVs4rCP0F0FXmcmD0SxcmA0526AvGBemwVnXIWa5o9QtVln9+g+JDsmo6RuriR19kN55hCtLAc
 kYEGUUW3e3Br7vRwIAic5oBI8BTJ4Hy8OEo/Ue6zI/1EhXPiiGgWQ4A2LVOr9swhckkcTRLN8H5
 Y/TY075awwrDrOwo2xFdj26woWPfVbRaWEqtlBxFuVl+g+P1hZfcQyE6nN5eMsAEHYYmrr87jd1
 QUGYHr6RIxWvWdx7TSKDtdXJeRcQg2wFQphOMbpZf17rm0D+KDizqWexZYJeVK9tNe/O/kKoqh9
 dDpcHEY5w1dOv6Q4e7RPieUHfETwVfaTUBbSv8VQSuU39R3hng2dY4/FRa3mfPW6Atj8K345bba
 e7NxTFt23mMmS0QPbiKmaStLYxFw+Nmlzhe/U5upx0VVWtUGQ+zIAsKU6KtcjsbBVjSTGiD3nao
 zn0w0rT3P+P8k/sSgxdJI+EuFtfBx9D7YdLjscSAzLcFMRHIpBo8fYYAxeLZYcp3c/mRmPB3k1M
 IUo++G206BuZYs09IDuPCeRH2h3bR2relink5
X-Received: by 2002:a05:600c:4e4c:b0:4b6:5dac:b61e with SMTP id
 5b1f17b1804b1-4bb88938d2dmr702761505e9.32.1796143930407; 
 Tue, 01 Dec 2026 08:52:10 -0800 (PST)
Received: from [127.0.1.1]
 (2a02-842a-9e22-0101-cd64-f814-bce7-9eba.rev.sfr.net.
 [2a02:842a:9e22:101:cd64:f814:bce7:9eba])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4abbd84e661sm66881165f8f.18.2026.12.01.08.52.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:52:09 -0800 (PST)
From: "Julien Panis (TI)" <jpanis@baylibre.com>
Subject: [PATCH 0/6] arm: dts: am57xx: Switch to OF_UPSTREAM
Date: Tue, 01 Dec 2026 17:51:21 +0100
Message-Id: <20261201-v2026-10-next-topic-am45-ofupstream-am5-of-upstream-v1-0-c4a23003593e@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAn7DmsC/z3NQQ6DIBCF4auYWXcSpLUlvUrjAnBsp4lAAI2J8
 e6Fmrh73+b9GySKTAmezQaRFk7sXUF7acB+tHsT8lAMUsi7UPKBS13YCnS0Zsw+sEU93Tr04xx
 SjqSn4ko8bYUaFHVSGXOF8hwijbz+q6/+cJrNl2yuKdj3HxPvviSXAAAA
To: Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>, 
 Jagan Teki <jagan@openedev.com>, u-boot@lists.u-boot-project.org, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>
Cc: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 "Julien Panis (TI)" <jpanis@baylibre.com>, Stefan Roese <sr@denx.de>, 
 Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>, 
 Adam Ford <aford173@gmail.com>, "Andrew F. Davis" <afd@ti.com>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, 
 Chris Packham <judge.packham@gmail.com>, Judith Mendez <jm@ti.com>, 
 Sebin Francis <sebin.francis@ti.com>, 
 "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>, 
 Patrick Delaunay <patrick.delaunay@foss.st.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796143929; l=2391;
 i=jpanis@baylibre.com; s=20230526; h=from:subject:message-id;
 bh=KBhbKqbz9ynywEMTIAZQKvORySm/vpetEBk8fNNp4xw=;
 b=0NvvgkFUwjiZQr0Hvoc+ffTi1vu0nC34Ctw4Lzbdh04KqvFRnS8Aep/ZnYdLEjQVyqnGSMgWn
 wZFLt6A6m+0CFuEqFV4KByp5mjGqmODJMVNxDyokKTuwFcUN4NXAUqS
X-Developer-Key: i=jpanis@baylibre.com; a=ed25519;
 pk=8eSM4/xkiHWz2M1Cw1U3m2/YfPbsUdEJPCWY3Mh9ekQ=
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

this series does the final changes to switch on OF_UPSTREAM on am57xx.
It changes the defconfigs, fixes up a few things in u-boot.dtsi and
removes the old devicetrees.

This series does not have any dependencies that are not merged.

It was tested on AM5728 BeagleBoard-X15 rev C. Help testing is appreciated.

Best,
Markus / Julien

Signed-off-by: Markus Schneider-Pargmann (TI) <msp@baylibre.com>
Signed-off-by: Julien Panis (TI) <jpanis@baylibre.com>
---
Markus Schneider-Pargmann (TI) (6):
      arm: dts: omap5: Add missing reg property to qspi flash node
      mmc: omap_hsmmc: Add "ti,dra7-sdhci" compatible
      configs: am57xx: Enable PHANDLE_CHECK_SEQ
      board: ti: am57xx: Use aliases to detect USB controllers
      configs: am57xx: Switch to upstream devicetree
      arm: dts: am57xx: Remove local devicetrees for migrated boards

 MAINTAINERS                                  |   1 -
 arch/arm/dts/Makefile                        |   8 -
 arch/arm/dts/am571x-idk.dts                  | 112 -----
 arch/arm/dts/am5729-beagleboneai.dts         | 577 --------------------------
 arch/arm/dts/am572x-idk-common.dtsi          | 100 -----
 arch/arm/dts/am572x-idk.dts                  |  31 --
 arch/arm/dts/am574x-idk.dts                  |  37 --
 arch/arm/dts/am57xx-beagle-x15-common.dtsi   | 587 ---------------------------
 arch/arm/dts/am57xx-beagle-x15-revb1.dts     |  36 --
 arch/arm/dts/am57xx-beagle-x15-revc.dts      |  31 --
 arch/arm/dts/am57xx-beagle-x15.dts           |  43 --
 arch/arm/dts/am57xx-commercial-grade.dtsi    |  24 --
 arch/arm/dts/am57xx-idk-common.dtsi          | 483 ----------------------
 arch/arm/dts/am57xx-industrial-grade.dtsi    |  24 --
 arch/arm/dts/dra7-ipu-common-early-boot.dtsi |   8 -
 arch/arm/dts/omap5-u-boot.dtsi               |  50 +++
 board/ti/am57xx/board.c                      |   4 +-
 configs/am57xx_evm_defconfig                 |  14 +-
 configs/am57xx_hs_evm_defconfig              |  14 +-
 configs/am57xx_hs_evm_usb_defconfig          |  14 +-
 drivers/mmc/omap_hsmmc.c                     |   1 +
 21 files changed, 89 insertions(+), 2110 deletions(-)
---
base-commit: 903c9578eeb36d72f087082da494c605ddaed3b2
change-id: 20260827-v2026-10-next-topic-am45-ofupstream-am5-of-upstream-c08d8e528bb3

Best regards,
-- 
Julien Panis (TI) <jpanis@baylibre.com>

