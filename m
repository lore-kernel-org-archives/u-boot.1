Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88876606A329
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 10:16:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=a9WDWyj1;
	dkim=pass (2048-bit key, unprotected) header.d=mechasystems.com header.i=@mechasystems.com header.a=rsa-sha256 header.s=google header.b=vb8RlJZN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5D1914054F;
	Mon, 30 Nov 2026 10:16:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kfa9YpONnr-M; Mon, 30 Nov 2026 10:16:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E5FE84053C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796033777;
	b=K5RyQUz/ZHAB6upuZkd3stEvmVKnHvf4Jb2Ttsftdy8aqNTr6sypuLr7sS4g5VGH3SM6
	 IDZ58qrrq21REBhhcJYjcilJPohNyL0kOOe2PBjaFAesPe+IYTWkHmFTf0rFHwcX6hLUv
	 k0hz7L+X2C6zBxRubEzcykhgsdG90+RoDOw/FUxzEhbu6hwp3zMKSekucHgjCsGKkPNNc
	 kz7+hCFakdDHAf/M07ILMh3IQga8JfxqxpwDoI5X3S6u9uDnmqYPu8/CXQZiJeyzBpFtY
	 iE++i7mFgjxKhJ7LP7vgJgodH25Xs95G4qHqqRR/ZuqFmho4AvTbq7Ck2/fWagD0mwQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796033777;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=PIOxcYkg+nqysOeWgMSGc4POaqPpIeweRn1yUJCONBo=;
	b=PsFTKzjD6gqx/C7H7PtN/AoMgMICKyM9ODIU+O84n6xS1oyo3Qu/ATm1QgywNE18g7Vy
	 xB2WgRKdhsQlFPTo4ybqkDCH1N4aPFoeuodvBCLLFOEsuxbVMsif4KYXyazK9h6gWxexv
	 o/Bi8MSGbdIS0ZKUAud0SN5x4e7CrLW7/6e76Ygl+7dLGyu3s9IgmQayngrmiQYUOK9lU
	 3xiPFBy9sB7XpVWgKoloQ9TJLEVKg1+QZ4a85SIaKyDyGhgZCzO17kgaAgGamOCTwAk/V
	 cYpwn+GiSXUk6fylv9J71uDssAWR9Q6O2fGO0xuifzHdtFUpQ38FZvnyd8sRX01Ddsg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796033777;
	bh=PIOxcYkg+nqysOeWgMSGc4POaqPpIeweRn1yUJCONBo=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=a9WDWyj1xUPzIhByFfDnKBA4okzaMeLMiVQMICLdEQShMkXg+iqWlW/JFvUmcSzTj
	 xvLkircuJYrhqeU4Io2+j+zv8bwpmXzVy7WJBdK2x3ELyMEU1xE75zIWUrxh2xTfBn
	 JnCXFIiLt6vwa2/A5nGaeuT77FohVokQKzjDqVvQvL5jcznjCuYsfDd2EnzQ+BFJxI
	 N0kjVC6q+FHpLeLFH5RSBx0V/vwUOFjHIykFy1KBKDfpuykyvHV+Lza7MaSH7ptvvj
	 Dxd8ZT0tuGE/nKUN+nPaEmXFOZ7UhF0hTViV7/C9paVUWG5WEXzAhPB0kzw9/nsZhn
	 Z977gS5DlHkPw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E5FE84053C;
	Mon, 30 Nov 2026 10:16:16 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 10133712
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 10:16:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0DA85606A3
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 10:16:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k2gz2Nsuou01 for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 10:16:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6A2686069D
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::42a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::42a; helo=mail-pf1-x42a.google.com;
 envelope-from=advaitd@mechasystems.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=mechasystems.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mechasystems.com header.i=@mechasystems.com
 header.a=rsa-sha256 header.s=google header.b=vb8RlJZN
