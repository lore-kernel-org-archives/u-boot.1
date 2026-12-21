Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C43F7606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 00:53:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=iynzm+xp;
	dkim=pass (2048-bit key, unprotected) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=YDiIcbuW
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8D73460608;
	Mon, 21 Dec 2026 00:53:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jxRx5N0wYwm4; Mon, 21 Dec 2026 00:53:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D6CA160612
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797814437;
	b=YvQr4XAl2mYkDVvt3nKvFPW5rcqmFXz+rita3RcGptlPYF3CPAWT36aR9noDLi8NcoPk
	 U+/RWPy/WwjTV5e1+XVlz6PCIeppG24RMNL7MLMbTW4lbuIQftdQ8Lw1+B+qKvCwOD8a7
	 G+6xqWxTMcbIcMnyFjeHZItTucxK7C2KqFTvJJcq2x3Ce16aCxQL4OPzfZf4+uuMFl2jj
	 hx0m3LGNtKxdVLUpd8yglX+IPcf8rba71l5z/1DXoHwD2R4ePky98a9A8g7b7jC+NI93e
	 6GNEmaPqUvsLrTHIHP4tYyDtkmlQWkMgI9kjsqFbnEtC1iyGZ3UUYPR7ycUqPG34YoA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797814437;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=+x1HS64t2yHFqJWAIP1W6zxzzYWL5yvhj2s6zAPa0lo=;
	b=ICzmkSNXxSlX33mRk6c1sKEj/frUvQ1AZDw7yBq+36eBUFQIoNhLMUG3Jo1iVfnmohDM
	 w9dMgukwWVtRPisc1wGQTIrEIQCUzFXYJ3313ug2hJgBNY+1PF5/iVMehO8icswZwJ/NW
	 LlCWFLTSiU4nB+G07scI9huoRRuIJsbPmv/Kil0YRzfFy+fSJl6+/HHRET5AJjPoRABFy
	 0XeEef88juJ1gZtN5JwdGKj/41qDyDRgVzidAiuTpu++siR5EZHEtI3L2m3bW9WW3DvCw
	 pV2ih+QQJC4F4TwaMfCDNaDG2I4gSVBcybJWolba2EkGDsqbp8RUkKXJYoEjTznVaYQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=oss.tenstorrent.com;
	dkim=pass header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=YDiIcbuW;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797814437;
	bh=+x1HS64t2yHFqJWAIP1W6zxzzYWL5yvhj2s6zAPa0lo=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=iynzm+xpkJHl8ER73PiDsRB2XUkj74Oqo7r0Z/Rij+XnkNG10O/NX1PuBpeJP3y/3
	 3OLGlE6e1/tkT4O2ZVwWHr2JyVm0+sg8DCHouQw9eWM9EByRyhjfQGtQQKKOPjvakS
	 GboXTougXtCkiZ8MrsnDio9RXpOUn8dPmDJ9Nj+EzOCiLH/EzZPhwoE+1oKRMjkoq+
	 ZeugDzG0lLhyh8w+IwyeJrxKezEDjpsNJ16J8vsqLrDPqnXefkCXtctIFDg8FSgfAb
	 bNFiiC8EUdbACuMDxo45yhcNg6jbTOcsM999zt0/RkUmmpS9EsiMA/hfK2dFDRQ1b1
	 9A7CU/9f3XCBg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D6CA160612;
	Mon, 21 Dec 2026 00:53:56 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5C5F92A8
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 00:53:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 42D7560612
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 00:53:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kDdi_g0BIo3L for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 00:53:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AC7B060608
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::b132"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b132; helo=mail-yx1-xb132.google.com;
 envelope-from=asrinivasan@tenstorrent.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=oss.tenstorrent.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=tenstorrent.com header.i=@tenstorrent.com
 header.a=rsa-sha256 header.s=google header.b=YDiIcbuW
