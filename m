Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A31BA606A31F
	for <u-boot@archiver.kernel.org>; Mon, 28 Dec 2026 13:57:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=CfNqHt/1;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pb9ckrLa
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 76BFA806C1;
	Mon, 28 Dec 2026 13:57:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 55tSLjAxC2fs; Mon, 28 Dec 2026 13:57:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D9B4C806ED
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798466278;
	b=kN1v6KJVqqaKvONljI6JS8vCDAYq7BFtuGiPgWcjfuDTEoE2kzp00hKNE+h7wyUVT6o4
	 m8XMvBlImnYfo0G2JYAWmyW2mCLPGeIOPtGO0qPyRfJqCyy8uIyyNJnPfqjOLDsNs2V7i
	 BN2pTykweidhExOHrSRXMtk2f9cjwQZ/HE6qiFHburZqSDEiqEZFo9k9HqKkTYLh12Qy8
	 2EN8LXzF0xL/03ifRjnefl1fDlwBtzgrZZO8aqq9DplvJ8ota/z4mQAi0l0/BkuVTLvuK
	 fFB1FM6beyY8ZpcjXL8+9pnc6veGt1iF/eCRqIliNE4OoFrIRAFVJuc+LpoKD7Ftqow==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798466278;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=u1L5WmJEDCqv49ptaO1VGpVOwQp0+N/aoARQq5nP10U=;
	b=Pu6Dwniqt/p7bHLdWJHUcg+JGhW5g4nsXh51RSAozJcFPCLKklrSaSYEckBsJPZBv4Vb
	 +ueowC9b1B8ARYRZGVw/wM7JYavXRGTk6bJVKxZBhmirCMQNUofIoTTgfdE4oI3ePRQTD
	 fCaZ+eKDANQpr8xHV4AIS8wABIWs1sWWQij8mWoC4oQ0XHQ2RIAW59gCdN6kn5+UR0lD4
	 kZ+iMPLmofRCgPMRXqZbtuyoDr6a1sfkrbWpqimJtGqaNTQJx2PHCYMRZbOiVGCGJ6zpn
	 tnbnnjfvDAreSNW85K9Fd35aoHIrbrJacUhmum41a3ppUNQAvUWGWxmqkx8K2Ig9ckA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798466278;
	bh=u1L5WmJEDCqv49ptaO1VGpVOwQp0+N/aoARQq5nP10U=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=CfNqHt/1vTiUmAgZ3fIwTT6CcC680/GGXNkBKcegWOlh/lZu4/RsofEoojbODrU9E
	 c/x9y6hfGbRI4yZwgCeRWZY3SdhyBNeFT3I8hapjTgVTbanSjsgdk+i/eYfX2Mv86O
	 SW85IISfvda3IOzpZVYOgMGtGMH1z7S4KW74zHtCY19ETz2XYjRj0y68OAv2EWoVsH
	 AJz+Ly1d520RiHtpUhmmR/nyN/116qcfPl/jxCwMzBEtfoTTMJqfj4UnwCXfpt8x0x
	 r6skel6wUuectTmJGWonzKYN/Zhtbm1B0SyceAH263Z56x1+DvS8Ll3tGh6Jrc5EXU
	 mZWl+/93QoZ9g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D9B4C806ED;
	Mon, 28 Dec 2026 13:57:57 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9E7E149E
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 13:57:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8463D400D6
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 13:57:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ScYuM9tTDuBt for <u-boot@lists.u-boot-project.org>;
 Mon, 28 Dec 2026 13:57:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org E7259400A9
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1334; helo=mail-dy1-x1334.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=pb9ckrLa
Received: from mail-dy1-x1334.google.com (mail-dy1-x1334.google.com
 [IPv6:2607:f8b0:4864:20::1334])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E7259400A9
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 13:57:54 +0000 (UTC)
Received: by mail-dy1-x1334.google.com with SMTP id
 5a478bee46e88-38af265f23cso11753025eec.1
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 05:57:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798466274; x=1799071074;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=u1L5WmJEDCqv49ptaO1VGpVOwQp0+N/aoARQq5nP10U=;
 b=pb9ckrLa/P5VMLqq03WdDMTARL7pXsKAraf8hWRYEKrA710X6IjhnsfF+rj8vP2Q+a
 Z2PcFAJMD/lkykvdTM/9LPcUPdmunAeDA9f2vNVNmgu5Aw4iaYyM6g4lkjHMqRzzw3z3
 i2FUjrbOMsXFaoZtVzW1YbbgLF0s888dIT6DY67cV6CmcS9DwmShiR5qFknorb5i+ZwG
 Maz2MF4puCEBC2UhfjcljQRBJ66IAqGOYtaVZDxIPHd01QD6a5kkEiKl0kiEVQj/1BNd
 CjOYk9yPnXXrjJ2VQ4ToZBthYEQsSTA8BloKFZcQayvUFTof8y8aT1NWeNDa/YdWoZvs
 OarA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798466274; x=1799071074;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=u1L5WmJEDCqv49ptaO1VGpVOwQp0+N/aoARQq5nP10U=;
 b=r6d2U87Cv7eZqnoOUz7ulfG6J+lJfZl3qdUS+aYZ8htvCmQvVPvWaC46YMG751JG6g
 pMl82cW202eTJWIQ6W8pg3RWrqVOdFTZoskN8mxEJ/c6w76ak1CU4sW0qHV+7Nd78my3
 MbFfHVSEx2PhCeSwCRW0qjDkL/CUYlpgaqABfW7p4zeMuasTE1HKdvhsxZqob4tTvibt
 hc342dlDI20fO7hQp6TZ5SPZItfDVZiq8qbgXzFKhtW09jmsJ7LkgTQyILnlDPWPMBeO
 WO1M2o0TRByW4q/y4QJv4g2lj6lMelcQkx65IueXy34ouRC3V+ZMq/D85qVF8cejjI1P
 2Vxw==
