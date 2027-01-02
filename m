Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72D09606A683
	for <u-boot@archiver.kernel.org>; Sat,  2 Jan 2027 15:31:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=px3401GJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cQMYk/UM
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E7B6F8075A;
	Sat,  2 Jan 2027 15:31:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zEwXX3TSPq_X; Sat,  2 Jan 2027 15:31:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org AFEB880880
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798903904;
	b=AfIfldCT1XhJmMgWYbkIUx9+991Uooclp0OrOUEsi6QCnQYuZ+2+qOp9y37AoPQ+FC/q
	 wem2/QFhAlaDPoYVZK6xYl4X6USnxHqI6e1OcKPP7KM1Ed6dkECNxCNGqfYT1xAXXxdSP
	 ecd30kLxsVHIi5aWumTNbqUlmDDWYjje6PSoR/riWXKBNscASS+lrR32w2JwQm2OxA+Ig
	 +bKZ1n2LtbqKW/ZlpsdeKIRnr9jq5Ct8tBH+IYCeYwMg7/oShmpLRG7yx8qaGap9/jCQP
	 s7y2q3vNBNe7cCxWrQ2HzmStre3860ldgjeMmmAwOgL6gysPMrcth7UjXRq/AGTFMjA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798903904;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=qrDlPMA/iNOUzOCyFHUVFRkCZwc9p8layTwMb5IpF6Y=;
	b=UeXoFpOuWtlW247UnEMd506xgQKLwgGpDni1hjIA0pUeC7u+XhZRj9m+pOBvV7qt/PwZ
	 3S8Cl4OYHrS/UG43TvTufkTGZ1orxUMMPLSO5hvIWH1Kp+yKG9LXhB4sVzFrlvJRrykdj
	 4WTHJYGG6Rl8LigimmVpQ8Um2j3HgyfqxKQZIlmnGwX5iAOLm2dAyPpYWkYmX98oGxiRt
	 VbqrQJFxip8lVXSrMt8+iQR2LCZhFgb6tnC62VdXsmhscruN9hxij2ZCoAemcelIW6BSU
	 smRFGXO2xuIi6TBSp/HJD1HY5GNOuiHY3CrW5cAp9PKEfoiNMNviZNtONYtAzZ2KjEQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="cQMYk/UM";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798903903;
	bh=qrDlPMA/iNOUzOCyFHUVFRkCZwc9p8layTwMb5IpF6Y=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=px3401GJVaJlrPnvSTcSn71vPQaa1sWR39wbP3osHgBAtevWLHYH20INbAfHwugqo
	 igo/F/6FZ4Fpyrd0V+zFLoYGgem7ShRfoH8BpdZdOTLYzjPA6TGEcG4jBSeWBnyNGP
	 NfljPw3Rbah7D45Y7OfNgAQm216KwjbNHV/LRtg63A6eZSNAsjBp+jSPUs8IZP4lOl
	 sCD8vPmhzm1jEHHoiA5/zrIk4Aor0S49XqbRU1OJT41YF+/Dp5QNhZh6ViZxlCvl0c
	 5ff4DhchzKo8T2f+2yrwI7keSfk2XJW2Nsv2aC1nMbkGIPx6S55o7O+v3pl35sGYyQ
	 KIJNq4sn514wA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id AFEB880880;
	Sat,  2 Jan 2027 15:31:43 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id C6DB11A6
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 14:32:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BBC99807A1
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 14:32:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NEw2iyDXs7YE for <u-boot@lists.u-boot-project.org>;
 Sat,  2 Jan 2027 14:32:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 09E6480766
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1335; helo=mail-dy1-x1335.google.com;
 envelope-from=daoen.zeng@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=cQMYk/UM
Received: from mail-dy1-x1335.google.com (mail-dy1-x1335.google.com
 [IPv6:2607:f8b0:4864:20::1335])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 09E6480766
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 14:32:42 +0000 (UTC)
Received: by mail-dy1-x1335.google.com with SMTP id
 5a478bee46e88-38abd922fc3so15112608eec.0
 for <u-boot@lists.u-boot-project.org>; Sat, 02 Jan 2027 06:32:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798900361; x=1799505161;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=qrDlPMA/iNOUzOCyFHUVFRkCZwc9p8layTwMb5IpF6Y=;
 b=cQMYk/UMyS9l9YVn8XzKyKEll5LjgEirmg2HbA8ULSA9vNmTgET44FlQ5KyMfWnjJs
 3q/syb03BENOo9ZC3RpjkbL1uWoeu0b5ODVfR+y+hC9sjwUKDb1272b3AQq8JoxXeapM
 rZdm4r2jjhhUdA4Ee8k/rIx4wR2X+HzZ7rDrtFpux5fUdBTyAoKI279ngfBevNGRIfo8
 Tjiy/6tmFbDnkYH0Ei/l1Sl7HmwC2IUdrX29JKsq4nV6kXoRorED3b2GCNyNzXhIMbER
 NVhHVdTJCDRNZA+hVprY2a3hwAohBtFEW/SanCTkjNSzq01r3GYsXWHdZjiXOIPEs401
 advA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798900361; x=1799505161;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qrDlPMA/iNOUzOCyFHUVFRkCZwc9p8layTwMb5IpF6Y=;
 b=UlzO1iFy5dQiLZV/EZlVjAYfh0cSsV9PgWbISvNg2QJZPIl9u8pjoK+Kh76q9c8h+Y
 ThdJzp/erqxDfdY3d049vHE+q4Igf2Sa6iIErDxMcY4BVDfTTGg5LK2Lh5kA2TX32VSR
 X+U5ZdbEmXuK7TNknoR9/16Rr/RH8MHUJqwhecx7bDgcFdODYHD8MobcPbOeVrlX/H+E
 VP+IBsm1qx62X7lG4cJ6HkSUq+KWfuxzt3OicINq4kQBLr2izM11OvtebVUXq6KDdxje
 hAYG0LfPtWoc9r3gaevcUK1TrOLsU2Ylz/s3jI4iQIwdwozfX8ZMIr5ZCRNdKW4qav4y
 jhIg==
