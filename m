Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DD8F606A31A
	for <u-boot@archiver.kernel.org>; Sun, 20 Dec 2026 16:50:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SUumgaPi;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gZnWJj2C
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 31D4560628;
	Sun, 20 Dec 2026 16:50:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9_N0y9DY96in; Sun, 20 Dec 2026 16:50:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 48D7F606B8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797785424;
	b=taeTBju7JO+iEuuLqwcEJH4DduC56NZLxCxVb3OPrarNa4qiExpPZfov5KE7806nltjy
	 Hw9fGpsWof8+6wCiFJtWIZnvsjRAl7WD2/kT4JRkfUgzYY6PN9rwtVrzxObWEPiIVrGg+
	 CMfGGR45UJ0ocCxm/qaPVKrG2ReMdrAFFQ+gIYO6Lat4zn1Y73ZgFM0Wb1QJjUrpo78AP
	 LiuTrt+/fNgGEyVzIRXZ04YTQK/xug0fLAZndcs4wvgLDEx5pDu1dFmDQuIfTQvmNH8On
	 hM1upDz4vxAghXU0ZyBk3Q4MbrjQ6Z5jNvk0/9aSpliqu18RKksPkn2rHX4Jpr3u5SA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797785424;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=2c6e0wANuAjmg0SX3GOBGYNgjtmk1TAzQoEYYZt1xrc=;
	b=RUHY1lwABwRGAD7+o2zZQwX7hthHiFCEzGlObef2s9hbxG93wgW4+8M5oN1ER1sV7dV1
	 i/PLVG4O0F2uuR/gy+vC6lJdrLcm5EtjrtyH4RYi1+JpazHLni1eNTG8gjrUh21KAqlcs
	 xWHIyBIlbPnzBznh8upqV9VlA2TTKsZEGP2Ek6BBeaYiZFsf86ielBxy1DpsKlM7K5wyn
	 2lf8aOiQYryGM/39cznlfhttJqR9L4FGRcWKvjL+fGhegvCAuSiki18jJb2WIUH7zbyty
	 Oe+M0PPQ8v7ny7oD8W3USKPB+5ZD0hMihIOp77iXH4YNkrD6k2mk7z0sjZ9WzH00t4w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797785424;
	bh=2c6e0wANuAjmg0SX3GOBGYNgjtmk1TAzQoEYYZt1xrc=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=SUumgaPikCR2DQhyUTeeVZWdm9znAY2ke9QWDNjcyd7d1sTZfyhCqEFM1XIT6YT9T
	 T/uedRbLaqRcbovcJf5ypPpo9OUnEWERJ377Zvhx4q9JrrQrqEFvTDQnc6n1RXmCKl
	 iezwm9gKSXxtK5w7CPmRPbcr/K+inF8nNOtrlkw9p4naSBosgcW2ApZJJT/MoExGJz
	 6Dy1zaV4MbjuvfNGXlq2EvdV4RvptPItbBMgabAkc0nVyFwiPrJ/EE5CeYwWVCS7GD
	 6J9/dSweaDC5wUrUbXG4QGk5VEf3A2eVfBWuAREbbz4yILAPIi7l36W6Z7aF6uZrgc
	 0ss3f/AqgNo3w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 48D7F606B8;
	Sun, 20 Dec 2026 16:50:24 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0C8ACD32
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 11:43:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id F27EF405F9
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 11:43:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JMMi3fVIDW_T for <u-boot@lists.u-boot-project.org>;
 Sun, 20 Dec 2026 11:43:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 17FF7405F4
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::135"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::135; helo=mail-lf1-x135.google.com;
 envelope-from=illania22@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=gZnWJj2C
Received: from mail-lf1-x135.google.com (mail-lf1-x135.google.com
 [IPv6:2a00:1450:4864:20::135])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 17FF7405F4
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 11:43:15 +0000 (UTC)
Received: by mail-lf1-x135.google.com with SMTP id
 2adb3069b0e04-5c54aa00e9bso2655251e87.0
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 03:43:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797766993; x=1798371793;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=2c6e0wANuAjmg0SX3GOBGYNgjtmk1TAzQoEYYZt1xrc=;
 b=gZnWJj2CBYR5ee40lGj0xGaezIw2ErgrLTkVOpq9HX7AjuUBwf/zbUgw0a8YqhSXqv
 MagiJH4uxQxCaWi9jgPcXee9kjMJlc09ZMUjGD8uYUCSJ/iYYunzVroDEQU/S9mhnamV
 ZaGALyb6jrbxXQsNOs3yaxR0b8RAYxkBzvLzGqSR5gaLAY1gm+4uJiTRI9D1MscZNHhh
 9yIUk/3NmknPCiBsuMP3kVr5Y9sxbyhPykfPHdljlGjRSMgwviioQ2Gt0WIRUDE+LSB2
 Rg18YGWBrJehR3MFLqZVP31/SQh0zsmwQ+4Y+dW5KH7yvnrqBTU91Z4JIE4GUdIRmYZA
 SY3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797766993; x=1798371793;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2c6e0wANuAjmg0SX3GOBGYNgjtmk1TAzQoEYYZt1xrc=;
 b=Dp1GT34iuCtFSYgIRHRslTbCr2q1oHes8cKk1WRPWdIIWncozx4brOOLgP9r8mNKro
 16Lqg9449WEtFRIm2fuBnfHbMHdPNyz40qRf5xkdJPoG+3U4BzVCpScXzeu9nhhk1zj3
 eG7uFFYM+LXclGx/tpqgeKFV30aoxIy/iClQrnxLXqyM/TuY1o3UG5wzKh2hlV3erbxL
 gFNSLmhXQhZF6X5A8nGgWgsmPUYXlGndmZLUwkHh3bXVrxj7rgGgL06St//Gm9GYxdIt
 S42x789bhSOXCBBPipC3fEIhCvquUdaM8rxqX4eEL33KPebjYE7rIM/CvItCtGB+D8G1
 n6dQ==
