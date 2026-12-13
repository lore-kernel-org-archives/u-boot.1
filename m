Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41C76606A31D
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 07:35:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZAET4EK+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sIiLlQPR
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 16CCE60662;
	Sun, 13 Dec 2026 07:35:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y29jQkQU8wfa; Sun, 13 Dec 2026 07:35:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 558E260656
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797147318;
	b=qYgzqVT4t539MoWDX++kaHMTnOrsiPZncXarl1iRvzagtZG3JEw88HSG6K6vLIcRSP9L
	 7KMWhKPtbfe/GgeQb/AuxD9zwYTE9Vd6E7vW41m0VThx2c80lmtrY+d0x9sF6sdD7NWi1
	 3U9m0t4RPvRBPKmCdLxdCrIvO+qGpzbcxqb2Y9Ve93F3J0mpqu3dqBKKnJrQViB1Bb7S2
	 +VJD4Dt+nSdG0mIBmlXCnIrzVu+qfhl4T0gqWWT7/hE2VFtXkcpx+KpM/NBXPhN/Wh2vd
	 oiMEU0V53oVIJPzW0YABVDptOgGaf9DWs6sin+Ihg7oe9W+OjBmd5eECCqJ9fs365/g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797147318;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Virus-Scanned:X-Virus-Status:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Af2P7LxrXI3oRDCFDZnzvv3o6G0cR7ZWXfru43llk1Y=;
	b=kYl8vAk9JvE+PUNtXfmawv3kQ2ckh2WYGKH82nT6GkwE2k2pKWE4nP3TcmuLEzly4bHi
	 8IQvHThUxEFKUifviNu1huzBzBeI30t0K6bTBOZnkeal3UK5XiTfbWZLtHgZ0cMAm7jxK
	 bKcvv7XYlj4DTrKV/rE5rEcymgFrNP8P9vxgtlZuCQcKpaslkhgd7YcWF67IyaUdDH9WK
	 45Nt5YcQJAGXe/l8uq4geBNOrm6l4RgV3fOQdZ+UygfsA68/WXjp6jrHuEkq5y+S2cMWp
	 MWRWfAoWxLExGRKkIekk2oz2vZm3Bw0d0JhPUUHaBlWC1t80jb13ix11h+2eXPR8Pwg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	spf=fail smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sIiLlQPR;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797147318;
	bh=Af2P7LxrXI3oRDCFDZnzvv3o6G0cR7ZWXfru43llk1Y=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ZAET4EK+EGfjRDMWwlysSmaTtg8hkf/QCwKrkkXQ/M1+PRz5Q+Ki07qgVNDvoilrX
	 mCl4/TdM8PNoxt6zU8wnak3R52MVlCTDX7PN3nCaxWCOIXAqK4wzMmCX/WbKHQI30L
	 3IJ5xeBmi2XELM5NDvCvHPf79gGhx0GoWOHDLi1nzwSDH6DrKDEYKR50nqqLFITdVB
	 ktpsCNFkEw20z1X2UjiyfXqLtETAKG0LRYk+QfisDHnWP+hi1w2xPepvEnVUbpOOyV
	 gQABkDkJzVyRHA9YjTVNqfH/lwkBchaNrh1HYJq1M1Aeg6MlGlxmoyCuQa3QnGBwh1
	 aaQ24Ofxk3E/g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 558E260656;
	Sun, 13 Dec 2026 07:35:18 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id DC342364
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 07:35:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C178B60656
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 07:35:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id arG-C0HFuBBb for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 07:35:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6B7F060643
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2a01:238:438b:c500:173d:9f52:ddab:ee01"
X-Comment: SPF check N/A for local connections -
 client-ip=2a01:238:438b:c500:173d:9f52:ddab:ee01; helo=phobos.denx.de;
 envelope-from=prasanth.padarthi10@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; spf=fail smtp.mailfrom=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=sIiLlQPR
Received: from phobos.denx.de (phobos.denx.de
 [IPv6:2a01:238:438b:c500:173d:9f52:ddab:ee01])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6B7F060643
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 07:35:15 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 5BC5E83FEE; Sun, 13 Dec 2026 08:35:13 +0100 (CET)
Received: from mail-dy1-x1330.google.com (mail-dy1-x1330.google.com
 [IPv6:2607:f8b0:4864:20::1330])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 425038056B
 for <u-boot@lists.denx.de>; Sun, 13 Dec 2026 08:35:06 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=none dis=none) header.from=gmail.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=prasanth.padarthi10@gmail.com
