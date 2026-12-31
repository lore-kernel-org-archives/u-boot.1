Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4C08606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 13:49:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Fvm3FSWg;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V0h3d42y
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9830D80BFF;
	Thu, 31 Dec 2026 13:49:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id djv9APecVhjX; Thu, 31 Dec 2026 13:49:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A2C6480BF3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798724996;
	b=chhB1JqjYkqbb4sBvDHqpdYx+KIahCEF4N1171bteQmnWfd20lMCYXlPXys/3O8EP4kc
	 8oymrwJyj+7BPHSlz29bp1ehKgw9rz48R6juWi7swHoADICTPy7Ew7DlBJXc7L75gTfhK
	 wRD2xflJvcMS0lxBSa53HpIeIBQAvZmxvKjN2LwuqPaGTO0ENe3weDWVYV/ehKJW73I6U
	 +Knq/ixM13Q5SS7A8bzhlN9jtUGeFxQzKDsd65VhRivb6I0fKFgn9DJgfJLRaZ5LskJ1X
	 xnU87zqofSpO7byP8aLnuccW7jyzsLyqYpBmaVWrFH4s839JUR7nS0XJmPLAZdLPdQA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798724996;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=DCMmrEOCudY3xVoqFdh+aZIO4/dA+EtTfBUcZh+9hPk=;
	b=ra+l+U1pmLXdAwOuRNaJoJvz8CIu1jyFEiBMDmQl7jtIjF7QZoxMLYh1AHuOXMbyVdeE
	 WIn2auoRZSav9ea/F4IbboBqTT2WrXBEYLKKjHrZGJjAPo6rEct9FIPabOqKxPowqpty0
	 7xSa21e8FLIVwB1M6sIqkwqbpFkVa4tGyE18wr/6KTDOH5FIv5DCjCLlSffh7O145QPw/
	 ASsh5vBjkQPMQSqMOQejvYoyhFrUFwy7+ljhZL/yT2TplQWNJ8tCsLnnw7YcGlpa/89w4
	 49QsteTCqqGjQZx+yoEuOgsnf2TqS0XdFuHMUbIIskba1nam5MkdVNXy35C7488RAMg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798724996;
	bh=DCMmrEOCudY3xVoqFdh+aZIO4/dA+EtTfBUcZh+9hPk=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Fvm3FSWggHeTeTRrNPiCjAcHwEnttGl1YNmYFc7QhkRVxc8mPEaCyidWYKG+bZ+10
	 vWpFnRHqsK50GFG8jYKZjyeiO2wfKuYdTKf6mDvhS61+c9AhvMG43eq6FcNdQwccB1
	 zpf095zGkULc8EGgfnC79BKuDv6ezvcTi1RHqOQlopljim0a4YfYrQYT1g9g+fD1mr
	 FIkJpUA425dy1cLPKRLc3fFCfbGKUEjmqs3uWaAWr6JHZPlureesNcLHRO8/SN0bww
	 5AImOqGpcQBDyehoUdSSiIW5P2i5Qz49RauFsrxpPnYP7cSKJnUZn1BQvVAlGc054Q
	 oSIDxiNVGJ72g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A2C6480BF3;
	Thu, 31 Dec 2026 13:49:56 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E03DA3F3
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 11:34:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C6034606EC
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 11:34:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4J0mrIxbMbAE for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 11:34:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B1184605E4
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com;
 envelope-from=eli.gavril@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=V0h3d42y