X-Gm-Message-State: AB4q+uHdyoyUHislkpGc5f87hQO8WSpY+ypRg1Vq4l35jPbhEq2KF4At
 FIVIOaoXCGBcEqg830Lmv45OO8CUttu1ySSGodR+dDV1313Qo3KvyxmJCxQGQnEfJrQ=
X-Gm-Gg: AZFdTZeaDT+0AMdOISMWF/IMZPOnzM3fT54c7H/qTVc1BOmCZJj5SAVDwsHWr0wZ1bc
 nO54RNbJnXs+2jUJmnluV2A1Me8TVuTgvI3sDaxufjOXpLFsOC5FblI8WBctelZQxEtZ+DD9PYo
 Gng6ZEWAzvMR+dlH0QMPWXUMEZEwUKwad3QbEFmfrJ45OdCdiKBUCqevH2dgb4h1KuLTwnVSQlc
 /+0F9Cu7YXT16CwUWxxuz1Zf7pgINB0AL4jKGnfeNDCOmYZ5Y6alElb2iifu4yHjY4l0eO+MFNz
 klQsqV25FA4ULH7/I5xFajuTd0CzvJzl9uNx7SRt2RSIC8+ZCsay3YH7rRv+3o9filn3+clgdd9
 oZeCN7Bagq6QGXi9mu7lXgAO9P8p3vj3Yjn8D+CoUIFTNe45kV4pX6568vFTcq4CZnpPGjvK01H
 gsQ6WaFAk3p3+rQythSi20ZAwshHGBc3f/ZLIt8SSY/DSfJxRO34gW8CgZlaLobyREZX14Xw6fu
 B+D0b54AvMjcddzr/rvYSYEmIg0reSwUUEA3ijmoDIM2/nIJ9zO6TCgtxq6V4qVeU0xGvZwS0HQ
 i8cvE8CnUlqU9K7YJbeFVlYvs+7JeGc=
X-Received: by 2002:a05:6512:224b:b0:5c3:a7a7:d896 with SMTP id
 2adb3069b0e04-5c580a39ee0mr857067e87.44.1797766993072; 
 Sun, 20 Dec 2026 03:43:13 -0800 (PST)
Received: from illania.lan ([2a09:87c0:13:122b::29b])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3be4ada2e91sm11405041fa.12.2026.12.20.03.43.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 03:43:12 -0800 (PST)
From: Illia Novikov <illania22@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, ilias.apalodimas@linaro.org, michal.simek@amd.com,
 dario.binacchi@amarulasolutions.com, michael@amarulasolutions.com,
 jbx6244@gmail.com, aford173@gmail.com, Illia Novikov <illania22@gmail.com>
Subject: [PATCH 0/3] zynq: Add SPL NAND boot support for Bitmain Antminer S9
Date: Sun, 20 Dec 2026 11:42:34 +0000
Message-ID: <20261220114237.267034-1-illania22@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 20 Dec 2026 16:49:59 +0000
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

This series adds SPL NAND boot support to zynq_nand and enables it
for the Bitmain Antminer S9 (Zynq-7010) board.

Tested on Bitmain Antminer S9 hardware (V1.0 and V1.3 hardware revisions).

Illia Novikov (3):
  mtd: nand: raw: zynq_nand: add SPL NAND support
  arm: dts: zynq: bitmain-antminer-s9: enable NAND for SPL
  configs: bitmain_antminer_s9: enable SPL NAND boot

 arch/arm/dts/bitmain-antminer-s9.dts  |  2 ++
 configs/bitmain_antminer_s9_defconfig |  8 ++++-
 drivers/mtd/nand/raw/Kconfig          |  9 ++++-
 drivers/mtd/nand/raw/zynq_nand.c      | 47 +++++++++++++++++++++++++++
 4 files changed, 64 insertions(+), 2 deletions(-)

-- 
2.56.1