Received: by mail-dy1-x1330.google.com with SMTP id
 5a478bee46e88-3282db206d3so5362461eec.0
 for <u-boot@lists.denx.de>; Sat, 12 Dec 2026 23:35:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797147304; x=1797752104; darn=lists.denx.de;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Af2P7LxrXI3oRDCFDZnzvv3o6G0cR7ZWXfru43llk1Y=;
 b=sIiLlQPR4DKD4utbJEo6R0/5uzdHPX8z7aZwua53E9G+jUysa+3ZfEaIhVEAUdZ748
 99NcaeVn6txSq71jHzCEaMd6MasKim16tLns2Wza06IOftIZC5VhT0lsPnDPihFABBVL
 t5oHqB/aVOIThZJwx3/7WN5h5areR6rquCjCDon9nc9Lxmsv3pMS7s2SL7LbXF8iwRC3
 s5K1vjd1Mw5j5rSUuSto2MunUW1rOt+T0XXXGD1EaECz7v9qVH/1YBMcTF5QEcuKdOPS
 sjue3AJT0LC2ol9AU+mwEmiMYHe8fJ1qv4clQFBT+Qq+66xPfgzfy8h+yvKX8Os2KqAm
 ExXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797147304; x=1797752104;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Af2P7LxrXI3oRDCFDZnzvv3o6G0cR7ZWXfru43llk1Y=;
 b=aH6NOB61V+EoIhEZeCMJV2e9GPEbXqSygcJNhmEgPsRrxPRGG3dzn/XsVn36n/JcZd
 bkG7BkDIpDvCFkmnTBtsmjPj3u1fNhoIHRcax+Mcy7yy4W9zNGWjDp7qCLLHUlVp1cHb
 B+PunR550q1ASqpXs54vaueD5BuXvP6OML+YGVoaoVIRhU+FV0FBqHBXCmYJGc7qRE5/
 70KMPWTN1HFYHk1LKwdbnJxnvIeMVNex82dXWiJu9rH1WdaE0FX6OZite75i9S5qCOSu
 Sfvx98jonAr2N1JXJ4WinKf7o09Y8Vqj5MaUtETtYA7vuuKQKRh0A2vVNd4JfI1NREf9
 eesQ==
X-Gm-Message-State: AB4q+uGOPD/VMfbUwpKK8cOmAEFWJSGQKrrpcIq2IxneMzCkGziC063P
 XopDVLhr9yYHmmkTkoNHoYg/a1K52LyAczJouwb479bVjBuHfvjfbvknJ2SQ9w==
X-Gm-Gg: AZFdTZcFZBHNPqhS+bCKVQWPvAeqGnsSPG2FkkWMJ/GCd51bR8xXEOIc4UbB+IAsrnT
 RS3W+P3Yfwfm6aZvZwGhRfaFGzqLyTiGa9E5bYtbgJnhmIHwLLnmIZcVZn4KGMJ8cQ6z3+xpvlf
 B3/526h2H6SEU/3VhJWhgs35J5BIIJXfODQB8NUsJFyyCrlyR3YostBOVWL9+njRi91x2emGbCU
 0MP8nujIOXAKAgZXiUadSEV3r7/r8fKVJ7iAmlVdPbHccdfabMEuXyFJqwzQ1alLlaxUEgTIQ8n
 fwulgAhaaw8Ge+7nOsHWVcyznH38e3c38CDvggFpQCmcbTVIkY2IMpd8lzn4C993mIXddGeD6bd
 drjdwrPmsCwalsmp5WpfyAy146uv43YP/Yiu29dHmJFxiNE1MadvARVhPhKFGa5OXcMMQ3Y6cbG
 2zH0tOVsLf9jSmB73m3CmEBjI3rVNNzDFLAEDwT2KfJtKyiMgL3/ZKdbBGalwlD9ycV841RARuf
 /jWD0jQHk22DmXEZyaZGM2qj0aOuktQH6M8QMVXspEM0kEvlakx2agCwxaD0OTOtdhZbMcAeCIf
 sXg2+3Bv2cEWT0LHjrSaJxIlnZpjFH3pk7C4Jy7mIVLWBtLF
X-Received: by 2002:a05:7300:f10a:b0:386:ad3b:a48a with SMTP id
 5a478bee46e88-389fc7ffc2emr3292071eec.5.1797147303385; 
 Sat, 12 Dec 2026 23:35:03 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f758e914sm18335636eec.4.2026.12.12.23.34.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 23:35:03 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: u-boot@lists.denx.de
Cc: ryan_chen@aspeedtech.com, chiawei_wang@aspeedtech.com,
 BMC-SW@aspeedtech.com, joel@jms.id.au, trini@konsulko.com,
 sumit.garg@kernel.org, maintainers@aspeedtech.com,
 Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Subject: [PATCH 0/3] misc: aspeed: add AST2600 BSRAM support
Date: Sun, 13 Dec 2026 13:04:29 +0530
Message-ID: <20261213073432.118642-1-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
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
	MAILING_LIST_MULTI,SPF_FAIL,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AST2600 battery-backed SRAM can retain diagnostic data across resets.
This series adds the U-Boot hardware-access layer, documents the
protection/payload resources, and adds the B650D4U allocation.

Testing:
- ARM32 U-Boot build with GCC 15.2.0.
- Device-tree build for ast2600-b650d4u.
- Device-tree binding check completed successfully.
- Hardware behavior was previously exercised on an ASRock Rack B650D4U
  AST2600-A3 system using the separate integrated diagnostics image.

Prasanth Kumar Padarthi (3):
  misc: aspeed: add AST2600 BSRAM driver
  dt-bindings: misc: document AST2600 BSRAM
  ARM: dts: ast2600: add B650D4U BSRAM allocation

 arch/arm/dts/ast2600-b650d4u.dts              |   8 +-
 drivers/misc/Kconfig                          |   9 +
 drivers/misc/Makefile                         |   1 +
 drivers/misc/aspeed_bsram.c                   | 155 ++++++++++++++++++
 .../Bindings/misc/aspeed,ast2600-bsram.yaml   |  44 +++++
 5 files changed, 216 insertions(+), 1 deletion(-)
 create mode 100644 drivers/misc/aspeed_bsram.c
 create mode 100644 dts/upstream/Bindings/misc/aspeed,ast2600-bsram.yaml

-- 
2.47.3

