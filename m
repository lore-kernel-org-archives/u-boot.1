Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E683606A333
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 06:38:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XraWqejr;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVBcN501
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 29E7260802;
	Tue, 22 Dec 2026 06:38:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BndHUn83dKyC; Tue, 22 Dec 2026 06:38:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 76F9A6072A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797921503;
	b=bEEiu5NlaV1pXvxAT3nz3pkXBQkyzSBQr7ZGo7LRNHfPOmOkAL412EMsmoiWl2zw00RZ
	 aE2clzmL123pJLzfc+7ZmFRDV/g6mKawYV3x6bV/5BYJsaQkqnDETUs3JLc/8a9/3WyoO
	 ufbM1xs4a5f6Ac7DYiG1ppgCKu0Tfz509NlBlkVuNIUJj4f2lxoVYhH5mwVGA5KwekK+H
	 IKWnSzQkTQt6CkGqL9+lwKeNqfilULd2xfAxu0U4bCHv3hPN05L8DsGLgx92CwO3EUT8X
	 YR6NXgUNqeJDFZfCvp98oV7zezxAA++RFkcHzfm+1QHA+w0hdIgj8ovTnibUFiofxpA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797921503;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:X-Google-Original-From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=l7fWs8E/QDamJbcE+5ukbRCBV5x8H/J3+IyPAz0cq9Q=;
	b=K/32uVAnfSpl+Mt7F5bO15YtdRa6Kesojbr0vt8umFJxVVA7KVO2YzBsuDbwVqoyISBu
	 Zk/k/WxBsDSX/H2KKjamZO6IiwBLL4M7AByn+Dmlja+q3x7Z1/9o3xnhigZ3GLA6YXmNP
	 T4BqOkWkNZyygwfDL2v4Gop/q1IFMJaGTtZyLVHJfkASgIroGZB+pCM9kzEYeiYiYdIDe
	 8V/ps/l8GFcXKhkEkLhqoIFc6xSfLZd8G96yvVRRn4F0rNU3Er/ASfGGBYAoFnMkFO6ZP
	 8JVplBI2Z6vl4CX1S1G9kaHmuHOeae3f0ML//hb8vqvl5wX0XYA8n7hm8mC6a26GTPA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797921503;
	bh=l7fWs8E/QDamJbcE+5ukbRCBV5x8H/J3+IyPAz0cq9Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XraWqejrxKqFrd7eRBHr1iGQ4uC1eucwLNNFqaJuHOAclcTWknw07aJ42Hq4FeI2j
	 W2SjGauSDpwf5gvuWYkBbARSxGufwcf00A3haKsLZdHE3mztdnx8F6OQDOvdngIt4b
	 MNC7mg8EhNt8g8Ytu1Q6gPx5JSTS5WkxEgJ6xibVmmFIg2D4tuCpAsYjwnQEGW6mJk
	 9GaWqBbz1wRpN+Y4suVSErD/dUr84jrnn5Lgpr4i53d1h8F/rzAnAn00E3yWiumC6F
	 H2I5KfdDMf2tVKhrQYic/y19oNT3167x26cfPD0Urfw2djik4ohtRnlOZ2FekIMv4w
	 KPCOt79ZuRh3g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 76F9A6072A;
	Tue, 22 Dec 2026 06:38:23 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 717891A6
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 06:38:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5739B80BF1
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 06:38:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o9MpM4BgfR58 for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 06:38:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C876C80A53
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::534"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::534; helo=mail-pg1-x534.google.com;
 envelope-from=jim.t90615@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=GVBcN501
Received: from mail-pg1-x534.google.com (mail-pg1-x534.google.com
 [IPv6:2607:f8b0:4864:20::534])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C876C80A53
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 06:38:19 +0000 (UTC)
Received: by mail-pg1-x534.google.com with SMTP id
 41be03b00d2f7-cc4be0e5351so202015a12.0
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 22:38:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797921499; x=1798526299;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=l7fWs8E/QDamJbcE+5ukbRCBV5x8H/J3+IyPAz0cq9Q=;
 b=GVBcN5010ouy5KmIWtfNi0oVJ/TFbh0XOCChzNrdO17/T36s2kOqJOJV03TGkSOULK
 OzwVcZB8yBmRyDv0jkRc/0lmxiirxslJUIBwtCm/6wI3jIioHN7s4qoRa0Opwke6So1v
 K7oQHr6YjV3r6wiScChTswx2uxARVMrieA56/Cygk9Y3lzqEJMlhLG7PQO3x008enoT5
 IduJ2onnoAkgaGpOOF9uO+6u5Fjf/OSLr3jPXPWhWWdNQRma98keZuUPGTbhi7dPZbVk
 FTFFCQZzGkaI0ZivZJ4pk5DLXBfsXSx/PUrT+vw8IpMLrpoTF+ecwKSwSsNkRAXFXnWN
 Jkag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797921499; x=1798526299;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=l7fWs8E/QDamJbcE+5ukbRCBV5x8H/J3+IyPAz0cq9Q=;
 b=fDoKqGoy2prDUBTTU4fk9Y596hKH98Sx9JZ4QVZRsp4PEplbXv1EHLNhUV48Zo09Ib
 4SMduepPuQS6CJFA4TTTO6VZHVu7MVDEbMAwoczjP9NQzg8/z3eFPCqYLCVUrAzI1aNB
 bypik0wivPyhQwoqjLsgTC/BPUPyxYpSQoYsWMQp5csGifwhBYt9nq0eIn40/sUkmZYw
 KaShKRqLxgP4rIyFlo8dtZ3e/IEdvj2nfUzyFLl5/f6Mn/0wXG6ESWgKUCLjnplCQv0D
 g294vdrvXIl3fMvkHJEh2Hp5chyBeFkgITZ1yi+TXjT9tS0dPSn0/t/q46MDmWjsCJrL
 Q2Aw==
