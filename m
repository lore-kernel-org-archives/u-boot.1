Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C957606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 14:25:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nKBnQFXu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nHZOPpOe
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E70D480D87;
	Tue, 29 Dec 2026 14:25:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9FYYoU7YqkZb; Tue, 29 Dec 2026 14:25:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5FDC380D7A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798554316;
	b=nqit+jqwDAS7irE1XNJGL/4Qr6rcQ8WY6+H1DzQvHAzEd7AzvRoTubkB3FrbTHzJ0ur4
	 fInW8hE3cbHYnMwrtgM+0g/fkKIDsQt9u36yXUO6hKQ7STVrd4hA7ULAgZD7odV36UhZ0
	 2jfI8yD5NvFpcQQS7jNhhKkZJTCZwDOsiHqCfWxwqwWkQJDkMlo6E94GO0E/I5DICT5Lh
	 k8vPmbbG5eIjlaVya4MQtD1RLiXO0gdN94bmkXtkQ1kjLISpVUNRTuM7T3ouof/9Rig2b
	 q8mr/iw5FMEdIR1Yqe5kWEDQ092vG32mr+9oTc3ayyXdHZhv0FF6YF4S1CD/AwrXJlA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798554316;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Received:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=oxeQnMvdNBGGZTP2gKlB/7y88ocVO/yy173oE0pVRyc=;
	b=dU7M7NAyUmBHg4vJTnXaQKo9Wm4hmVN8dl7H4HtfyIPhZCtIY4kolmYSd82mmhTI57pX
	 y87o0N7slRlSBdhsMWTTJrC/ktdCpduGA7P7cDyPNq5MRYCJhW9BPzLLvax2hDXWelTEP
	 +vLXTny+qNb9rWlGsN9mVSUhG6OdOwG/zhVkimC3y7lfq1ZE/T6PrbPXi2OQgTU7MiVEk
	 QOJ3OG2/fI1hbMvi1vjp89eWtHQ/uuqAcuFzEKtbsyhFGnkeTzkHsLp/MOdXyjEOLjRVV
	 1hgm9E4MztI3aXxem/3jg3yycgFOHPc/pjmVVfUfWfVdOed4gQ1w7eJwv/y9DDCF/EQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798554316;
	bh=oxeQnMvdNBGGZTP2gKlB/7y88ocVO/yy173oE0pVRyc=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=nKBnQFXuGqvqRUsUj7zkPUo2uWnUaMVmowPDK2AuCFboaVIYaXnUwCEFhV/uNKGw7
	 GzD9aOUx205Xn97rjRC7CJMTNp6oW1lydXK2VCUoo6dsQHB+6y4rwsdIf6oDcXWhDP
	 IT6iWtGwBv/1d3aYIxPoqEKBdD2RSElOJbCKvR/6FF2oKXy5KesZ/cKnUbVKrmls3h
	 /BVGEwFXlRdB+EFu70Xck1ULRzKJTNGSpvGbtJIZVjVtPBjR9ske8HcXl7iWGAUjdZ
	 P/ghIvQBe2FlE0NnSB+6OXU+3k7f/tEaAK9veoW2q02v/wCvyjlXYkX3Q0YG7NyAh3
	 PNaymiudnOH1Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5FDC380D7A;
	Tue, 29 Dec 2026 14:25:16 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 79A171A6
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 08:13:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5F9B160672
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 08:13:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pmtgzzxoeOtJ for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 08:13:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 7CA7360629
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::430"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::430; helo=mail-pf1-x430.google.com;
 envelope-from=linchengming884@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=nHZOPpOe