X-Gm-Message-State: AB4q+uEcPNn57lsiaBtio0HGsIMCgFbFzvaEHF3ly7OJTuMqdS/oqpiC
 3UNah9I2S5io0ITxewQLhc9SjVELa8Bf5rDDB71rC6JoDI/PKD9HKVBQ
X-Gm-Gg: AZFdTZeWLbQxrFoRzlKg7fK49hv9PnPAbXsNrIVTE5tAJiHrD6e3vOzhykdgj16/Iwp
 bG8glPeBJAZP9qqhwiYpfvJExVNxp+r32RGIWMHd31ffG8FoOITETBRBETkyRAMO9178jl9lLnf
 d9ibMfhky1Zi7/gb0nvUnjzzovGIx4NClxlS2f2fdrkHVbvxNCIjOeYIgAfLOE1vFM9uvEno6+T
 dS/oHpI2TJFPfqLowxdU9dJ49NieMHZFjOMtd4l3ZakFZzDa78J+63lb827/tcM3i7HyDvKn0rr
 CJxHTtgNoc0u7hDGp9WJps3vmOdGE7fOrIafzrvSS7z5OGSbIS0cO1atFyxkvSgGNGVcz5boILm
 EJux8dkAVI3ZfCcjxo3P7KD4MlA12E9GAC7utdMoIKiXduRWeJvpWo1Aws/HdquVT+tUv2NGn/C
 WIpcsMiztfUNQZ/pGqWK3JJjVak1KuZblFBlU1bQXRzqpT0HMT/O3W8I3KpziBi2Vcnt0kBxxsk
 nTu4eabLeYy6GjtsrSsws5yXbBPQGBt+6pVbeB37Uggyrp+5cuNH491HJnfxkdzC7BIx6U//fli
 +vgHdxTZ7exkE+Isp1YT4+jB8Q5FmE7wq0qx852JbTEgpSF8A7J4aI7VhIihoTHDR6K8/BnY8RG
 dbxjOaKGwMUMgMiB4B9GYEUUfwJTLba35PVr6L30x6M0=
X-Received: by 2002:a05:7300:1888:b0:389:c27a:e550 with SMTP id
 5a478bee46e88-38b27835666mr29973261eec.25.1798466273532; 
 Mon, 28 Dec 2026 05:57:53 -0800 (PST)
Received: from fabio-X870-EAGLE-WIFI7.tail2bb604.ts.net
 ([2804:1b3:a801:fbf1:c13:89fd:300e:4f63])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d065532a6sm52429116eec.25.2026.12.28.05.57.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 05:57:52 -0800 (PST)
From: Fabio Estevam <festevam@gmail.com>
To: trini@konsulko.com
Cc: u-boot@lists.u-boot-project.org, lukma@nabladev.com,
 Fabio Estevam <festevam@gmail.com>
Subject: [PATCH] arm: mxs: Enable LTO for i.MX23 and i.MX28
Date: Mon, 28 Dec 2026 10:57:46 -0300
Message-ID: <20261228135746.218594-1-festevam@gmail.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable LTO to reduce the SPL size on i.MX23 and i.MX28, where SPL
runs from limited on-chip SRAM.

With arm-linux-gnueabihf-gcc 13.3.0, spl/u-boot-spl.bin shrinks
from 8356 to 7636 bytes on mx23evk (720 bytes, 8.6%) and from
7824 to 7624 bytes on mx28evk (200 bytes, 2.6%).

Suggested-by: Tom Rini <trini@konsulko.com>
Signed-off-by: Fabio Estevam <festevam@gmail.com>
---
 arch/arm/Kconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm/Kconfig b/arch/arm/Kconfig
index 068f5d35bba..95a4ffd30e5 100644
--- a/arch/arm/Kconfig
+++ b/arch/arm/Kconfig
@@ -973,6 +973,7 @@ config ARCH_MX23
 	select ARCH_MISC_INIT
 	select CPU_ARM926EJS
 	select GPIO_EXTRA_HEADER
+	select LTO
 	select MACH_IMX
 	select SUPPORT_SPL
 
@@ -981,6 +982,7 @@ config ARCH_MX28
 	select ARCH_MISC_INIT
 	select CPU_ARM926EJS
 	select GPIO_EXTRA_HEADER
+	select LTO
 	select MACH_IMX
 	select SUPPORT_SPL
 
-- 
2.43.0

