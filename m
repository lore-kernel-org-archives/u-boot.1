Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 716FC606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 13:48:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=arlMvzKj;
	dkim=pass (2048-bit key, unprotected) header.d=smtp.mailtrap.live header.i=@smtp.mailtrap.live header.a=rsa-sha256 header.s=rwmt2 header.b=C6YwAbEI;
	dkim=pass (2048-bit key, unprotected) header.d=ksio2124.com header.i=@ksio2124.com header.a=rsa-sha256 header.s=rwmt2 header.b=yDUXPG4/;
	dkim=neutral header.d=ksio2124.com header.i=@ksio2124.com header.a=rsa-sha256 header.s=mail header.b=mryBhcWQ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4AB2C60678;
	Wed, 30 Dec 2026 13:48:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6mqgE1ZhBkax; Wed, 30 Dec 2026 13:48:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 94AD6606A6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798638512;
	b=YTa+qAC7Z1pOEXUx1MnUpJVCvviDV10ybWLPOMJWR8gGppRCTBQ8AuGxlxWUfzMOv/xe
	 gc5Rjv3rSwOXkSK7yt5MZEpsqr9m7TgX9zlqbY6cyrCK8pMyfXbi9ZZ2ohwf0Z42vVUMQ
	 HRrZJYwz4+7S0ga3u8F7EQ2Vl/Kt0NcRTGBXFgOObyJFgDdiMunSS8lPVEVE6XBfn98a8
	 Yv9A6fD7poEl5n8dM/2VYwX8hqy4IxRKJ5OWAYCbUJftNk8F0c1SQyMrIhEK2nqNicLkV
	 Wyps3wkguSTpsHxo7UieZyndcWTnGnHkY7LJ6heBeMg9HE9aYdj8cqAbx6R/ZaXITXQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798638512;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:DKIM-Signature:X-Mailer:CFBL-Address:X-Report-Abuse-To:
	 Received:Feedback-ID:X-Mt-Data:From:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=wAJJ13Ux1NTay/qHOM7Wt5z9DB+eat1d4fyxYT0kh1I=;
	b=GkRhv6Z+q1fPY5E6KF8vtSBMl3A11u25cIsx1TkVk6ZGotevjz/l9nvVVrJ6E0t/D5B/
	 /RjbG9phSGGS8DaN/VW/1XGmy6tmMn+pFkFWem+N0R0LEXSfLvf71a4Z8urRf0488I46I
	 wDpCEJt62E4KKn+4ED+PLtCeEYJzrMwaAaeQPh+ZA8yicfvxI4U+MjgY0m2Hir2PBifLj
	 MRWeTKted+Ar8nukk9DAeNm6sW5Gwk5KwLCp/kmGunASaiFlk9lWnvBHj5FnXhSpPmGFT
	 Bt3mB8WC2cdUQJHyMKJsw974dRDxgYESar4exc4cG+wtO9Kn8kj0o+HxzDCpTgYs1pQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798638512;
	bh=wAJJ13Ux1NTay/qHOM7Wt5z9DB+eat1d4fyxYT0kh1I=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=arlMvzKjSQAdU3rqwxmlDhXmPAP5EN489GY1Dh53c8Y+WyG0ASffQWUNgRok1ALQj
	 ERymO2s6b4VM7llpGmPI/eOY3w4bshHHdIvz0HwjvsUGqVrL7C2DZfGYMQflXTjoLN
	 WZA9vAkk3ppyjvOpRnOU2SoD79GX+EDyTh3vh/+dIDxn+4dh5HJv/tB9m7PeQeQ06O
	 ZPDunv5dYGntaDpjzejg9Jk4eCE4QrTtY6NbEZ/Az0p1swSji8a+wvHbHZHLZT1hiX
	 LOka+X0x4tgChuyJ7ezsTNGVE0Ti2LWnL/Sy3lT1Il8EeDAAsAJbq037qk6aWGr0KP
	 MoXTUc1S8utsg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 94AD6606A6;
	Wed, 30 Dec 2026 13:48:32 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6B138760
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 03:06:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5C851404A1
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 03:06:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6Q0oNL4cNBsJ for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 03:06:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8CAB5403AA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=195.5.115.1
X-Greylist: delayed 303 seconds by postgrey-1.37 at util1.osuosl.org;
 Wed, 30 Dec 2026 03:06:32 UTC
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=ksio2124.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=smtp.mailtrap.live
 header.i=@smtp.mailtrap.live header.a=rsa-sha256 header.s=rwmt2
 header.b=C6YwAbEI; 
 dkim=pass (2048-bit key, unprotected) header.d=ksio2124.com
 header.i=@ksio2124.com header.a=rsa-sha256 header.s=rwmt2 header.b=yDUXPG4/; 
 dkim=fail reason="signature verification failed" (2048-bit key,
 unprotected) header.d=ksio2124.com header.i=@ksio2124.com header.a=rsa-sha256
 header.s=mail header.b=mryBhcWQ
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=195.5.115.1;
 helo=smtp-115-1.mailtrap.eu;
 envelope-from=ndr-4d454060-03fd-11f2-0040-f11e4cf80ad3@mt16.ksio2124.com;
 receiver=<UNKNOWN> 
