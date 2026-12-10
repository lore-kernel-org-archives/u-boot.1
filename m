Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E12C606A334
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 18:20:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=l7DQxFFO;
	dkim=pass (2048-bit key) header.d=osyx-tech.20260707.gappssmtp.com header.i=@osyx-tech.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mFN6x5qM
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 823ED40CD6;
	Thu, 10 Dec 2026 18:20:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HAzsjAlz3HPb; Thu, 10 Dec 2026 18:20:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7578940CDA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796926829;
	b=gPkszpVteFaT3sAYuTbZfmFckV8DVV4J6+h5t1vdoRqA1O5rTSNsYII3ZplwMdDxtYu0
	 Sc5ZEkjV5u88zn8LkIV05CJWduApIClQM4xW61yLYbqjYDJejkiAGhM5QfByvsR1UgA/j
	 +nPTwWKYPk7Yyr4PRB7ukQehmQZexerA1OQIkN/XMBAx+lCvE4qvu9wtFybYZI82nay10
	 zxpbaQZ29OkUb0BTQY5VEFY0QF7wQVPA9eteRWWSwFgF30tHyVIsZUZexILkQ8+yl4fp3
	 ZsIpfqJnK/xMN9fUkuMNpxkkdMDbERqzU9h9FwXyxdj12v9mxWtY+SjEVD5tLlwqULQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796926829;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=IzQaBEqpWs15Bed+xdjcCIIPBqarxmm2B9ctlk/NH1g=;
	b=GVTqMcD4Xu5fKXZE7ia8C1DDLoSPph1OABnQ0+3shrQDShdtWskEWKqhwvo754DvoW5K
	 iZPRknJ73lq+anX9zmGIFsfqt5bwhtRLFDTc7jml8ex7OIv65ta+/2m71QWzxR/K7BKpX
	 FDU/WnbqdY1T9bPYGFLRdsPywwWwuGAckmVEaGofwh9YiGDMx3XudAKblXTCv6Y65AOQ6
	 XvKKq4IEh/tY0oHnwhl+X8CQ770B6ygwl/QnuG/fnE/vpRTtvY92cV/GEypSYJvDsPQpu
	 2CxI4NZP4Kb+UeKpLgvdt072VJGzriIAjh3sLriReWrMHB/rclW0rlHQz5FTtu8TaGQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796926829;
	bh=IzQaBEqpWs15Bed+xdjcCIIPBqarxmm2B9ctlk/NH1g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=l7DQxFFODvZpnt7VFJhChdkG82g0dwrLW9Up2r9wZghoWNMi8/q8z6am8OgOqQ/9A
	 lrEJ3oS6KKVppC9jePqWIcsIajSQzN64O2RsuERVJ8PwjiCkjUQ3XQmnir+eyiAwi9
	 At6jKTiUJzCGBEYpitwhIkVyn3gScqvsTzXeuvICP7mR6BlVWwJnjFjRXEP737s01X
	 yEqUPOFxD2CyRjKzeXOpPM6JlWF4RH96ScsUw3Q9Bk+AIpe9xcPc9UaNzBiCNMfRjE
	 CMQeM2DU/aw5QUGsrUBvvkRhAIgnXotC2USIjG3oTB1Oc2j4gOB1OUbee4WmC1TOqn
	 qkkrzoKhcHmOw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7578940CDA;
	Thu, 10 Dec 2026 18:20:29 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C61E436A
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 17:12:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4AB5280F5C
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 17:12:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TwkUg3kE2C-n for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 17:12:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 33C7580E40
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42e"
Received-SPF: None (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com;
 envelope-from=jpeixoto@osyx.tech; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=osyx.tech
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=osyx-tech.20260707.gappssmtp.com
 header.i=@osyx-tech.20260707.gappssmtp.com header.a=rsa-sha256
 header.s=20260707 header.b=mFN6x5qM
Received: from mail-wr1-x42e.google.com (mail-wr1-x42e.google.com
 [IPv6:2a00:1450:4864:20::42e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 33C7580E40
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 17:12:38 +0000 (UTC)
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-4a34ffd3e39so279f8f.0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:12:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=osyx-tech.20260707.gappssmtp.com; s=20260707; t=1796922757; x=1797527557;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IzQaBEqpWs15Bed+xdjcCIIPBqarxmm2B9ctlk/NH1g=;
 b=mFN6x5qMO0YGKtcfUZmhl+CbgabfIXZ/nfkAyOiBrqE/vUNUH85nCvE1SgWMD999S5
 V7QqjacahX/CPgquIopmW20t2vNlcPcmhgTaH71PCxKbd1Y8zr6w/gtm1+IRULkp1/fK
 3v7kAWEhfvJyQyDrQPwK2xrz7TKbXOMxk2uRH0flMRG/nGNnixd8c4eONN+3ALBK4X4V
 zL4gS7bBmmShkV0VO6ZlzJ7UJdja/lbDvF5NepZpxeUt5pR6E1/2Gwjin78nwZKEU5Nr
 p2YlTukCfRa9FbNJLiuV14MK75oNjY6cEIvYJHO2UCzYHQm+x7xV6qX8JHfUdPnk+hUY
 idbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796922757; x=1797527557;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IzQaBEqpWs15Bed+xdjcCIIPBqarxmm2B9ctlk/NH1g=;
 b=Um5GrVafk31VDW+Tn9fqkc+BPpEbh35q+X4sm3t/fRCD4Zu8VdtKaNgQPJvWSo1AxX
 yM4OweF7fmwhR1pGOk5/EUhVtt+rQLEsaIWRHw5qqkvWHUHECHFAFFOJ7RERsBwBmsG8
 IfLVSu8iTwse7DRHpmzsL3dkHUc5cHgS/iz5v7+rb4p5nBOPxqRK7WIyt6Sul9N6WWtP
 dt7qvR7FB1wK5DtUCE1POEtw+1IWOglzjrXbySOWIg1G+q/vBdzXpkyIXW77PMu2/y4e
 f6k1dRjfJ++ZXeJ3IGZC9KGHetC7o3R5yMxt11AJGSOgMif5p8sp53PCRuKQFWb3CbDn
 75Og==
X-Forwarded-Encrypted: i=1;
 AL+hErGMQ3vOoFm9IAFvRW6goddTasgP94+VwFehE/BXl9IScqnphP/6gaglbWFHzmNFaNhRfYSDngo=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHF/9w92b1VF7+iyEKVjO9mA2JSMVWbrJx1P+bP7Xen5hJjmNj7
 FPuhQzJf8KMxtc7QjMait6Fj9mdKjKZ5Yl+JKDGJ3fhebZHv/kUk4ES/1M6eba+L4KH1plBheS9
 Iku3qwGPY
X-Gm-Gg: AZFdTZd/h65Ts08QZvgKE7jiHrW9WnS/v3CK0CubsR7ATmkOrP853sAP12rr1vmMiGM
 L5wNxW1UYF2gIrkNIvVdo/eSeGICEoQSC8DGi0+sswWRrBpermtd1ArnAppYj06d7Uy534fE1x8
 D/kaVJG1r9MVbcNJ5RWIs7G2PheXqFPreoM3xvfqeZjxQ1Wa+QBENC8WqHxtVdRitQzeCHMG9SF
 wlRBHk7oJhZIXvcEhXsCAnQlg3qJLCfGET2kRMtaeW45Hsj4Kyzh3H/iapOBYUigFXwD+Yg+gWc
 Zmjb12ueB/M/XT8SiBCtksNiPJCAZ8ACoocMint8fcbmvgz72V2bflYI1/ifrwqt8/ouOAvG0N2
 uwtrdEalsR3BS67fcNqF4Tb9F3a3oAuMIcW6kc/eQsyOo7+4QhzBiMyg+1HzdcJkc3SJAwJlsmD
 Q36Que8ysMWQk9iTw9vT0qcu4gLZ/+CMsZ0pRXnBnhDQbNUnChbv9b06Ao9rPgKZCobNWu/274l
 vnfyPDyskA4fDxLOBX+lSMuKB8wVJMSipbmThGqKIe/migqCNd5sD/EHWh2juoUSCA/7+G/1gWW
 4IGZDKy6xLj8PQ7EDZiIlmtiosA9N+f1
X-Received: by 2002:a05:6000:200e:b0:4af:9172:3238 with SMTP id
 ffacd0b85a97d-4e047c1b31cmr12960088f8f.43.1796922756913; 
 Thu, 10 Dec 2026 09:12:36 -0800 (PST)
Received: from jp-linux.Home ([2001:8a0:f59c:a900:f09f:6139:2ae:8d0d])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e0291f1608sm14614561f8f.40.2026.12.10.09.12.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 09:12:36 -0800 (PST)
From: =?utf-8?q?Jo=C3=A3o_Peixoto?= <jpeixoto@osyx.tech>
Date: Thu, 10 Dec 2026 17:11:50 +0000
Subject: [PATCH v2 1/2] bootstd: android: read boot headers into
 cache-aligned buffers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261210-android-dma-align-v2-1-dc68c1d9f974@gmail.com>
References: <20261210-android-dma-align-v2-0-dc68c1d9f974@gmail.com>
In-Reply-To: <20261210-android-dma-align-v2-0-dc68c1d9f974@gmail.com>
To: Guillaume La Roque <glaroque@baylibre.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Julien Masson <jmasson@baylibre.com>, u-boot@lists.u-boot-project.org, 
 Igor Opaniuk <igor.opaniuk@gmail.com>
Cc: Tom Rini <trini@konsulko.com>, 
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, 
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, 
 Jan Kehren <jan.kehren@emteria.com>, 
 =?utf-8?q?Jo=C3=A3o_Peixoto?= <joaopeixotooficial@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1667;
 i=joaopeixotooficial@gmail.com; h=from:subject:message-id;
 bh=OISRPEp4U86U+08lhZA1wEprFtIuoKqW7cqxYH83wwo=;
 b=owEB7QES/pANAwAKAWwUoQNh0fi4AcsmYgBrGt2BIKMehH6pBgdSxgl6QTgB4Kb+wK8RVSMS6
 PK5FBcc+2+JAbMEAAEKAB0WIQR3celkhBiXawyoPAhsFKEDYdH4uAUCaxrdgQAKCRBsFKEDYdH4
 uMuFC/99qKgMQmOYs7f3mlpWj3rg9FQKJaQsWmBrhNKi3Fz73xFPiLhrrdqACAlUiS9ei2ZIXM/
 Zp427oVR/7qwxq3aeGKp/Lbb+tBHsI8Aw27/rAFDRfYsB9S23nzOGXJvpf5Psr/yY001liaWmhd
 m1LCh/lurxq97pzCC84/JqqD1xPgJvo0hX5RpCPLA3PEzjplPE+jy2e6XWqM+3g7rrYHDo3QOe4
 ilbHWyo8vST2ykDS5gu7+MoVI5K6AmlsND+g6xiy436OiQVKbSXNp8EzZQLL4oFiB9yV5i8iSd1
 WLcyghTRgI+YnO6xyaQ1pLgvi0dqXbGkpwAatyBk+5JqPRhQBuWoLgjHebY1znhU5ue2vrXmMFZ
 mn7t7rdzUQyjzz7jCKNIPymoJSnFIu8aQWOR3YUiGvrXGG9SkHbM1RK5Z3yPH5Oeoif5FYwCFoS
 nF3KIVL7wKqgY+CbzHh6h5YdVOxi4eJQT6j8T5Nk85psGVgevGmxJEYkoLkh5Zg1X+R94=
X-Developer-Key: i=joaopeixotooficial@gmail.com; a=openpgp;
 fpr=7771E9648418976B0CA83C086C14A10361D1F8B8
X-Mailman-Approved-At: Thu, 10 Dec 2026 18:20:24 +0000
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

From: João Peixoto <joaopeixotooficial@gmail.com>

scan_boot_part() and scan_vendor_boot_part() read the image headers
with blk_read() into a malloc() buffer. Its first cache line also holds
the malloc() chunk header, so when the block driver invalidates the
cache around DMA, a dirty header can be lost and free() then corrupts
the heap.

This crashed every Android boot from SD on a SpacemiT K3 (RISC-V,
cbo.inval).

Use malloc_cache_aligned() for both buffers.

Fixes: 125d9f3306ea ("bootstd: Add a bootmeth for Android")
Signed-off-by: João Peixoto <joaopeixotooficial@gmail.com>
---
 boot/bootmeth_android.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/boot/bootmeth_android.c b/boot/bootmeth_android.c
index 6f7e232d2c3..9957804925b 100644
--- a/boot/bootmeth_android.c
+++ b/boot/bootmeth_android.c
@@ -22,6 +22,7 @@
 #include <image.h>
 #include <malloc.h>
 #include <mapmem.h>
+#include <memalign.h>
 #include <part.h>
 #include <version.h>
 #include "bootmeth_android.h"
@@ -91,7 +92,7 @@ static int scan_boot_part(struct udevice *blk, struct android_priv *priv)
 
 	num_blks = DIV_ROUND_UP(sizeof(struct andr_boot_img_hdr_v0), desc->blksz);
 	bufsz = num_blks * desc->blksz;
-	buf = malloc(bufsz);
+	buf = malloc_cache_aligned(bufsz);
 	if (!buf)
 		return log_msg_ret("buf", -ENOMEM);
 
@@ -138,7 +139,7 @@ static int scan_vendor_boot_part(struct udevice *blk, struct android_priv *priv)
 
 	num_blks = DIV_ROUND_UP(sizeof(struct andr_vnd_boot_img_hdr), desc->blksz);
 	bufsz = num_blks * desc->blksz;
-	buf = malloc(bufsz);
+	buf = malloc_cache_aligned(bufsz);
 	if (!buf)
 		return log_msg_ret("buf", -ENOMEM);
 

-- 
2.53.0