Received: from mail-wr1-x42f.google.com (mail-wr1-x42f.google.com
 [IPv6:2a00:1450:4864:20::42f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B1184605E4
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 11:34:09 +0000 (UTC)
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4f10ba7c8e8so5221367f8f.0
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 03:34:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798716847; x=1799321647;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=DCMmrEOCudY3xVoqFdh+aZIO4/dA+EtTfBUcZh+9hPk=;
 b=V0h3d42yBTX7CAf4HY95ThwCpPe3TZ2boiOP8mxytH7f6mnTnsLnEZx5bjA33Ez0qY
 KtpZR1UMwqvx3QyYyrfaHgYq5qBiiFtZXaHDa3k6cprowlYNERj7T4hhylIbJb0SSy4k
 uyW7495g7sOv3+Ukj/S+uleSTaHWeOW0hkkCt/XMR25VZANhktmJvlRxQZsCTq5wYroy
 QGzEq/kZw5l2Whhtco2LpvsSO/3ODIt09ndoMdCUJf7L4ijuTu0SPMhST/jpcKzWGnDY
 t25VDjLAf/SwXAd9MS30RJ2OOyM2+pxbaZ/DDyqW1r/sDyRUJMIHEKd1DVBmfYZ2y2V1
 Ck5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798716847; x=1799321647;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DCMmrEOCudY3xVoqFdh+aZIO4/dA+EtTfBUcZh+9hPk=;
 b=YWnw6H49APtOVmablg+ZpcEWRmBPhHbW4vGtlCDFA/DZDIjSHs5IQM0kHpOLDY4vBO
 MA09Z0gY9MOapcyQ+OWCMtuT2MwpL5JMUgNkjzobCpd6gtsliw4jES4cj8mwbiEOTS7u
 RKYcvjTLf5ZjiM58IhTcGFlo42p0LLTPy4sPkjeDoz4wlGhIFfidSE9/TXr71zB5xcNh
 PFcoByC6KFMcxDGbXn2zf1dxy9LJrbJaLQT0GgUuhQ0US2yTA45Ts+62shdshc0Vxwg5
 5s0f3O45I6kl/2Vja6O8gsMkH8ItDcDmi0gk2S/33AvlkxD6TCgJX42ajD+L2RCELHWe
 RMAA==
X-Gm-Message-State: AB4q+uHz16qC20BL1ZIUfWrJbQzCDTWzF2/0974bT6Z4jDDfG3nJsgXy
 XEqEUddaDa7h7ObGcvNM8tjq95EY9z7L/i0dkupvAnrpU6HwPNn0O89m56svBA==
X-Gm-Gg: AZFdTZfOzh1mT4I1wB9Ejz1+72C46a0ndyezU/QoJlaNFA1lRXF4wNi8E21zV0bTpNG
 DYKp9U2dT3WhWkpnFdB0tUqewQmZ9637e9YmBJzSWHiT31JuYZULON/cAqbJd6InYn9e4P9/zch
 axwkE05wF1Xpk72skzZe02x49JPun3C1OGVwyDsy0gySgaPcSrbTeJLowBKCM9H6zUq5T81bUKp
 qO1nyLHdltbJL2zGjeRJTYWSaf+wsT+gz16Aoje9pBnVFynrQGHOe6U2Q1Dbox+VB531tjp1fJ2
 Q+jSCFQgjaKe0V8V8vq0fxq5bFb7Wse9fym+V3TJd88Bi1fv2qkewp4ovGvr2D1jxHjszYFcTs+
 Nv0ZzjzY+FQXS2i7cjGyVZNuG7mQrpz7y2U8R8P37aYDYkg6wbzlX9f6HYHp5dZo6CLB2pDnob0
 lgZEUbZU2+OJPEVai13Ylm+YO1AxpQlhBU7FUAr1V6qCBSw3DQJTafjuOvbmFsXJVYmp8/s0eQU
 bsM3k9DBoIsD/SrFQKWW5WK/qPfCawgre8ZhPHAhyTTDb0wgEEKKd76uU7AHW03KANUxvrD9m1n
 0xVxuEVbnuyVZC9M55kMraLiFVWzrChphtx2vaeCCJ7CdmgJrDNYjQgearIjhQyWkuKO6M0Yb/n
 syHStX7DVo/e/x3hYv+kznn9b4mQ=
X-Received: by 2002:a05:6000:2002:b0:4f1:51f8:c476 with SMTP id
 ffacd0b85a97d-4f151f8c69dmr34789011f8f.29.1798716847249; 
 Thu, 31 Dec 2026 03:34:07 -0800 (PST)
Received: from ubuntu-dev (DSL212-235-35-45.bb.netvision.net.il.
 [212.235.35.45]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f13e2bfac3sm51614454f8f.39.2026.12.31.03.34.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 03:34:07 -0800 (PST)
From: Eli Gavril <eli.gavril@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: vigneshr@ti.com,
	takahiro.kuwano@infineon.com,
	trini@konsulko.com
Subject: [PATCH] mtd: spi-nor: Add support for Microchip SST26VF032B
Date: Thu, 31 Dec 2026 13:33:58 +0200
Message-ID: <20261231113358.1163744-1-eli.gavril@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 31 Dec 2026 13:49:48 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for Microchip SST26VF032B (32M-bit) SPI NOR flash.

Link: https://ww1.microchip.com/downloads/en/DeviceDoc/20005218E.pdf
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---

Notes:
    Tested sf probe and single reads on a ZynqMP board with U-Boot 2026.01.
    Erase, write, lock and dual/quad reads are untested, so the dual/quad
    flags are left out.

 drivers/mtd/spi/sst.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mtd/spi/sst.c b/drivers/mtd/spi/sst.c
index e169dba663..a0d86356b8 100644
--- a/drivers/mtd/spi/sst.c
+++ b/drivers/mtd/spi/sst.c
@@ -21,6 +21,7 @@ static const struct flash_info sst_nor_parts[] = {
 	{ INFO("sst25wf040b", 0x621613, 0, 64 * 1024,  8, SECT_4K) },
 	{ INFO("sst25wf040",  0xbf2504, 0, 64 * 1024,  8, SECT_4K | SST_WRITE) },
 	{ INFO("sst25wf080",  0xbf2505, 0, 64 * 1024, 16, SECT_4K | SST_WRITE) },
+	{ INFO("sst26vf032b", 0xbf2642, 0, 64 * 1024,  64, SECT_4K | SPI_NOR_HAS_SST26LOCK) },
 	{ INFO("sst26vf064b", 0xbf2643, 0, 64 * 1024, 128, SECT_4K | SPI_NOR_HAS_SST26LOCK | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ) },
 	{ INFO("sst26wf016b", 0xbf2641, 0, 64 * 1024,  32, SECT_4K) },
 	{ INFO("sst26wf016",  0xbf2651, 0, 64 * 1024,  32, SECT_4K | SPI_NOR_HAS_SST26LOCK) },

base-commit: 4e1287c78c94482dd492405e7cce71df8aeeafde
-- 
2.53.0

