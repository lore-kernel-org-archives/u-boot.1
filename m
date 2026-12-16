Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B64B606A324
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:31:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pGJcTYfW;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rTIfdnxO
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 00DE160E7A;
	Wed, 16 Dec 2026 11:31:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qNCBVD9QxJvl; Wed, 16 Dec 2026 11:31:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8619360874
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420681;
	b=fhCfi5cqGuSx/SDcornmF/tUolxM5ez+gWmMXSQV2FmXA7yPQsWrbLq9bDVBj3injtPC
	 s4KXfKncd9Qu/b2gQUlAjgtNPiCljy5q9xF06qXXOtjbYpxOGE7ipPZTUAw4POVEvLx4l
	 kf20rWnYBIsWwe5Jw5y3V0p923E2kZqnu/2eQN+e26awRukkgn43kfDlHUGAHQcUnrcJU
	 zC/M6OZPHUtElCbswU7Nss2dZDEEBTLGc7kEOOlS0CmwvrWhpaevHSEAPNfbNXEAjTLza
	 OnejH2qbY70ntyHIYA5Bj7aQLwL6/0naorwkQDbsbnNCY8KqoeUm+3URL5MvrHPAnzg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420681;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=eoRxclNicrYRVZvGQXORvkmD66IfAkJTX6krYeaOhns=;
	b=mz9jrvC7pCVWfUlL1KUt17+OidOzBrc9gjFT/OP/Y5BhCg05ih2p6EhCkGN6M42T5uAW
	 d4DkKcxwFr9YXe4GSDhVhT4LagtKIC+nqurUr8llPR2sqxPizkvP4u86EAIQtxqeFbIVk
	 GlaBar0ZNl/ylhlTA4uyZkHdRFuItMIG0t32yzrzVyrHLUZazEhYXivaQrwqo1H6fl4CO
	 XKD5zFkB/SRqZyy4LnRFaytzFSLpeSYmUpMjgWN1mEYqX1opkW9bMZneGFD10VlcJkWcw
	 dmES2DG3uK+WIf1pufgkKUHGcOKdLhw7I3bcDLXVi1QIs5S2qSvU59CQo/Rfwde/OeA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797420681;
	bh=eoRxclNicrYRVZvGQXORvkmD66IfAkJTX6krYeaOhns=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=pGJcTYfWQO4m8D2eu2ycQ9ZrhsoJiiKmxdkHtZtdXn7WkvAaNqQkd5Ubw3ktGlNac
	 zC0YQufY5OcLF7vBItEmJTsNagFFRUyPlVyzUP7lAEBbt8uE8Ou1FQcUImkxbvJcZZ
	 cXu3MmxvQtXiUsgrpcetLOASxEGEoMexKMa6uIdzPQTxiptmbJWKQdxH1C1gJ7E+Bp
	 Kii9XF7bJbIfmdSspAjoaCCV72bn1/hhI+JRd92MeVcGDzkSn1gz+uGR7YE3zVvgdP
	 9hZDH3MSXxT7qqWrcrXeZHWf4juWQ2Wzrt1dd+e3vt87CkrvHCavZOed+BSkaH7ySG
	 X+1dj28Ed2oOQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8619360874;
	Wed, 16 Dec 2026 11:31:21 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id AF17D372
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:51:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A076340C1C
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:51:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id O1Uhnbl3MLwv for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 09:50:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2AA7D40BDB
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::530"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::530; helo=mail-ed1-x530.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=rTIfdnxO
Received: from mail-ed1-x530.google.com (mail-ed1-x530.google.com
 [IPv6:2a00:1450:4864:20::530])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2AA7D40BDB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:50:58 +0000 (UTC)