Received: from mail-yx1-xb132.google.com (mail-yx1-xb132.google.com
 [IPv6:2607:f8b0:4864:20::b132])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AC7B060608
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 00:53:53 +0000 (UTC)
Received: by mail-yx1-xb132.google.com with SMTP id
 956f58d0204a3-68081eb31cfso2737554d50.0
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 16:53:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797814432; x=1798419232;
 darn=lists.u-boot-project.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=+x1HS64t2yHFqJWAIP1W6zxzzYWL5yvhj2s6zAPa0lo=;
 b=YDiIcbuW3G9/26ReNIQWwzR2c0aoMQ+o1Yhk5sdRt5feGsRqIy92tAqtGF2QSd0Zn1
 IZmZ5jO77MyKOtfDI59l1WSs/c5iwdY+37/DM8qVIERLSXDVFe68KYu8oXdNmQVNoJOD
 FqI1t1JD9VbMool/sMmnrvZAXeIk5VwsPEpjmR2cX38b3SRamvtGMruqoQVHyf2BY6sy
 KMz76oW7240k+1+qnKaEtG8nXjPQFWGVrlNdzU42R6U1wmYetxz4QU7ncMVSrr17pdmH
 2TeuaolHSWHMhpQHuvwEg0MzNILYnCfBc7KIqUh+IBibILUH01TnBrkRGe9KPcT9b98J
 KCuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797814432; x=1798419232;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=+x1HS64t2yHFqJWAIP1W6zxzzYWL5yvhj2s6zAPa0lo=;
 b=B6pRHT4ieHGtDSieWM5jDZlF5TmS0m6am+AxWrhwXNPpN86WFoDPa120TVwIjLI9Wp
 D0prVwdEAnwntgtlEVx2ncOrlZWNFk4UtNx5N69Zl2HZDtwbyGin7lZj6meB+pHyrJ85
 f3mN6Otb3oQFtfaB9wctIK20dI6MLZiLfpN0ncFoYWgzjWm60RMDlQ8qzgCqoFkHed5g
 gDxQH+zMtmH7ewRwUxLopkubLAiqlmSma9zZ+uzlQ1xMBzXCDycxa3GD5FhV4tNDgk7p
 u+qyNQHYliCdWQLzxdJPKkTND6FgpARbx5nHbdc6CsBat1uuqjs1tofpr8qlOYPg+Lr0
 NECw==
X-Forwarded-Encrypted: i=1;
 AL+hErGi88st3pH/vUDs++V4xn5b7zwOtmf5s9cJfXX7xXCTHIEjyBPuO+y2M5dorEAiIP5VrbwAPWM=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFUm3zz0dbZ1J1QAo3QJK3tw7EaEtU3/yjC1aFPmPYbZP7oejeu
 qT1gn0Pc0Clw4YVYqAT1uzpFQgs6MAM+hHxiUU+6JzFhjkTcv9eCx4ngo7Uh1suTrGU=
X-Gm-Gg: AZFdTZcXDzx6buC/bebvRHArMJSp5l61/9b7+0nkMmdzfExhPDDMOTeHI2tPa+a6gLu
 lhb23dHMgH2aj8g8B20Pw2EW+aMNdaEdhaaN+IyDzb6nDwYC/dEPFgVkjp4pDqLANQcfw7Bc6Tq
 KlAsWevCkpge0FyuFY3dfBXNiIqgoWX+ONCsQX1FXB25HrPC+2vJR7+RkowrZAZtPcHrGPapELe
 iD08+GksrT3ZKaTC0oHahPDRQEsi51UAKz6LwFro658ZYgqoETPE7zC4kdvIT+cw8Bgld1ID4Xu
 AhnvAVa4tysMS99zk/FxhM6KZjt5ISSWGZa0FfPIq+jmJk9WfMZxSrCRDwd+utFPxmW4iGOw/R0
 gag4BpE2iCH/hYNZxVlDBCHEvluKV9A4vwtoNsllDM+w9ts5Fue5pbuLBuvmcaE5s6MJDOn2Y7X
 /lS4YobMMOw9BszVtblyljp6YvHGiKHD8xvUPr9/OfNb4aqVMEDuaWBiIz+jAkudcsfpbKmbIjU
 DSfz34n6xbpYz8GTMnNLYYwUOUP9oe2zm4eldgUT9spB8BmHOrbBjJ64+OWGjUQaXKV4aupPPAM
 UK+o+cP/tcFmEShZfi+YpWrZ3bxbrL7VU0JxrqkOd5eJa0As0TH/MoTLgul8gA+SN9USaVSXV75
 9Epm1axTbpCKoJ7ftE2AVoASumZn2NvRiTO43H8nTbOSM71hwDR0=
