Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E57D606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 14:25:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cfXM1Itd;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RqZr/yI9
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5FF2980CCA;
	Tue, 29 Dec 2026 14:25:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PXIhkdtCv-ag; Tue, 29 Dec 2026 14:25:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4D91580DF5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798554333;
	b=OqUkl/TyhDDswTjPZqO7YkTkCJnf5is5Qy7Tot3XMWc/EC4biznA5rAzdsXoZdOR2ZHA
	 dpAvRV25nMBrFKtSTpO0wRkisM5SIIqhwSZBS4kQEKg0ttCiHS06hl7cbc4PhN6+Cfpom
	 pzdd0+qjDvBV0Bjv0A867hkapbFmEUUO/23pV0wPyzUqpx+W20dZXJLXerlF+/cy/ezE+
	 SwmGZ7FnRmoQPtRAyTxJHqCbissQo93wYZpx9vOlb3C78OAt9hz8hBmqNvnOfTWBBQlSl
	 mM5xTBf85GpoKDx9/nHFToRMIS8cLbXpcCu8T7GgmOzL3rioxeiOJiWv697x0hMUvLw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798554333;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:X-Google-Original-From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Ewfpsjh15ibUDgIW9EMwC1+63oLwh24/T46JKkpEgHw=;
	b=YOJlQJ/NafNuPmZknA/4FqClSQhNFA5OGZ1nT6ENMZ8ywrH14pcWNVrbCmKruXajmyr8
	 zZhbgCzNzHEpXNunU9Z8eW/jhXJXQocUdi/94EyFCV1fp4YLuC/y7P3xRUd5dhKzGK39c
	 Ht03KzcEKnb6X4D8syI6QSetc2lFjLk52kd+5qGjWdPHXbXe69qec3F3U49Dyi/DdBcgm
	 2TclKKHSgrusEj5FSk2giKs5RPBKbfKSmSi43D2y6euphbunizeoOD3QL1QT0Ay4DzQV8
	 0db/XYak5kOyTTRz2j+3GzPNXqFD3rse9CnU0RyBw1mb2h6ONZXiK3iI5gAEs24EGKw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798554333;
	bh=Ewfpsjh15ibUDgIW9EMwC1+63oLwh24/T46JKkpEgHw=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=cfXM1ItdEIooT0wmw+ZG7lMuddmPB1mRaqoTiMGzLy1KqLTDAAdMNKVDEyyOQvPLZ
	 1AxFyJs05iqMeqxcqq04HerQkK+MIIUnM+Np8de1cMbGGlklyBZaXEQR72F8HLxz/I
	 yynab2gij1pK8cA8ixyE10n4efHGci63mfhwMMRWqmJYLq4WyzB06SQdckaMK13ZUF
	 AsOWmmCR11tOzJzSOwQpFkyviBDeYkWlEPUiLKiEYwRchm7os6N7BngYoFtIO3J3HB
	 kX31f6cfXwfD7N2eEOGOaTcddwaQq7fNYyqusL584QTJgYuZsbreRuGgKGqFaJwFRw
	 FcJGxEM4ooLTg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4D91580DF5;
	Tue, 29 Dec 2026 14:25:33 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E13A51A6
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 11:27:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D2F5A605CA
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 11:27:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NqBpYjoGbGvT for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 11:27:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org EE21C605C9
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::435"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com;
 envelope-from=boewingloh.linux@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=RqZr/yI9
Received: from mail-wr1-x435.google.com (mail-wr1-x435.google.com
 [IPv6:2a00:1450:4864:20::435])
 by smtp3.osuosl.org (Postfix) with ESMTPS id EE21C605C9
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 11:27:50 +0000 (UTC)
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-4efc3dab70bso3362456f8f.3
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 03:27:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798543668; x=1799148468;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Ewfpsjh15ibUDgIW9EMwC1+63oLwh24/T46JKkpEgHw=;
 b=RqZr/yI9nDyCQ8PXgCTLj2kDhsfPMxr4iLvVhAWaK/8lhSoFspkDgwndcimrHQ53gi
 CI2VRqMGo5lY/atZqlpn3/bmEGEb6a46rupiQYDqRTnpvV2l3pPOZCcdtrAThT6IhVOa
 cW/0cPVVAA93E2egkBk21nG5wv7poVHzoKbmin/U5rgtfzzSTzXEM9B3EaMoUwUvh53E
 5M+qPyCatnUug8RdZOQCIuruyjAeXJJP8QBlR6LT5Ip2I8beYD6kNjxFgw/GxNhyamFm
 n5v/R3VRXsjCtzBnPWgg03KZuCirckuKrp/enTh6ZOyLT5d2e7XWCj9jqS3ihykScLfj
 oe5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798543668; x=1799148468;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Ewfpsjh15ibUDgIW9EMwC1+63oLwh24/T46JKkpEgHw=;
 b=YhY3kN86XRZ+uoySSKsoy0kkK39ZKK/KEiTjcxrax0Ag2TdMgROdTDOOcu40YCZKPO
 FNIim/l9kqm0BDi1KScuLTFxWf+aH8fzinaWTa7gJP96BCYn7J+7Z25yOT3y40BVAHQM
 eRoaJdgdbi0EjZc/r6vCjX5L/OMx12zXS106LzdwfAN1tSsVRgO/qOdfDcVT418fGdnE
 kXCkt6ZyD3thgjQ0eL4CH5+ki/CDLlM1PGWewOH+5Jlz3aP3HF1m1VeLPk2UVjQjba5u
 QgHgqJL3u1z+8CKDhH6R47EGouNpmvG1gmtcCPQ4KSAj2fjkUxvnCgwAz6Evi4KbJMCF
 y71A==
