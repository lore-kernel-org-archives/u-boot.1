Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7119A606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 05:03:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=OMuF3GGM;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OZto4Egw
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 40C9984D96;
	Thu,  3 Dec 2026 05:03:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 25DGC4mKGIfH; Thu,  3 Dec 2026 05:03:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 96C7084CC8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796274220;
	b=RAP8Q4XwQNCMZjFgcpZWUD67z0i+9gcbINgehZu9V2H37Z6sWvrKfeunvnvq6/Ib5TkF
	 z2Txfwdp9bTvqpUDKiO3F6aXbWPzQUz6clG770kVH0K5vi09cPfBM7npdl3o4EvtQ4Irp
	 O3euXb0g06EIK0gS0OQgv5ae44EKiFrC+e0GoUzVvmDmsTdbvPPVRWvB3kw7FnYK/5y/L
	 Gzt0M9+2Yb61CbTnEOJKqYCKRo2lZwlRoni31I0ZjCYLza2S7noP2yxmq6k4yzjakT1vm
	 gXYH4csbp5JNCDq3oMH7WDNOUnYOWmhIOuhbv/DZxcXyHoKC0HxTNPqrIncC5ISH+8w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796274220;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Received:
	 Date:Mime-Version:Message-ID:Subject:From:To:Cc:Content-Type:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=b2BebHGSdnM9beJgQdO1vGWP2OREUcwqXuY/qeO+MLk=;
	b=NFEmzkUVa4f1Cp9yeiXDojJURzvjgLPhzvL4Iwc8SMJE+PxsUJThnAYu2BDeO0/v5Mza
	 oEZvXfIzCFoQUXzNrd/8HvMM3YE2uQR0HMagy9cHhpJHlNTHJ42yNDYHifPRm+4Moaj+j
	 yPRuUS5jlEXZ5veyYrntIZM5vGHGgQWbNx/zP6PrSJSVTBH15ZhyCY7LxFmjVDnXLLsWO
	 zuLOFROOQizpVMt6KmivQPseawLfeyC5pKnCVTfE/rpD2+u9MNIYPwOB9i6bXtyFNMdkU
	 d7FCe4S7JMhW7yPElU2ReuARKcdb6JvVLVxd6fdgKCgW9PvZa3hRTf/T/dStKcLQZGA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796274220;
	bh=b2BebHGSdnM9beJgQdO1vGWP2OREUcwqXuY/qeO+MLk=;
	h=Date:Subject:From:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=OMuF3GGM72R3hDrLah0FCC3b+Nd5TBx9exoi/UvnE+Z0IReItgwXNlVhjfPZ9ZK7n
	 N7dPSJBQmjRTHWboSliPmtu27ZorEs3h/pPYO4t562OuO8/YvhiPjs+oLV0lTqDz3H
	 s8082a9Dhj9pkcxz6bUxKg6TbHhiz5ZpFXZZ8gaofXBNEPWDonB3X3qFJW6UvrIFSJ
	 ZfKS7JTVr1XTezV9KYMs0QuTu6/Way+3e2jsWj9vlAux5hGJnZSKqdqAFqZcy+eVRf
	 pP29ERu/Ct+Yi8Cbe2X+wTA7mfuIOVniDfkAglnaHP8NsDrlbIPrfzZTITkHpVvxyq
	 AaNOe5/oQoTTA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 96C7084CC8;
	Thu,  3 Dec 2026 05:03:40 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 914FB109
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 02:21:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8374A5030E
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 02:21:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TfBljw40b6VL for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 02:21:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C694C50308
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1347"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1347; helo=mail-dy1-x1347.google.com;
 envelope-from=3e9iqawgkblo59gde6ke8gg8d6.4gem-3ggldaklk.m-3ggl-hjgb64l.gj8@flex--dholmesm.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=OZto4Egw