Received: from mail-pf1-x42a.google.com (mail-pf1-x42a.google.com
 [IPv6:2607:f8b0:4864:20::42a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6A2686069D
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 10:16:13 +0000 (UTC)
Received: by mail-pf1-x42a.google.com with SMTP id
 d2e1a72fcca58-8a070781f63so4791354b3a.1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 02:16:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mechasystems.com; s=google; t=1796033772; x=1796638572;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=PIOxcYkg+nqysOeWgMSGc4POaqPpIeweRn1yUJCONBo=;
 b=vb8RlJZN0gc2AtDo1BG8CXq97QA6f/YjRcAKuEUdTLC0NHu1xXLqDab/Xr6CZIeqvj
 B9DKgQ/PtDgmPe/vRU3BT0X9AOMRimzXzpElS7uY/hzp7Hxr2tcmyBVY8iNWdBZ2XX0g
 +ituEWPaU7u+48z5OoW9NfPdovrFpAU3j+cVdXkzUYYFeb6sKksyJyUhTbnp/wN9btg1
 2EF/+QLTABpcF7bDMmTik0HetDOgHwWo2C0da60VWLb5Y6rirbafV+cbaNs1QB1OK0f5
 WpuYtwiU+qW16FqRzDLYydM+7/6/xHVmSVlX8zokwj756ykodeQbiO6YVVUOdTXZ78c+
 Spfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796033772; x=1796638572;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=PIOxcYkg+nqysOeWgMSGc4POaqPpIeweRn1yUJCONBo=;
 b=FydBKRKJ6hFaVoj22B/ia14bueKu94rvHAYMyulHBRRLThH40ZHwXfq6HXQGHmFOy2
 mJ+RoPIyIRcyZ+hyVjl6P2HeyMdKxG3g/OV5UjC9GaommXL7LxykWlfffQtPTPXYXy+4
 AwGbv3JaMrp4ZpoxzhUOx6dhq2whdkgr7Do7qw3aeA+wMtIlTHEcgXAAwPo7DiVu2ELL
 VGIgrCQy6BTYWf9P6CWBoiA4MKmxYEcG5iOBFFZuRz+qkDBI+Hz5y4yC72tpvJJh8zMj
 kJmrJCAjZEouTNjOb91MyIDs+lHENw+kabOo9BrG3yvPigbdr1fQddHIWvwSTP/ADr+5
 nb3A==
X-Forwarded-Encrypted: i=1;
 AL+hErHftbyalZ9NjG6cfwpPh/+z3Qv/d4o22RaxZPnYiqoFm6MJp4ZOsX0UEVkJhr3vxPuReITZ0qA=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8+lW8obzZbhCuCfv6UKHsnXbdxqFOj5bjQTO5WfhKia6xksZQi
 6RZm/69SYXUSl2dwcDsYRqr65MPtgRDuW6VBdXThr6L12zG36D2hlVD6r3OxXLETWR8=
X-Gm-Gg: AZFdTZe3bFFr2LCTfoftKLfyl6H3j9+zguZkn3+kI8QUJrVoL2s3MIwtrAtaUXtsjvZ
 oFe8FaLZ3DrAJH018oDOu4alK7PI2zFPbBlj7yKPxIQQDQQh5p63ULDDGvW6CRq/sUuoEo0wNux
 4ldJQRx6jJ9osby4X2beA60JyyP7xLYhnEkklY7/8rAudsepeSUeXHJsG+4OeyW+JHsISJkZcyL
 genvkT7p2xYi/ToCHus1x2P26+eJMUycGOfwB90jtQA3TQoqjPq7S4HKGRmBj/+hLcQOfqfy7qM
 woKNt9PLQfYfnGqzsBcJ6jH/6/5SoxUEjipHp2iO+KmioetMo5jFuuocqFWpvag48SKsSAkm4NB
 s2kA0JtC2VzGEM5pTCUHpO+MdQfZfOkTsLA7aG+ayxrUMiSbR8gzlT4JVAq6NAg9nlxEvoBVjbW
 hlN0mr9+Md510YdRc6rCh4ak33SRHVL/ZiU2O4ChULhj1PEPxpOoMPYTDLI3Ke0bHSNzt+Ijte9
 xbZynTifl4Yzvi0+apDuwWigqhNfoPswOckZH4z0mSOtfS94mV2y6/KOYrw4gMvIVb0StC9X3RW
 s9d2ZcHCVMNg2qxokpJRMs9pkIU=
X-Received: by 2002:a05:6a00:1401:b0:8a0:2344:c44b with SMTP id
 d2e1a72fcca58-8c87cc4260fmr32287185b3a.40.1796033772428; 
 Mon, 30 Nov 2026 02:16:12 -0800 (PST)
Received: from [192.168.1.227] ([2a09:bac1:36e0:1a10::2a7:a0])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c873c1cf5bsm17511282b3a.52.2026.11.30.02.16.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 02:16:12 -0800 (PST)
From: Advait Dhamorikar <advaitd@mechasystems.com>
Subject: [PATCH 0/3] imx8mp: enable LCDIF1 -> MIPI DSI clocks and power domains
Date: Mon, 30 Nov 2026 15:45:27 +0530
Message-Id: <20261130-imx8mp-mipi-dsi-pd-v1-0-5f4fe604564f@mechasystems.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MQQqAIBBG4avErBtQK4muEi0kp/oXlihEEN49a
 fkt3nspS4JkmpqXktzIuM4K3Ta0Hu7cheGryShjte4UIzxjiBwQwT6Do2dlnHe6t7a3A9UwJtn
 w/NN5KeUD9rE43mQAAAA=
X-Change-ID: 20261130-imx8mp-mipi-dsi-pd-02ada1466465
To: "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, 
 u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, 
 Stefano Babic <sbabic@nabladev.com>, Fabio Estevam <festevam@gmail.com>, 
 Tom Rini <trini@konsulko.com>, Jaehoon Chung <jh80.chung@samsung.com>, 
 Peng Fan <peng.fan@nxp.com>, Marek Vasut <marex@nabladev.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Advait Dhamorikar <advaitd@mechasystems.com>
X-Mailer: b4 0.14.3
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

This series adds the clock and power-domain support needed to drive a
MIPI DSI panel from LCDIF1 on the i.MX8MP platform.

Without it:
- The MIPI PHY reference clock is not registered, so enabling it fails
  with -ENOENT.
- The GPC has no MIPI PHY1 domain entry.
- The media block control driver only handles LCDIF2 (the LVDS path),
  so LCDIF1 and the DSI block are never taken out of reset.

The register bits follow the Linux clk-imx8mp, gpcv2 and
imx8mp-blk-ctrl drivers.

Tested on the i.MX8MP Mecha Comet with a MIPI DSI panel, with
Dario Binacchi's Samsung DSIM series:
https://lore.kernel.org/all/20261121123451.2471185-1-dario.binacchi@amarulasolutions.com/

Signed-off-by: Advait Dhamorikar <advaitd@mechasystems.com>
---
Advait Dhamorikar (3):
      clk: imx8mp: add MEDIA_MIPI_PHY1_REF clocks
      power: domain: imx8m: add i.MX8MP MIPI PHY1 power domain
      power: domain: imx8mp-mediamix: add LCDIF1 and MIPI DSI1 domains

 drivers/clk/imx/clk-imx8mp.c              |  7 ++++
 drivers/power/domain/imx8m-power-domain.c | 11 ++++++
 drivers/power/domain/imx8mp-mediamix.c    | 61 ++++++++++++++++++++++++++++++-
 3 files changed, 78 insertions(+), 1 deletion(-)
---
base-commit: ee1b3477e3af6af1ae9b8f98bc84d2cc6f32a3a6
change-id: 20261130-imx8mp-mipi-dsi-pd-02ada1466465

Best regards,
-- 
Advait Dhamorikar <advaitd@mechasystems.com>