Received: by mail-ed1-x530.google.com with SMTP id
 4fb4d7f45d1cf-6c2fa8127d3so163529a12.2
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 01:50:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797414657; x=1798019457;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=eoRxclNicrYRVZvGQXORvkmD66IfAkJTX6krYeaOhns=;
 b=rTIfdnxONmaurFtMWE7K4AJC7KBasa6IVUUzZOoFiCs8jN/zU7GigrD+CXUyJ7T5Kj
 rpRqla/rks6ohsNPjarb6te8jF2CSns3QDWWF6/7STqHhqkVJaxtg/YMoqt5dANkZ5Ac
 0s9O0k7+l537CA6RujJkcn4oxAuG+m7pAobQzBFAmoX4Hf1Jmu2ZNznG/zGsSkRt02FO
 TVc4gyTE8Ger0yrmQAHhNLTw3NxUe3fUMh0qAtRnw7D5uZe+RaP0IfKIvlMuDdFmlYAM
 b/VMAts70ru4PmAr59xiuJy0zadiITtDQEYpClVf0G1fcqsS7/T+c/JICc4aYyUB9wKQ
 c6ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797414657; x=1798019457;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eoRxclNicrYRVZvGQXORvkmD66IfAkJTX6krYeaOhns=;
 b=Q2mVwHCcXSG7FdA5jNw3TKep8lc+a7P35nRpK+aEPLGecv+T79RE59EXNUgkQ4ySyW
 Dj1nMHsIULU5Rp6mLVQR4WkPVaBUHzj1ScK+XIp2Qv7ijtUX7JxQ5BXTO2BV+S4ZQhjM
 kvlOv9v/a5QXoWwnaXmj5nEm3XmJ7rOgoNgbOVL+LzeIC/3rS8NqBdyWBn88lQ1FT57f
 F7EXEThyuf8fkXSdBdtUqwWP3zvqjYIxzlEM+r84NHkV3abNCd8gfhu7x64l+bYNmCbF
 qp+BPbAEJWX0QbedfwX6DDUabKNmAhOc8RLNJ6fRks3iHvknxp4ReVPeM2CfQKdwHjhW
 1v4A==
X-Gm-Message-State: AB4q+uGBvEVNgifBF2zsm/jifNWsZzDQ/Iai+1Wd/UscVyTVpdiZLubJ
 Y6l0Mi33KnD39Rnj6JYzQ8Z8E/mO+0x+jTiVEU63lVlnea/DeFHVtSTGPBOul4b/ZGkV2lR0nZX
 vpTU0
X-Gm-Gg: AZFdTZeo/JXEIh3NTBRDelGpJbd8SQeV/7exY/fwQs3po5PouAZXBdgK8ttvGfi8j8K
 NVnPiTvrjSAPAeFEMgXSfhPm49EEOiqpOkivzY9ZTtt6x3LxZltcMy53VRJzPnXFhn7EoGtDSkL
 VdDGwJv3LbHPOTtv/NeZk2aNnRsKOLHEIvjBoG4fQ58Sx3jQxITGaKIZ/rUdH07zcGSYlU5usw3
 OMsWW8MRgROirQn4WSi9ZhSXF2IkHY+Tv8cosdgzqqlumn+n4Yf791CwZJymyvgOgFKhkyfTK7q
 /12PQymaCspJnXjhfQa8gUDEYorlD29wjqIzAbRUtCEVT+cqC0uwdw7fvuGHjMOJXNt1YeXrxpg
 SUsxGC0KlUcUleDuqIiAvESqaab9HQGgUWUaCGGF0IDCQFA3VMKB3pi7v2SHRlq3Xw3ENl8OsiO
 T3icz1OC1542vHzx3+gdTs8akeQTHjSalFPcBREt7M4tZZablf3USQGNKuLQQ4X2nI1n69ON16A
 1z9GvsD9KMzO3ZsBtvwUgZ2yw87SB/F71TqAOZIUMGETA7nHvVHHwSiWXkmeV8fTobIKIPKR/qZ
 ZRWHtSLfGbXDstE5Zl31dzzuXi6r3y8GqTMoC/Jcqd+HW92e8jfBu6zZUX8+BQOyXmZoUF9se1X
 dsVde1VqDk9oKhgjdri4Ac2MKPuO9Otc=