X-Gm-Message-State: AB4q+uFOyX3ftpgTPZ/VxoK6iMtlvJth7n/c1ZDiGAYxV/g98ZKKqqjM
 q10jmX6carFUW+WDYiQ1e5o71zV2DcEdgwUYmha/yb9UuUuxPbJHl9sqGgSxRQ==
X-Gm-Gg: AZFdTZcZuGbmpw7OUZOUpg4SUeK4oyXCaRZBfjZ0jktsJwksWM2P2GVxNf5uN6kmBBJ
 7GUMBubytEstht9rPq2hN9zSOKH6/KYFl9vbiDVr46HoKW23mApHZzlqTRW+dZhj2kcQlK4kNOU
 go5U8MxcP7J6F01XnX7upf1kj2xsZJ9akOqejInWHBgBbQIttnl4cqHIZb5xjyARNGWLvIYDUQP
 ISUtV9NdAcf1o9AYOQ8A2Yx/jwtX6f+6Dcdwfjsw1uV5zngAsPB3rvUGgGwPj+5Bx6DIqPKGxhX
 m/YaMeHSDmU7RdoqU7Xl4esVdbv6k7tguHRnaTgwZuIc24163SXUMBph+jyC/e4skLcOwS+Fogh
 y+MLIJhhVHjXpfCV2OCtnOd6EiM/G2/tixPY9PiVZqjL/H3lUhym0T5Ywd8yXFKkDZcYC/CtJdF
 I2Y2Jjlofq3sYXXVY9Bx9hXqw+52nTT3qu+msX9ynNNffKosG409c/OshGKTOSPmzVXogsMa5JD
 9nfgpaFD9nY5OtrRqNM/mexe16HmSRvN8vge4bkGV23VmYaDjgGUTwgy0z4E27YwuBFnz6eOgje
 gCUxmA30lc6O5v8AGdRelCQtuRd6C+tdgj9nD9TAGg91CdrAHvSqpKAGGyW56704a1iGrNBvTQm
 QoCrQHsvHwDPKzSloji/f2Qm4TEveMVQhXw==
X-Received: by 2002:a05:7300:dc11:b0:376:13e5:e8fe with SMTP id
 5a478bee46e88-38b181e7552mr48668600eec.3.1798900361231; 
 Sat, 02 Jan 2027 06:32:41 -0800 (PST)
Received: from localhost (2607-8700-5500-fa9d-0000-0000-0000-0002.16clouds.com.
 [2607:8700:5500:fa9d::2]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15e18c351sm120923375c88.3.2027.01.02.06.32.39
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sat, 02 Jan 2027 06:32:40 -0800 (PST)
From: Daoen Zeng <daoen.zeng@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
	Raymond Mao <raymondmaoca@gmail.com>
Subject: [PATCH] lib: Kconfig: Add the missing TPL_MD5 option
Date: Sat,  2 Jan 2027 22:32:38 +0800
Message-ID: <20270102143238.64914-1-daoen.zeng@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 15:31:40 +0000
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Both TPL_MD5_LEGACY and TPL_MD5_MBEDTLS depend on TPL_MD5, but
Kconfig never defines it. As a result, TPL code that calls md5_wd()
fails to link even when a board requests CONFIG_TPL_MD5=y.

With sandbox_vpl_defconfig, enabling TPL_MD5 and running olddefconfig
drops the setting instead of selecting TPL_MD5_LEGACY.

Define TPL_MD5 alongside SPL_MD5 so the existing Kconfig rules select
the MD5 implementation for the chosen TPL hashing library.

Signed-off-by: Daoen Zeng <daoen.zeng@gmail.com>
---
 lib/Kconfig | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/lib/Kconfig b/lib/Kconfig
index e86548985d8..082bff0c73b 100644
--- a/lib/Kconfig
+++ b/lib/Kconfig
@@ -849,6 +849,13 @@ config SPL_MD5
 	  security applications, but it can be useful for providing a quick
 	  checksum of a block of data.
 
+config TPL_MD5
+	bool "Support MD5 algorithm in TPL"
+	depends on TPL
+	help
+	  Enable MD5 checksums in TPL for boot image formats that require
+	  them. MD5 is unsuitable for authenticating images.
+
 config CRC8
 	def_bool y
 	help
-- 
2.98.0