Received: from mail-pf1-x430.google.com (mail-pf1-x430.google.com
 [IPv6:2607:f8b0:4864:20::430])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7CA7360629
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 08:13:20 +0000 (UTC)
Received: by mail-pf1-x430.google.com with SMTP id
 d2e1a72fcca58-8b271e573adso2722359b3a.2
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 00:13:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798531999; x=1799136799;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=oxeQnMvdNBGGZTP2gKlB/7y88ocVO/yy173oE0pVRyc=;
 b=nHZOPpOevlrx/a/QvzC3dtxuukhGH6PsW9Hgha75QbTB+1uikJi+wxsQLQ3G+ztcDq
 DgkUVhn3aLqB3m1s/aO8HY5V0SzUW+XPZHD7Wuxqcg2QLwBuqRvS+0X4a5JHK/zeFRhn
 rVJLYCcsAd+PUhF0o2RPNQyNu5sv3E9G0yo/n80wT4cJmWqH3qHzP17/sF3w64C8J8Oa
 pkrlv04sEhRvIYw8Jo4Bp0pAExtTTXhqVafnJypHpu3uitjuoXlqHVuAlbwGW+y8moLG
 U1/IeA2sFAdKdlocvFBNRXRugbLeaV7PeS9w/YB290dWJbU6guVV5WY6TJyByBCDbAfj
 Xrag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798531999; x=1799136799;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oxeQnMvdNBGGZTP2gKlB/7y88ocVO/yy173oE0pVRyc=;
 b=dXJfo2hXrksz7OMAAMQFWqiSZT1pkKTcBA0SgXspEhm1C62gpvS+WwFJfeT5mnrAh5
 HfiP/46pV4nXenK7QXX8rdHZ/tuU9tjiP9ph+8q7vUTUxdoov4uc1n6wnlJeo3N0nu4U
 De50QJKtj7/V08PxWsPmAYUtS/IGn61D4ToKCWHGqMNteHZhXO88OpkUBUlJbR0juTrE
 6eNKOTK4HB4tCGulev1rjFHgAI/bfBp+7uqvTUVLBEMO5IYOf6AP1Bt8KW+Je5qg+AvM
 GAJEI09xHWU6Px1NcXSExO2S2q3Ifib0xlFdHYwCRuAil88mFmNgPdsp68ZMIwizVu4T
 DC8A==
X-Forwarded-Encrypted: i=1;
 AL+hErHxaJHvlfZ8/PKW8C2s3ijOW14qRF3sgNMM9CerTqx112OnUx5Z5C1rNbGgPKMc77dfWw6ktSI=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFzFVguEcYFUUXLTn+dHoEooS3KqZ5Q0X93AYoTqnU92K+TlQMV
 YgqkR048rwg6rXvCjK9ZkjhWXDZwaVkrMqUlKPQeYvHIwKirO1eX2cnC
X-Gm-Gg: AZFdTZfXkNOqnXaCJTtdOMRwsT6i3wUCpEDLDabJHd0Q3ifzAXnINCdebIe4FV2diGr
 zCUEzRyXbX73dkxtc9Dqtg2tlu+YLgBeRICEA9/KFlzeVyj656PcFCkd/u4vovei6UfP0lbrSQC
 1yNVaAL4E5GT6LaofLnzfuxpn4Q0RMXie4vOIl7c9ZnIa1Ero8lYbC4H7mzIgGuH2qWAsi5uRPZ
 f0cP2KRWcf15YsX7aLFRmND9A6ijJzu4hlrGyIJBj5E+CONZk0Mcur5LR+isJVvdDbM14VjTnus
 uOCn43HaREHxKTz6e0vxZR/DnQkz4syTR5gHAV0jdKTcJRarDvJsUNrZxFy1xd7UPjx95kPMw4E
 3dPUTr0jjj03vCzU19TDLO1lzf700gPP4tDsmLcDJg8HtujYhiMOF9No9sl3uFEl4RkmyzBapSA
 6jGUVKEUl7WbLX0TXdiiVs8nq8GLMXuAJJgNBVZmXCIgb8YOTKw9yumJocdH6/Hvb31GhWnle28
 mxPCgK7aVpU5u8YRb0neZVSpsVRKgt9yzqp9LWHxXYEGCSLYNu7iIiWxGbGzTN1PVqDJmKPYCPe
 hXUGW7VDL6synu1I2dFSSeqsGcYxDyTVe4tDmMA5QGyl/xviJ3lvleN4nBaVNaiXUquVPhco7XT
 ihWPZYmde4+U/5J8e
X-Received: by 2002:a17:90b:4c92:b0:3b3:8094:3221 with SMTP id
 98e67ed59e1d1-3bbbb9d8dc8mr17448314a91.59.1798531999315; 
 Tue, 29 Dec 2026 00:13:19 -0800 (PST)
Received: from twhmp6px (mxsmtp211.mxic.com.tw. [211.75.127.162])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bbd1ef9af6sm19998448a91.1.2026.12.29.00.13.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 00:13:18 -0800 (PST)
From: Cheng Ming Lin <linchengming884@gmail.com>
X-Google-Original-From: Cheng Ming Lin <chengminglin@mxic.com.tw>
Received: from hqs-appsw-a2o.mp600.macronix.com (unknown [172.17.236.67])
 by twhmp6px (Postfix) with ESMTPS id ED80B413607B;
 Tue, 29 Dec 2026 16:13:16 +0800 (CST)
