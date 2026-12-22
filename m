Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 170BB606A336
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 06:38:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=o+GS9n6p;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H/sV0n2N
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E2588402FF;
	Tue, 22 Dec 2026 06:38:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ef3EhFpFCpTL; Tue, 22 Dec 2026 06:38:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3D17740381
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797921498;
	b=YmOHXk1y1qYalg6TX2wptl81xsL2ZZJGZ+VYqBCaea7of9NH5LZ00zLjBzwpGSWEDq8x
	 RNyuOY+Z/zlmEAJpVJaz8/etPtp6jhlIAw0e0AQFL36zoQYeCwXS9C05b3pcp+iIDHkY5
	 4HQOXgY4t8TiIsZ/PNpwOLB9TZaQZQ+LKcLlxBSUVuAMVszj8GRr++ITDhALlMXsvw40V
	 5ondWkXrwD2/XmAUab9bxrukAjlJLYOgomUnli3aqOMTiCyMoZJv3zjiG0+hY0IN9KKad
	 crio1Lz0PVFXAhBILF1ic4y1ojbqH7L01ZRgWN9CTM1losbhQ7jeD8OlPfVH0ItMvjQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797921498;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:X-Google-Original-From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=qqqy0mUpiIn6doWvkP7P5XR1Jh2ltuiFh9rz74/j3Vk=;
	b=KCpa67f3jEqKGZ/cGzwUavu2huB2b5qmmppMRlb+FYC/ODQdDrd1gfC7tLBWVsN/ku7P
	 1bDDooV9FK3VZup8VRKMJp4wmEJFxcea8dKNt15a8MlzCCh7xak5RGrC/+T7Hgo94yQap
	 kMVM7FVChM1+Bf9QnJ2QlzY3Y/QrxnI8cAUtyVjkxGAWWS7CW5TldiJ+gHTtpYZr5kFQh
	 0cX9qV1pbZ5K70MA6NJdrU7Kv62Qj4leXVw+28oVaNj4ihZ5mRQp+pYdJlkmeziot74lp
	 MeVY1Un7t0Sp61EHrUT5xXe0kMfoSnv0Stfw8vkbeCDtKWFDND4Lp4spLyq677z6wRw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797921498;
	bh=qqqy0mUpiIn6doWvkP7P5XR1Jh2ltuiFh9rz74/j3Vk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=o+GS9n6p+y8i1bxLXyjzuVzkverCFCf/0jlABNnbxbbnu+z2hZUFfRN4luXZ6mFgu
	 xq5gA4HFkCPHgr8ZOZUYtTgZ/iKKnCrbcIN+zSSwt7WarLId73GdVvvk1DUx+ZuXx+
	 NUvENtfDj0TDX5uL+xmNgVbrbaR/otvxMZO+IPXLs8mLxiutIJyC6uwbOLzryJnEqo
	 HEpA5H4PJloJyLAzYgGBHdbXMqQPO2r4qZPLAn3k774XqYekYKwBeejcsKm9oW1OVq
	 r3GhU280/XJFnLNAiHte6v+vtXnzubTzVGQRD+mv4pAtolxNRYsGrvg+e9pxf3l7gH
	 vcSKg/oymBjaA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3D17740381;
	Tue, 22 Dec 2026 06:38:18 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 906ED35E
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 06:38:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 824B680C3D
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 06:38:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FgxN_vPcLAdI for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 06:38:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D974180BF1
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1030"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1030; helo=mail-pj1-x1030.google.com;
 envelope-from=jim.t90615@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=H/sV0n2N
Received: from mail-pj1-x1030.google.com (mail-pj1-x1030.google.com
 [IPv6:2607:f8b0:4864:20::1030])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D974180BF1
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 06:38:15 +0000 (UTC)
Received: by mail-pj1-x1030.google.com with SMTP id
 98e67ed59e1d1-3b44bdcea8aso520820a91.1
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 22:38:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797921495; x=1798526295;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qqqy0mUpiIn6doWvkP7P5XR1Jh2ltuiFh9rz74/j3Vk=;
 b=H/sV0n2NToTmpE0isaT3cSkrXrpk00RXCegL4TpXQdZiea+4Zl5zxjNLecJV2luEad
 HCbPNWergbbRh3gnFQmN7FiK/3Ac+p0WxEq+FKqBzUlYr9Mqf71ytoNA3GYbSWegwh/2
 KMYuaJRwX/4GGMiAU9zAsveH6OVFNohHrJRJbDTZFblMG5oa14fJaPCRKKzvhJVbWqln
 O5B1CVJadazY3uz+fEZLvF5Wh0TfumaVvbe2mUQRSMlroeN5re7J+TeCYm/CaoLquE1Z
 gnoMHTHzKbqcByPaanEQuhqA6el1uURwRudk/AkJtR2bOVkIPJpddzB8UJKfEyR9A9H/
 Ei4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797921495; x=1798526295;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=qqqy0mUpiIn6doWvkP7P5XR1Jh2ltuiFh9rz74/j3Vk=;
 b=k1N6Qpal3NvQTrgKJnLzleYdb55GkUPGq39Ns1e+CWgtSjl1Drtz33C6QZK51QOq12
 XJRzcAmI1uk2KWc73kFGHh5hWJ1txxAfFcJpUV64tKlKCHmKxPdhzh7BoVcmTh3MfjFp
 hRJH4r+/Cqc7uZ2q0AgiCKe4cODmo2JTamBweSq4Gudg8K6IL70N4PcmNxp8DHL4pyC6
 WLfz3OytZaGj/cu0WHBV4ZeC80/c8VxFXfpVj6ULqTPjh9cwWFJyyM+IMSg5OPSg4Dv/
 FBjOA4+X/sC4ZEColbPrOvSp/joXlvM4SkqpIfHZXXYRtqAgbjsVYwdfgiDflAoXijkL
 WfoQ==