Received: from smtp-115-1.mailtrap.eu (smtp-115-1.mailtrap.eu [195.5.115.1])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8CAB5403AA
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 03:06:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; x=1798945285;
 d=smtp.mailtrap.live; s=rwmt2;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc:to:from:
 feedback-id:cfbl-address:from;
 bh=wAJJ13Ux1NTay/qHOM7Wt5z9DB+eat1d4fyxYT0kh1I=;
 b=C6YwAbEIRbIgPr4hz07UpfELRcoiNUQa287N7QRCA7lRRajeY9YJ2RygjDRb6H2a3DmhZj5THXT8u
 ovbpFPhzxTN6IWsjbCvpUJqP/SCngirGThaWduYrpNJ7vBcOV2o2r2yM5r7jKpqB6DYxbEaN7PuXCn
 2iRFkLNqMPN8Af2yIGDQFcPUYDKY/2LSyX41EOakFUDi6a/WGR7VQaUd2d4Mt8kivzblYPmIMZ1TXq
 Te5r4AjGnRivXaUrbIjk98qv6oOhKJ7mfvsewNRy1dLwWJYDUZ1WKvpNbRry7p0X/A9NNY+WE+EGOu
 2QxaThR0YuKsagIX4la6OuhSQAKfHpw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; x=1798945285;
 d=ksio2124.com; s=rwmt2;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc:to:from:
 feedback-id:cfbl-address:from;
 bh=wAJJ13Ux1NTay/qHOM7Wt5z9DB+eat1d4fyxYT0kh1I=;
 b=yDUXPG4/GZ2OSZoiszxvp7kYSd2qCeNLq7L3px3dabTZQTOx07MuyYGG70lqnr8rW1/vtVTAfIVjx
 0Q8A/EQh4skyhv7Jm3X+NAXoEOiVdoB2YLUuNszKAgaaa0zt+LunOxRr6izEDGMNsbEmptdW2aTeLS
 C7Wp+ifXMdR/yhXHtLQoshGmkK0dnm8XeznzQK3Qwq0+zB1GH7AXRAb3hC6D5b0amYlER18m0/JSWQ
 qqb6VYyHZXOIbDZfhqcOtuP0cSp5Ie2qh6ubKyoxO0CEzpqI7WxPGe3a10VCAQRfzHUOD/ZhkVb3XD
 2y8ybJC1M+AJWXve1b2f6zEC5yJwJXA==
X-Mailer: Mailtrap/1.0
CFBL-Address: fbl@smtp.mailtrap.live; report=arf
X-Report-Abuse-To: abuse@mailtrap.io
Received: from ksio2124.com by smtp.mailtrap.live with ESMTPSA
 4cc7808a-03fd-11f2-b780-0effee92bb19; Wed, Dec 30 2026 03:01:25 GMT
Feedback-ID: default:1328667:transactional:mailtrap.io
X-Mt-Data: 6lAoXZDz..A9uLRSLVsNvGbxGszyc1jgozrsHeDZGMBsk8vRewBX8RMrN.hyk3HodCUxcaNdvu_uQaOS.ddZKL_j_tlvDQTTitnUdBmgP3_PwHXH4KA8YGThfo8CiBf.dDbGn7ZrmutE5EznPHCt64BfB7KTvEK9h5XWeAWSUKD8WhSC7beluTRePw79Pvj8EMO2c4RBW5a1Enl0BK0MotZmqOWBmPo8zy8Aw7B9ysX.zlYpO7K..JmG_Js--l2qD5bsxpxZ4mx__--a5jDVUWeDjwrMeD3iUOQPg
From: Jack <jack@ksio2124.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ksio2124.com;
 s=mail; t=1798599681;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=wAJJ13Ux1NTay/qHOM7Wt5z9DB+eat1d4fyxYT0kh1I=;
 b=mryBhcWQPqkSkDEbeKvzKu/d5ku5dKIB6BvvGGfNuJUL1BJkatz2fm7wn35jFZu/EF9CQX
 e8aA5V1cp9L4WNlbbs/7wxus02+rH66aF/Qh6W5Hlp46+tN6t07XELTONU/NAOtsiceaui
 ZVUQNPJI1JulC9nPIq8ClEFZ+tYz14tcox9Mi7uQW6bnpECwMCLpPJY+CucMQ9rjAjRLLy
 zEoF+JoJKA+1tRY6n4bN2AkXvaodHARWALNyFyk+B44pZ/lZr+HCfEjCh2DJeqOC8ZulEk
 DkINckcw2Pn5ujoiRA5b2GXZqDGXx7roJ6ydqVpwA+UKalhN/NWCG5O8HiKXvg==