Received: from mail-dy1-x1347.google.com (mail-dy1-x1347.google.com
 [IPv6:2607:f8b0:4864:20::1347])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C694C50308
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 02:21:08 +0000 (UTC)
Received: by mail-dy1-x1347.google.com with SMTP id
 5a478bee46e88-382af5cfc58so8568178eec.0
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 18:21:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796264467; x=1796869267;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=b2BebHGSdnM9beJgQdO1vGWP2OREUcwqXuY/qeO+MLk=;
 b=OZto4Egw96tVKzIgqNEPUUn8zNL9DDfEfnHlc0wO3byyBaxu+zVBDc1R5JF1WAmzg+
 BkYuH0nZNYVsLiWuyLnLCDp3EGPxjaW94a2DCW7aKv/PVltI76ZzPu4zKlwRnHZ3VaDB
 ql8cgkbelBRr8XYj3/05JPux3B8Nq7wHJ6kwdinqpvmNYLJvmvN3+XrRKiLMdsTH/7ew
 bpqbUrbIseNmXxNIv1mtKp1R23tlzPkeLq6mK/x2NPA2/ZOWlRyLd7njkEcQJ8HLJ+rS
 GEa695GLc/rJhHizApoM+AlYhUQxU62PmmeDeETq7jrvwFhADMYRvHZEkOvQhRpn4h8Q
 cumA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796264467; x=1796869267;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=b2BebHGSdnM9beJgQdO1vGWP2OREUcwqXuY/qeO+MLk=;
 b=XuCrrsW3vGesxAL2r1OrVtA1QehISzk6AU+DgJnEDVe+ZYhhcTyy2PZERqEW05eXzM
 6gW5fZMqb1OARjGFyhiCToGnJOti2QjjUuk+RJrgyM3y8c3iwLWe3QYHO/aYi2tbLjYr
 ngzPis6xzrArJ6TpL46wtCfLzH2ys1QJ8BcuG0W65RXbh3PzqMU7oiNwxrqhmUGraq2P
 OdoJexokPGtPBIpx3KDR1+Vp+TkcpF6CyB983bASgpY050zr/b9qmZBso+ZcG82UE5jP
 inCCOFDyNhTjp6Up+d1FY5PsnA2EfaAdF6rXDdElekry/7y208Qz4b6EFLFFArr24jxI
 3nAQ==
X-Gm-Message-State: APuU4Z8I8RkpanD5gSGBVxCnCbIO6grOB3IfQ70MxxHwsiVraadM+AbM
 zZTxPJ56bh3rsTF2FnL6rIdmKNR08lHaTqQyGRLUpAcY0dEvNJ5uF6j9G+O3TIiE71M+YflL+DB
 iw/Q7b6TwqKg1ZiYV6edbfxaEnHSuJ225QT7ukPyhrR6byjA2BbYa6lW70C/tMywEJCe9aFKkR+
 Wk+VSWQyMd26Aczez/+h7TiP6xgkt3wPpa8TYhW2yrX6gJ5OXFSaU6D8fk//0=
X-Received: from dyblf15.prod.google.com ([2002:a05:7301:a0f:b0:384:e0d0:f88e])
 (user=dholmesm job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:c00f:10b0:384:bc32:fe6b with SMTP id
 5a478bee46e88-3856e63b194mr48438718eec.13.1796264467002; 
 Wed, 02 Dec 2026 18:21:07 -0800 (PST)
Date: Thu, 03 Dec 2026 02:20:48 GMT
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Message-ID: <20261203022028.02-00-dholmesm@google.com>
Subject: [PATCH] rtc: pl031: Check for FDT_ADDR_T_NONE in pl031_of_to_plat()
From: Dan Holmes-Mitra <dholmesm@google.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Thu, 03 Dec 2026 05:03:38 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-23.4 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pl031_of_to_plat() ignored a missing or untranslatable reg property from
dev_read_addr(), leaving pdata->base set to FDT_ADDR_T_NONE and faulting
on the first register access during probe. Return -EINVAL when no valid
base address is present.

Signed-off-by: Dan Holmes-Mitra <dholmesm@google.com>
---
Built cleanly with qemu_arm64_defconfig (CONFIG_RTC_PL031=y).
Checked with scripts/checkpatch.pl --strict --u-boot (0 errors, 0 warnings).

 drivers/rtc/pl031.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/rtc/pl031.c b/drivers/rtc/pl031.c
index 6f189bc503..2e4f02d4d3 100644
--- a/drivers/rtc/pl031.c
+++ b/drivers/rtc/pl031.c
@@ -126,6 +126,8 @@ static int pl031_of_to_plat(struct udevice *dev)
 	struct pl031_plat *pdata = dev_get_plat(dev);
 
 	pdata->base = dev_read_addr(dev);
+	if (pdata->base == FDT_ADDR_T_NONE)
+		return -EINVAL;
 
 	return 0;
 }

base-commit: d1caced3a435607435cb7969e34499051a4ac1e6
-- 
2.56.1.911.g883d8bcb20-goog