X-Gm-Message-State: AB4q+uG9H8+1KkLxfH3OQTSEbNysy//tLKQz6N7ke4dgxPuVCp3LYdzR
 JqmTAFm0mGExYZKxWJWWyJ+xawOtu4TtUhz6PeLBxIziBObHyxSLrcdl
X-Gm-Gg: AZFdTZdMP+NOhgnhkvKNEk48vhExPPQiyzvToMH/L6EH4ryZWI6Q1R0tYHPMKrKC8mX
 ReqHjiS6M9vBLUpOZFl2iCksb8J8YhGf4q9L1iPrMzKJCHPdAk1Y2mf+blx1Dv0+RKLwalGQg/i
 0ERLx3MkED9TjGQldV53Yp37u8l2pjfcgRaELdIsjxorCmNyD6XT6KjqcZIOTKGC2MUr1NcBCUs
 a9gbj2Ifkqfbd2CBdD7KJLl7KVng/BNKIM/cB5fnLlad+5kJ2BL4i5ohpzLvcXhptVKFo9tTNes
 QPUNZywcgkSBIsL2ElP2BuQ7FCI14POMzdcD3ccYgSO08vdZWrKhaVzN3QCg83mPsn7kSCwY+9H
 wvRvHMxlwv7KR954Tl9S4hjFijnVHhPJk8h5mratH9ly5UqhRoPlM8Z8K6+Z1IJ+VNDOgcaOZDB
 XYF8QmpZ/cJGqWJ336zO70bpTtEEbbr7GMZ4nXF7GyMHk7NFvGcA2a8pQht5EXaUwF6DvCckGcA
 rH1u6Ai1u3IU4NPYQ53JMjzbbO5j6C5yp5e7UymA18rrDG5KWjxQ0D8o4/srpstdPteGqjQvQiB
 mZrdS+guv6VlHn1ricD9pcuTHT6xITW/0JJZoWk+mhuYjydXwABoyd8=
X-Received: by 2002:a17:90b:1a8a:b0:3b8:a697:fc69 with SMTP id
 98e67ed59e1d1-3bbbb8dba37mr672325a91.42.1797921494926; 
 Mon, 21 Dec 2026 22:38:14 -0800 (PST)
Received: from cs20-buildserver.. ([49.216.254.11])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9a6afb8aesm16027996a91.3.2026.12.21.22.38.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 22:38:14 -0800 (PST)
From: Jim Liu <jim.t90615@gmail.com>
X-Google-Original-From: Jim Liu <JJLIU0@nuvoton.com>
To: jim.t90615@gmail.com, JJLIU0@nuvoton.com, trini@konsulko.com,
 jerome.forissier@arm.com
Cc: u-boot@lists.u-boot-project.org, u-boot@lists.denx.de,
 Stanley Chu <yschu@nuvoton.com>
Subject: [PATCH v1 2/3] arch: arm: npcm8xx: Add A3 chip ID
Date: Tue, 22 Dec 2026 14:37:38 +0800
Message-Id: <20261222063739.2426436-3-JJLIU0@nuvoton.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Stanley Chu <yschu@nuvoton.com>

Add A3 chip ID

Signed-off-by: Stanley Chu <yschu@nuvoton.com>
Signed-off-by: Jim Liu <JJLIU0@nuvoton.com>
---
 arch/arm/include/asm/arch-npcm8xx/gcr.h | 1 +
 arch/arm/mach-npcm/npcm8xx/cpu.c        | 5 ++++-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/arch/arm/include/asm/arch-npcm8xx/gcr.h b/arch/arm/include/asm/arch-npcm8xx/gcr.h
index 20230d64e6b..ecbebd4ea42 100644
--- a/arch/arm/include/asm/arch-npcm8xx/gcr.h
+++ b/arch/arm/include/asm/arch-npcm8xx/gcr.h
@@ -13,6 +13,7 @@
 #define ARBEL_Z1			0x00A35850
 #define ARBEL_A1			0x04a35850
 #define ARBEL_A2			0x08a35850
+#define ARBEL_A3			0x0ca35850
 #define ARBEL_NPCM845			0x00000000
 #define ARBEL_NPCM830			0x00300395
 #define ARBEL_NPCM810			0x00000220
diff --git a/arch/arm/mach-npcm/npcm8xx/cpu.c b/arch/arm/mach-npcm/npcm8xx/cpu.c
index 4deffb7b845..746e34769ec 100644
--- a/arch/arm/mach-npcm/npcm8xx/cpu.c
+++ b/arch/arm/mach-npcm/npcm8xx/cpu.c
@@ -47,8 +47,11 @@ int print_cpuinfo(void)
 	case ARBEL_A2:
 		printf("A2 @ ");
 		break;
+	case ARBEL_A3:
+		printf("A3 @ ");
+		break;
 	default:
-		printf("Unknown\n");
+		printf("Unknown ID(0x%08x)\n", val);
 		break;
 	}
 
-- 
2.34.1

