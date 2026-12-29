Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A2CD606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 14:25:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yhEaC9CK;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gB0CXqJY
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5504580DF4;
	Tue, 29 Dec 2026 14:25:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AXQfdzLNxkEA; Tue, 29 Dec 2026 14:25:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 87EB980CA2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798554331;
	b=qp4YfVWDdq39y23jmzpKrD0QjUxPtspfKXUNNUzW3ccgUrZT0UsNYXmLdu3kVJexZ/TB
	 a38j3rksEYF9BZrN+6U1pAcMrTrhKUjdBs+71J8Ayi5ZWv2uTHZxQHthrNBwSbHZwJYrb
	 sJ/usMJ/K2xRE8Yms9IVb2a2XAhaBw4M8kjupNC1+OA0b6tI6PpzlDB2oWs2VGkWXQRq1
	 3U0h3CDHIfTZLM4ngRYvBDAl+qtW8a75BsSWWPNP1zr4DWRQY/yxBwKzbKKudI/i/QGX2
	 DgK0y9tI89S6N8703KWx3mVSmFZsAzbtVfPke3vbzk+4Nd0u7dwtYi+yoAD6YtGLVhw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798554331;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:X-Google-Original-From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=nozKcYlRRwnvaYNIoN4SYNMxVWs/1xgPczj+RM6a4Nw=;
	b=gaQV/y2prheYjLmRVI6RIEu8s17FP0z7jpb84UNSziXby2+1NwcLnTg/xVKyc1wq8rVy
	 Q0NFTU+1y7dpUU2e2vuNIqh0aRwbTdO6cTWCBXe8ViEmVxTBXcPZq/LaWEzDergVLFB7O
	 Lqu2Kn/ZZy9TObt4WJrG3fM3ZUMo++Xdzw+IC9PSUwVVl+miyCtitdI+59lDYFd0RQmUB
	 F41LU/tDQUEfiL4j3eX3xEitc2NJCBfcp9IvTySO10Jeny9rAYFXhgx8L3Q6h75lfclEW
	 zQCEqbgq7ZeNtts7zrIRaY8N1l7pSGEj6JYsk3Y10+TOMCIHFDfzk9GfllID2UX/1cA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gB0CXqJY;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798554331;
	bh=nozKcYlRRwnvaYNIoN4SYNMxVWs/1xgPczj+RM6a4Nw=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=yhEaC9CKWt2jLHl0vX6hTl3WkC7TPfq2rc0n0Vw4ZZFc44Eu4PijafzgYJ9Q+cUW4
	 fQV1Cwyl4c0Kcr6l270rKEmFnEG5H4pj2t0hCojnTj3PpwpswkcVtTJVggtOWY5AfF
	 9kWjZBoNbieGjbnUesCNXVbfSAnAcO7NZIvWerxxk0HOGUBmYIrWYKhh+zFtVktl+V
	 Dqix3eYYuByHw7jzh89DdFJyfxOD1f2ENXLypseYhtND61inD+S58UcVFroCeXRoUS
	 Ojl3pY74L4I0P0rzR0KBgK0MQKBA6lK9aoACOaCu/Mr1D6Ljy/0XzPmRf4HNQ7pWPN
	 SgYX+Lm34w+xw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 87EB980CA2;
	Tue, 29 Dec 2026 14:25:31 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B9D2B43
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 11:24:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A27E480865
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 11:24:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SfunF62LtLrd for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 11:24:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B839F80848
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::330; helo=mail-wm1-x330.google.com;
 envelope-from=boewingloh.linux@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=gB0CXqJY
Received: from mail-wm1-x330.google.com (mail-wm1-x330.google.com
 [IPv6:2a00:1450:4864:20::330])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B839F80848
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 11:24:09 +0000 (UTC)
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so52303845e9.2
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 03:24:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798543447; x=1799148247;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=nozKcYlRRwnvaYNIoN4SYNMxVWs/1xgPczj+RM6a4Nw=;
 b=gB0CXqJYk1QZy2NJ7iWtu/npUD97xjip2lybkQGa7J+CSJfRnIaLyA4X4h1gtVRPKd
 3ENLC42S55Scz9TuQdD8GLmS8M59YkMINxFVC46Ic0Ize7yOraRb+0JbtcaXLQd2eA5p
 HPgzRuymRkgwlTk71ktreDiDpgiM64uNOESdd9vVzU4ILgk4U9Q4pFuHfzK3kcL8MbiW
 WG6CcdYgvitXUbmNZEVHiKBHsWHHm4bKhr9qrCxhrsOnQfI3dbqcB28YO0H57UwYhnrl
 7nyTAaj/tpgIU+TTmCq0aNun+K+ETtFmFV9E21s/z9EfAp3RWvqI+KXgn5myDhUFxe0t
 fXNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798543447; x=1799148247;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=nozKcYlRRwnvaYNIoN4SYNMxVWs/1xgPczj+RM6a4Nw=;
 b=tLfvASicxYdBMCUvOaULvga0MhPXxUnhQ2U0uitOxw40u9jRdS87WhjM73p7/uwN5/
 ska6MeX+wJnAjVuUM6WVpcNU3PJCFAG1IYSi0h/JD7lXK26N74a7nr04m1sL0BMzSGnb
 43/k2YslhToqBd9AhawjyvputC+CE5XmPb5vjG+/UZ1GGemsg1GV9xCHdJ97D+C2xV1b
 hu6xplrY8wfKkgRb7KawhFKUqi7V90/Qu+MX6VxWEjhPb2wS0O/T+HlGqm3gL0YOwj0S
 BgTj9qlxPDHyrZJPt3nvsTqjE4xVEofo2iCTgrRqu0/usHn/xIgmOfk34YCd45zGkYyc
 DyKg==