X-Gm-Message-State: AB4q+uE2lg6N6QqiNjw2fyYVUSg0Kkc6rXOstpO+IBYdeT43CtlNUJJ6
 NldaHz3OO89p5S/hQANHrqGrzAshAtHn1idRZo8eCdlT7yEsTfzBGW2s
X-Gm-Gg: AZFdTZcO0ZeQ3vl8LlZuFXQfr9LO9UXrpQ4rusPQ4rm5k5V9DlATYJccnEcPjiHXIJq
 A8YKeAVTzIjcGp5kJKT7DCWQx9TIGwMKNSb/xzKSpE5pz5RO2vCPXF1BgPOCiWgLzMfc1VR/GnI
 Lnsnqqfe64NRr8DmPvWOMjcD1soFUEqaAYNMgMu5R05tA+cQCV9gTCAd0x+Vb2YGPETF93E6XR4
 UZKaesTolpN5Eo+Al9lVjCM5iAGe6EV82wqUH0f5Wz/d53qajAg3+acImfZzIbNOMsxVo2d7dG0
 fr24o/ZsCi+8GQdpQJhywUIlQaex42vDgUKgBuNPFk78/QZyEXgmc2kPi74bH5Dzf8xHyZS5fTH
 lU5ebI/Nr5XejGFHlbYSu4lAtHtdIboLvnFjtJZNhKqM263Vxd9Mf6uJtiWtin4FsN//mlJ7GzD
 NcrRwapq/46FUuPr+LcFjKFLyCYpk2+iXYKz40gH7CeUPSw+gkSisB5Z/h7STYELxC0e+6/zks8
 wTx3Kh2p36OFOtirNrI2ujk17R9Gh5cSAACAPtjMz+FaSFOxP/+GsB+zoonULVjuPj5/x7fbvnH
 jqMwC3+fk8Aa+Eg0y0/STZC54mJiYnwBiYiP4ZMN3cYsiuKeP6SOWgo=
X-Received: by 2002:a17:90b:48cf:b0:3bb:b6f2:4b09 with SMTP id
 98e67ed59e1d1-3bbbb7e38c9mr988341a91.67.1797921498882; 
 Mon, 21 Dec 2026 22:38:18 -0800 (PST)
Received: from cs20-buildserver.. ([49.216.254.11])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9a6afb8aesm16027996a91.3.2026.12.21.22.38.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 22:38:18 -0800 (PST)
From: Jim Liu <jim.t90615@gmail.com>
X-Google-Original-From: Jim Liu <JJLIU0@nuvoton.com>
To: jim.t90615@gmail.com, JJLIU0@nuvoton.com, trini@konsulko.com,
 jerome.forissier@arm.com
Cc: u-boot@lists.u-boot-project.org, u-boot@lists.denx.de,
 Stanley Chu <yschu@nuvoton.com>
Subject: [PATCH v1 3/3] net: designware: Assert GMAC reset on NPCM845
Date: Tue, 22 Dec 2026 14:37:39 +0800
Message-Id: <20261222063739.2426436-4-JJLIU0@nuvoton.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222063739.2426436-1-JJLIU0@nuvoton.com>
References: <20261222063739.2426436-1-JJLIU0@nuvoton.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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

From: Stanley Chu <yschu@nuvoton.com>

The GMAC reset bits in IPSRST2 are cleared after VSB power-on reset,
so only deasserting the reset does not reinitialize the MAC and the
SGMII PCS/PHY. As a result, gmac0 (SGMII) sometimes fails to link after
a power-on reset.

Assert the reset before deasserting it on NPCM8XX.

Signed-off-by: Stanley Chu <yschu@nuvoton.com>
Signed-off-by: Jim Liu <JJLIU0@nuvoton.com>
---
 drivers/net/designware.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/designware.c b/drivers/net/designware.c
index 8ae0a3c04b2..0e9dc3cccda 100644
--- a/drivers/net/designware.c
+++ b/drivers/net/designware.c
@@ -961,10 +961,13 @@ int designware_eth_probe(struct udevice *dev)
 #endif
 
 	ret = reset_get_bulk(dev, &reset_bulk);
-	if (ret)
+	if (ret) {
 		dev_warn(dev, "Can't get reset: %d\n", ret);
-	else
+	} else {
+		if (IS_ENABLED(CONFIG_ARCH_NPCM8XX))
+			reset_assert_bulk(&reset_bulk);
 		reset_deassert_bulk(&reset_bulk);
+	}
 
 	/*
 	 * If we are on PCI bus, either directly attached to a PCI root port,
-- 
2.34.1