X-Received: by 2002:a05:6402:325c:b0:6b4:602d:f1f2 with SMTP id
 4fb4d7f45d1cf-6c931ea39c6mr1445840a12.3.1797414656643; 
 Wed, 16 Dec 2026 01:50:56 -0800 (PST)
Received: from monster.taild06a60.ts.net (c-85-229-7-191.bbcust.telenor.se.
 [85.229.7.191]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c805c1d950sm1645429a12.21.2026.12.16.01.50.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 01:50:56 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: marek.vasut@mailbox.org, trini@konsulko.com, ilias.apalodimas@linaro.org,
 michal.simek@amd.com, lukma@nabladev.com, alchark@flipper.net,
 jerome.forissier@arm.com, dlechner@baylibre.com, anshuld@ti.com,
 sjg@chromium.org, Thinh.Nguyen@synopsys.com, mkorpershoek@kernel.org,
 love.kumar@amd.com, quentin.schulz@cherry.de, s-vadapalli@ti.com,
 Anders Roxell <anders.roxell@linaro.org>
Subject: [PATCH v13 00/63] usb: dwc3: part 1, reset and import from Linux v6.16
Date: Wed, 16 Dec 2026 10:49:12 +0100
Message-ID: <20261216095016.1971946-1-anders.roxell@linaro.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 11:31:19 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This is part one of two. It resets the DWC3 driver and imports it up to
Linux v6.16. Part two [2] follows right after this one and makes the
tree build and work again.

Part one on its own breaks the build for every board that enables DWC3,
and USB gadget stops working. That is expected. The two parts have to go
in together.

Part two lists the boards that were tested on hardware, with both parts
applied.

The driver was forked from the kernel v3.19-rc1 eleven years ago, in
commit 85d5e7075f33 ("usb: dwc3: add dwc3 folder from linux kernel to
u-boot"). After that almost no kernel changes came back to U-Boot.

Part one is three steps:

1. Re-import xhci-ext-caps.h from v6.16. Marek asked for this one to come
   first, since the dwc3 imports build on it.

2. Restore drivers/usb/dwc3 to the v3.19-rc1 import. U-Boot only files
   like dwc3-generic.c and samsung_usb_phy.c stay.

3. Import the dwc3 directory once per major kernel version, from v3.19
   up to v6.16. The last two patches re-import epautoconf.c and
   udc-core.c the same way.

Each import commit is a raw snapshot of that kernel, on purpose. That
way you can see what came from which kernel version, and compare each
import with the kernel release.

The branch has both parts [1].

[1] https://github.com/roxell/u-boot/tree/usb_dwc3_sync_v13
[2] part two, subject: [PATCH v13 00/33] usb: dwc3: part 2, make the
    resynced code work
[3] v10 part one, subject: [PATCH v10 00/63] usb: dwc3: part 1, reset
    and import from Linux v6.16

v10 -> v13:
- Rebased on next (673981ba9307). I skip v11 and v12 for this part, so
  both parts have the same version.
- Patch 15 "usb: dwc3: import from kernel v4.11" does not touch gadget.h
  anymore. Next already has 58ac309aa8c6 "usb: dwc3: gadget: make Set
  Endpoint Configuration macros safe", which makes the same change.
  Because of that the v10 patches do not apply on next with plain git
  am.

Older changes are listed in v10 [3].

Cheers,
Anders

Jens Wiklander (60):
  usb: dwc3: restore to original v3.19-rc1 kernel import
  usb: dwc3: import from kernel v3.19
  usb: dwc3: import from kernel v4.0
  usb: dwc3: import from kernel v4.1
  usb: dwc3: import from kernel v4.2
  usb: dwc3: import from kernel v4.3
  usb: dwc3: import from kernel v4.4
  usb: dwc3: import from kernel v4.5
  usb: dwc3: import from kernel v4.6
  usb: dwc3: import from kernel v4.7
  usb: dwc3: import from kernel v4.8
  usb: dwc3: import from kernel v4.9
  usb: dwc3: import from kernel v4.10
  usb: dwc3: import from kernel v4.11
  usb: dwc3: import from kernel v4.12
  usb: dwc3: import from kernel v4.13
  usb: dwc3: import from kernel v4.14
  usb: dwc3: import from kernel v4.15
  usb: dwc3: import from kernel v4.16
  usb: dwc3: import from kernel v4.17
  usb: dwc3: import from kernel v4.18
  usb: dwc3: import from kernel v4.19
  usb: dwc3: import from kernel v4.20
  usb: dwc3: import from kernel v5.0
  usb: dwc3: import from kernel v5.1
  usb: dwc3: import from kernel v5.2
  usb: dwc3: import from kernel v5.3
  usb: dwc3: import from kernel v5.4
  usb: dwc3: import from kernel v5.5
  usb: dwc3: import from kernel v5.6
  usb: dwc3: import from kernel v5.7
  usb: dwc3: import from kernel v5.8
  usb: dwc3: import from kernel v5.9
  usb: dwc3: import from kernel v5.10
  usb: dwc3: import from kernel v5.11
  usb: dwc3: import from kernel v5.12
  usb: dwc3: import from kernel v5.13
  usb: dwc3: import from kernel v5.14
  usb: dwc3: import from kernel v5.15
  usb: dwc3: import from kernel v5.16
  usb: dwc3: import from kernel v5.17
  usb: dwc3: import from kernel v5.18
  usb: dwc3: import from kernel v5.19
  usb: dwc3: import from kernel v6.0
  usb: dwc3: import from kernel v6.1
  usb: dwc3: import from kernel v6.2
  usb: dwc3: import from kernel v6.3
  usb: dwc3: import from kernel v6.4
  usb: dwc3: import from kernel v6.5
  usb: dwc3: import from kernel v6.6
  usb: dwc3: import from kernel v6.7
  usb: dwc3: import from kernel v6.8
  usb: dwc3: import from kernel v6.9
  usb: dwc3: import from kernel v6.10
  usb: dwc3: import from kernel v6.11
  usb: dwc3: import from kernel v6.12
  usb: dwc3: import from kernel v6.13
  usb: dwc3: import from kernel v6.14
  usb: dwc3: import from kernel v6.15
  usb: dwc3: import from kernel v6.16

Jerome Forissier (3):
  usb: host: re-import xhci-ext-caps.h from kernel v6.16
  usb: gadget: re-import epautoconf.c from kernel v6.16
  usb: udc: re-import udc-core.c from kernel v6.16

 drivers/usb/dwc3/core.c           | 2961 +++++++++++++-----
 drivers/usb/dwc3/core.h           | 1087 +++++--
 drivers/usb/dwc3/debug.h          |  432 +++
 drivers/usb/dwc3/dwc3-am62.c      |  424 ++-
 drivers/usb/dwc3/ep0.c            |  763 +++--
 drivers/usb/dwc3/gadget.c         | 4776 +++++++++++++++++++++--------
 drivers/usb/dwc3/gadget.h         |  100 +-
 drivers/usb/dwc3/glue.h           |   36 +
 drivers/usb/dwc3/io.h             |   51 +-
 drivers/usb/dwc3/linux-compat.h   |   16 -
 drivers/usb/gadget/epautoconf.c   |  292 +-
 drivers/usb/gadget/udc/udc-core.c | 1890 ++++++++++--
 drivers/usb/host/xhci-ext-caps.h  |  158 +
 13 files changed, 9857 insertions(+), 3129 deletions(-)
 create mode 100644 drivers/usb/dwc3/debug.h
 create mode 100644 drivers/usb/dwc3/glue.h
 delete mode 100644 drivers/usb/dwc3/linux-compat.h
 create mode 100644 drivers/usb/host/xhci-ext-caps.h

-- 
2.53.0