To: Vignesh R <vigneshr@ti.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
 Bastien Curutchet <bastien.curutchet@bootlin.com>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>,
 =?UTF-8?q?Miqu=C3=A8l=20Raynal?= <miquel.raynal@bootlin.com>,
 Alvin Zhou <alvinzhou@mxic.com.tw>,
 Cheng Ming Lin <chengminglin@mxic.com.tw>
Subject: [PATCH 0/5] mtd: spi-nor: Pick 8D-8D-8D from the SFDP tables
Date: Tue, 29 Dec 2026 16:12:34 +0800
Message-Id: <20261229081239.2695753-1-chengminglin@mxic.com.tw>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 29 Dec 2026 14:24:56 +0000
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

U-Boot only uses a flash in 8D-8D-8D if its ID table entry has
SPI_NOR_OCTAL_DTR_READ. The SFDP tables of an xSPI flash already tell
that it can do 8D-8D-8D and that it can be switched to it with a volatile
register write, but this is not enough today.

With this series a Macronix octal flash is used in 8D-8D-8D from its SFDP
tables alone, even if it is not in the ID table at all.

This series depends on "mtd: spi-nor: add generic flash support" from
Bastien Curutchet [1], which always reads the SFDP tables and adds the
generic flash.

Patch 1 doesn't pick 8D-8D-8D if the flash can't be switched to it. This
        is also a fix for flashes that have the flag today.
Patch 2 checks the protocol in use instead of the ID flag for the soft
        reset and the 4-byte address mode.
Patch 3 sets the 8D-8D-8D capabilities from the xSPI Profile 1.0 table,
        as Linux does.
Patch 4 uses the Macronix octal fixups for every Macronix flash.
Patch 5 finds the manufacturer of a generic flash from the first byte of
        its JEDEC ID, so that its fixups are used.

To find out about 8D-8D-8D from the SFDP tables, U-Boot must be built with
CONFIG_SPI_FLASH_SFDP_SUPPORT. As before, 8D-8D-8D is only picked with
CONFIG_SPI_FLASH_SMART_HWCAPS (the default) and if the controller
supports it.

Tested with MX25UW25345G on a Zynq-7000 board. Erase, write and read were
checked at offset 0 and above 16 MiB, and the data was read back again
after a re-probe.

With its ID table entry removed, the flash is used in 1S-1S-1S with [1]
only, and in 8D-8D-8D with this series on top. It is also used in
8D-8D-8D if it has an entry without SPI_NOR_OCTAL_DTR_READ.

Linux also finds the flash after U-Boot used it in 8D-8D-8D, with
CONFIG_SPI_FLASH_SOFT_RESET enabled.

[1] https://lore.kernel.org/u-boot/20261202-spi-nor-sfdp-v1-0-7da74b91566d@bootlin.com/

Cheng Ming Lin (5):
  mtd: spi-nor: Don't select 8D-8D-8D if the flash can't be switched to
    it
  mtd: spi-nor: Check the protocol in use, not the ID flag, for 8D-8D-8D
  mtd: spi-nor: sfdp: Set 8D-8D-8D hwcaps from the xSPI Profile 1.0
    table
  mtd: spi-nor: macronix: Use the octal fixups for every Macronix flash
  mtd: spi-nor: Find the manufacturer of a generic flash

 drivers/mtd/spi/macronix.c     | 17 ++++++++---------
 drivers/mtd/spi/sf_internal.h  |  1 +
 drivers/mtd/spi/sfdp.c         |  7 +++++++
 drivers/mtd/spi/spi-nor-core.c | 27 ++++++++++++++++++++++++---
 drivers/mtd/spi/spi-nor-ids.c  | 14 ++++++++++++++
 5 files changed, 54 insertions(+), 12 deletions(-)


base-commit: 76e22b74997a8346a8b63cb51d92fb73041d01a3
prerequisite-patch-id: 65ee8386212b83a53f985cfa5e9b4f6a76752a93
prerequisite-patch-id: b600fd93d4b52b20eb1c3ca66effc11b1d68631f
prerequisite-patch-id: bb6e9178042f5e908bac45c4471e9eccf344a2e6
prerequisite-patch-id: 4e913e1cf4205169ddbfa246939b00295a1313e4
prerequisite-patch-id: 1426e8ff0e3e052b4d95262fd41caa2cf3014d8d
-- 
2.25.1