X-Received: by 2002:a05:690e:4584:10b0:67e:cb84:2eed with SMTP id
 956f58d0204a3-681da001bd4mr949108d50.109.1797814432081; 
 Sun, 20 Dec 2026 16:53:52 -0800 (PST)
Received: from [192.168.2.129] ([2600:1700:220:59e0:2edd:6d24:e1e2:db5a])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-681d94d6818sm2328790d50.16.2026.12.20.16.53.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 16:53:51 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Sun, 20 Dec 2026 18:53:29 -0600
Subject: [PATCH] i2c: k1: fix null pointer dereferencing when debug logging
 is enabled
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-k1_i2c_fix-v1-1-6f45d6dc2659@oss.tenstorrent.com>
X-B4-Tracking: v=1; b=H4sIAIh4KGsC/yXM7QpAQBCF4VvR/LZlRz5vRZJdswyFdpGSe7f4+
 Zw67wWOLJODMrjA0sGOl9lDhgHooZ17Etx5A0aYSsRITLJh1I3hU2Cb5CZWncpMAf6wWvLzF6v
 q325XI+ntLcB9PyVVF2xuAAAA
X-Change-ID: 20261220-k1_i2c_fix-2a58f3bdb7f9
To: Hung-Chun Tseng <alan.tseng.cs@gmail.com>, 
 Guodong Xu <guodong.xu@linux.dev>, Heiko Schocher <hs@nabladev.com>, 
 u-boot-spacemit@groups.io, u-boot@lists.u-boot-project.org
Cc: Eric Chung <eric.chung@riscstar.com>, Tom Rini <trini@konsulko.com>, 
 Yao Zi <me@ziyao.cc>, Junhui Liu <junhui.liu@pigmoral.tech>, 
 Raymond Mao <raymond.mao@riscstar.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
X-Mailer: b4 0.15.1
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A null pointer dereference in __i2c_read() and __i2c_write() occurs
when debug logging is enabled in this driver by adding #define DEBUG 1
to the top of this file. These two functions can be called with
a NULL addr value when doing 0 addr bit reads and writes. These kind
of writes are used at boot time to read the EEPROM information and this
causes a crash.

Update the logging prints to check if addr is NULL and print 0 in that
case.

Fixes: 271546fb8e54 ("i2c: k1: add I2C driver support")
Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 drivers/i2c/k1_i2c.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/k1_i2c.c b/drivers/i2c/k1_i2c.c
index e2e4f9e5344..a1ddd4db91f 100644
--- a/drivers/i2c/k1_i2c.c
+++ b/drivers/i2c/k1_i2c.c
@@ -282,7 +282,7 @@ static int __i2c_read(void __iomem *base, uchar chip, u8 *addr, int alen,
 	int ret;
 
 	debug("%s(chip=0x%02x, addr=0x%02x, alen=0x%02x, len=0x%02x)\n",
-	      __func__, chip, *addr, alen, len);
+	      __func__, chip, addr ? *addr : 0, alen, len);
 
 	if (len == 0) {
 		pr_err("reading zero byte is invalid\n");
@@ -363,7 +363,7 @@ static int __i2c_write(struct k1_i2c *base, uchar chip, u8 *addr, int alen,
 	int ret;
 
 	debug("%s(chip=0x%02x, addr=0x%02x, alen=0x%02x, len=0x%02x)\n",
-	      __func__, chip, *addr, alen, len);
+	      __func__, chip, addr ? *addr : 0, alen, len);
 
 	i2c_reset(base);
 

---
base-commit: 901903cd41243df6d3c0a724cfe50d504e87ec3b
change-id: 20261220-k1_i2c_fix-2a58f3bdb7f9

Best regards,
--  
Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>