X-Gm-Message-State: AB4q+uGBwc3ldcRlo8wXQcnU4cXgAj5DuWgrZ+zcsgDNzwbin/z3roJt
 /rghX4afQ6QuwuLO+zgfy6FC0mQOpf6Y7J7L98gMXFvXweLK7I+T2AHfyA1d7HrX
X-Gm-Gg: AZFdTZezl1dREfBXOx2pr4/1HVsFjfBkY4zfU9ADQzogUZdUjVoOas82TUIZpcOEXtK
 djYg+I8uoCi9/Nlv1dm8xsoybvtKaSUz+DRXEULMJisL+xlWAUAh/dF6jQO+PVgtFg3luT/X2q0
 uF/HYATDt1gVy+4KuLK/QEYrfrFuPp5YJqjLQpqSBGuqdGSQvMHybRh1bEIGKAInf+xGRnviRIl
 BlmDYOOf2yMwN9O6ewYxcuylnFingb4aHpOhrUxDytrtGmDMRNOoWljxO6WBC+VFjUHEfZaIY2z
 ClhR659vgen998ILwsoKmdshPWPipgRtO2bj3bmzHHXu2REooHlIFK5KLOdtrh7DYbAocJDjMAZ
 TQ9jJmRqsI0keN3bO6VAfcC7DmhGbNgK5Jj8YHA/0bc6cU3Tg3Mg0RamVokKEFaZatOS175g2jH
 jrMuf6DxBrRHfAX3vY3J1tZvoBSz2tqBQuOpp1MTD/pFJi5cUoB6WfPb5Ou2QKnCOUTdkEMVfT3
 sRq0sXIvav1bt0ojlnG6v8r7iAmfY4sy5JU+D8zWSV3wVLrHEaDaeg0PBLe4BWyPWCCsv14wXid
 m9SVpYxjotnMH5MR9A0fMeLASjQe+LVcsJJtRIUJAvA41li+VFVma+6DmOexgmaQmx3dpl7kkTD
 xLKKo0l3c1/L0bTO/HlsjwOI08T5Vf9o=
X-Received: by 2002:a05:6000:1885:b0:4f1:6e89:9fd4 with SMTP id
 ffacd0b85a97d-4f16e89a136mr7466810f8f.25.1798543668400; 
 Tue, 29 Dec 2026 03:27:48 -0800 (PST)
Received: from BADEWNB000569.beckhoff.com (p4fe4d45d.dip0.t-ipconnect.de.
 [79.228.212.93]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee0f4612fsm65310871f8f.9.2026.12.29.03.27.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 03:27:47 -0800 (PST)
From: "=?UTF-8?q?Frank=20B=C3=B6wingloh?=" <boewingloh.linux@gmail.com>
X-Google-Original-From: =?UTF-8?q?Frank=20B=C3=B6wingloh?=
 <f.boewingloh@beckhoff.com>
To: u-boot@lists.u-boot-project.org
Cc: raymondmaoca@gmail.com,
	trini@konsulko.com
Subject: [PATCH] smbios: fix the default cache level of type 7
Date: Tue, 29 Dec 2026 12:27:47 +0100
Message-ID: <20261229112747.67003-1-f.boewingloh@beckhoff.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The level passed to smbios_write_type7_1level() starts at 0 for the L1
cache, which matches the encoding of the cache configuration field.
Subtracting 1 makes the default -1 for the L1 cache, which sets all
bits of the field and reports an enabled, socketed level 8 cache.

Use the level as it is.

Fixes: bcf456dd369e ("smbios: add detailed smbios information")
Signed-off-by: Frank Böwingloh <f.boewingloh@beckhoff.com>
---
 lib/smbios.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/smbios.c b/lib/smbios.c
index afde6401ae5..2bd1a2478ec 100644
--- a/lib/smbios.c
+++ b/lib/smbios.c
@@ -877,7 +877,7 @@ static int smbios_write_type7_1level(ulong *current, int handle,
 					      NULL);
 	t->config.data = smbios_get_val_si(ctx, "config",
 					   SYSID_SM_CACHE_CONFIG + level,
-					   (level - 1) | SMBIOS_CACHE_OP_UND);
+					   level | SMBIOS_CACHE_OP_UND);
 	t->max_size.data = smbios_get_val_si(ctx, "max-size",
 					     SYSID_SM_CACHE_MAX_SIZE + level,
 					     0);
-- 
2.47.3