X-Gm-Message-State: AB4q+uEbF2yOQKvxEImlsdV8NpgbaDii1Yv49CWLXvLx8W7c6B2DAtU1
 mAhSWiK3aWsNpgcFiGQeP/CEi8Mtro43YCFzogrI1B/4/dJRpkFze0ljQZfoJcYu
X-Gm-Gg: AZFdTZdUNEKbn6lbtJdclyk3yBGxcmHJj1tBtV7D+uH1F1KWQ+IXEKJGv/gfTbCSDog
 pH0tVYduRZhuO118Opwpzw28fz3GOGNVOpV+ExbwVBYaDNXwgfwOft6Zsi6zFHj8B+r06+pheI4
 VpPp3znsYT1TC5gpBnJ91TRxmwU3xz7g2IskQMulJCvYRDfNxz1e00YU54fGqgK0mlRWz978iPm
 L8fXYQOJKmgm6UQ1Wa8K2PeQMZ9ji07FEawQWLVuI0qg/rvW0lgQGIRqBNjcObDPn/jiNDHWcjD
 rtdo9T9nDCBkW5+OkrRgXe44WJzTZKLt7W6/FMlLpKgj1bur7vuMQcm3SvaUL7CnBwtHnciLuqq
 pcL8Fojacc1DVQlJVqJBbA2COiEWW/r8ZcpBZy3gScdfNWOrkJozlZ5nmi/gaZrOEhTtRIQiT9i
 Tn8I/KCzPzvHdqacZrue/wezhRu4FhxVeGtqH2+GnXDmAmyABXWFpa+vuqjcAYFNm4jefwH1dy0
 9bWmHCRrrdLdu09IvlFLTpb+d0a1eq7LjDZh55f9xXc52drIp4A4pthg+g729p7sH0+6NNFs+7d
 3B1zQWmHB0lb/1KiM1Q/TaGqhdtB0HLGEV774BTqyh7l1kreIB5oqI3qqXH/Z0Nx3L9S4mrlvdQ
 XzDH8+LTU/gEi2ZXUqHMHp9egHkyweSeo
X-Received: by 2002:a05:600c:3f0d:b0:4bd:c97a:7e96 with SMTP id
 5b1f17b1804b1-4bdcf8ba039mr314214765e9.30.1798543446354; 
 Tue, 29 Dec 2026 03:24:06 -0800 (PST)
Received: from BADEWNB000569.beckhoff.com (p4fe4d45d.dip0.t-ipconnect.de.
 [79.228.212.93]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb7f9889fsm611833335e9.1.2026.12.29.03.24.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 03:24:06 -0800 (PST)
From: "=?UTF-8?q?Frank=20B=C3=B6wingloh?=" <boewingloh.linux@gmail.com>
X-Google-Original-From: =?UTF-8?q?Frank=20B=C3=B6wingloh?=
 <f.boewingloh@beckhoff.com>
To: u-boot@lists.u-boot-project.org
Cc: raymondmaoca@gmail.com,
	trini@konsulko.com
Subject: [PATCH] smbios: do not read the chassis type from the root node as a
 number
Date: Tue, 29 Dec 2026 12:24:04 +0100
Message-ID: <20261229112404.65933-1-f.boewingloh@beckhoff.com>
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

If neither sysinfo nor the SMBIOS node provide a value,
smbios_get_val_si() falls back to the property of the same name in the
root node. The devicetree specification defines "chassis-type" in the
root node as a string, for example "laptop". ofnode_read_u32() takes
the first four bytes of that string, so the chassis type of the
enclosure table (type 3) gets the value 0x74 ('t').

Skip the root node for "chassis-type", so that the default (unknown)
is used.

Fixes: 5d38e0d963f7 ("smbios: Refactor smbios library")
Signed-off-by: Frank Böwingloh <f.boewingloh@beckhoff.com>
---
 lib/smbios.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/lib/smbios.c b/lib/smbios.c
index afde6401ae5..79f88fc6b18 100644
--- a/lib/smbios.c
+++ b/lib/smbios.c
@@ -285,9 +285,12 @@ static int smbios_get_val_si(struct smbios_ctx * __maybe_unused ctx,
 		return val;
 
 	/*
-	 * If the node or property is not valid fallback and try the root
+	 * If the node or property is not valid fallback and try the root.
+	 * The "chassis-type" of the root node is a string, not an SMBIOS
+	 * enclosure type, so do not read it as a number.
 	 */
-	if (!ofnode_read_u32(ofnode_root(), prop, &val))
+	if (strcmp(prop, "chassis-type") &&
+	    !ofnode_read_u32(ofnode_root(), prop, &val))
 		return val;
 
 	/* If the node is still missing, try with the mapping values */
-- 
2.47.3