To: u-boot@lists.u-boot-project.org
Cc: Quentin Schulz <u-boot@0leil.net>, Tom Rini <trini@konsulko.com>,
 FUKAUMI Naoki <naoki@radxa.com>, Kever Yang <kever.yang@rock-chips.com>,
 Jack <jack@ksio2124.com>
Subject: [PATCH] rockchip: rk3328: expand space for decompressed kernel
Date: Tue, 29 Dec 2026 19:01:18 -0800
Message-ID: <20261230030118.418535-1-jack@ksio2124.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 30 Dec 2026 13:48:31 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix the following error on a ROCK64 v2 (4 GiB RAM) booting a large
NixOS kernel (Linux 6.18.60) by using the same ENV_MEM_LAYOUT_SETTINGS
as rk3399 and rk35xx:

  Moving Image from 0x2080000 to 0x2200000, end=0x6800000
  ERROR: RD image overlaps OS image (OS=2200000..6800000)

The current defaults place ramdisk_addr_r at 0x06000000, inside the
relocated kernel range. Aligning rk3328 with rk3399/rk35xx gives 128 MiB
for the kernel image (0x02000000..0x0a000000) and 128 MiB for the
compressed kernel buffer (0x0a000000..0x12000000), with fdt_addr_r
(0x12000000), fdtoverlay_addr_r (0x12100000), and ramdisk_addr_r
(0x12180000) placed cleanly above while staying below 512 MiB.

The same problem was fixed for rk35xx and rk3399 by:

  commit 69b73877f02c ("rockchip: rk35xx: expand space for decompressed
  kernel")
  commit ddb3d7e635c4 ("rockchip: rk3399: expand space for decompressed
  kernel")

Tested on a ROCK64 v2 (4 GiB RAM) with a rebuilt U-Boot 2027.01-rc5
image booting NixOS (Linux 6.18.60).

Signed-off-by: Jack <jack@ksio2124.com>
Tested-by: Jack <jack@ksio2124.com>
---
 include/configs/rk3328_common.h | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/include/configs/rk3328_common.h b/include/configs/rk3328_common.h
index bd2bfe29103..808f8e40d97 100644
--- a/include/configs/rk3328_common.h
+++ b/include/configs/rk3328_common.h
@@ -14,16 +14,16 @@
 #define SDRAM_MAX_SIZE			0xff000000
 
 #define ENV_MEM_LAYOUT_SETTINGS		\
-	"scriptaddr=0x00500000\0"	\
+	"scriptaddr=0x00c00000\0"	\
 	"script_offset_f=0xffe000\0"	\
 	"script_size_f=0x2000\0"	\
-	"pxefile_addr_r=0x00600000\0"	\
-	"fdt_addr_r=0x01e00000\0"	\
-	"fdtoverlay_addr_r=0x01f00000\0"	\
-	"kernel_addr_r=0x02080000\0"	\
-	"ramdisk_addr_r=0x06000000\0"	\
-	"kernel_comp_addr_r=0x08000000\0"	\
-	"kernel_comp_size=0x2000000\0"
+	"pxefile_addr_r=0x00e00000\0"	\
+	"kernel_addr_r=0x02000000\0"	\
+	"kernel_comp_addr_r=0x0a000000\0"	\
+	"fdt_addr_r=0x12000000\0"	\
+	"fdtoverlay_addr_r=0x12100000\0"	\
+	"ramdisk_addr_r=0x12180000\0"	\
+	"kernel_comp_size=0x8000000\0"
 
 #define CFG_EXTRA_ENV_SETTINGS		\
 	"fdtfile=" CONFIG_DEFAULT_FDT_FILE "\0"	\
-- 
2.56.1

