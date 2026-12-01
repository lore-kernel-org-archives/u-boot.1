Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D76A3606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 19:18:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=clnbi62e;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I2aIXQmA
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B4C3F60E0A;
	Tue,  1 Dec 2026 19:18:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id v9z3XjN4VGbs; Tue,  1 Dec 2026 19:18:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1057D60E02
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796152715;
	b=KdXRcNGcrRvq6SDDGiB2N5WM8UHPGKQzTXwh6oA8Ge7jaGzTUWCMGBKGgDzambOUxtW7
	 Qn5HbFAAq0HO84cBA2xwMyXrqSmZjhd7Cuvkeo7QG3isb3rZNavsDNQ03+Ycc7m73EOEh
	 xQzDoxDAkFhVyJ7CbAxMXjmIZM2tZGOGxTLhBM3J/3Tpgcfvnokez35uyHdSQlOe1lFI5
	 FvEdzZZIvOYp6DUKkHlbVdDOagFqBbiBctH2T5WTDkpBmnjod1Iyl0bTrWanjCFn1m7MY
	 l9WZ/avYhMfrA02YoQkASGKIZnLxQa14QrgK8ctrZC3p5Jundjwi4g4gXEgHPXK0yYA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152715;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Sender:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=rROS8eOfieRpEQQ3lFqeU8ClEfimyjeHVLe/WAa3x38=;
	b=F2Ut20J0EGEk6ug2z+lanHPenfxh7yGlY3uIsrPRttTPO/jof37JcXRgVqjto49aDiPL
	 lnldpAVnmkbPp4pbmcTrhUmtXl/DB7tFz8pBOBYTDWZr3HyGfUrEUDMDY4RKKsD7N9QmH
	 K82aC1TQMGRGNVx5CVhzNS0hby+EvdzzFTEljqT+wUdc6Sve+KxilKcHtxDv8qbHPo9EH
	 JnL5dpzfGtCJb+r7z7rGu61cSsblKaXH1cCXkWzH1e+riLSJUB4BcXd5jLu3kx8bDMWwf
	 j7jqN7g2MJTvUH+GZC6wxt/CmpLbjhAzrmUk7Ee95A6PUsUw64CfK8Sh5uLXNFyRAIw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I2aIXQmA;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796152715;
	bh=rROS8eOfieRpEQQ3lFqeU8ClEfimyjeHVLe/WAa3x38=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=clnbi62ee++ykcyU0pmcB6qcDzjk2efJ07OCLVxDZjWg1kk/3w1tOce95Ihz6L+8O
	 5fdk9j01VLrYTW2HBdgqWixc/bjoVf+23zlqa8SrvPu9PZIH8v/KronpIhurKMEehj
	 n9laziQQg62gEuOSisEgd8pGirvV1Q+Tz/9EPW69xsgnfNer1KX5+jB+qUNmsCeEVI
	 94uUjwFSIwAGZnL3pPO+8twAWVtpmOCHKJOJ+a69trj85l848rrBnandofS9eaXWfG
	 TX6ixoS+Hfjfa05VHiGiE0kBkkSQ13nG36dZfHEux9iZegJh2lMsa/PvWlkDr5WoHG
	 1EGnehkVMxRDQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1057D60E02;
	Tue,  1 Dec 2026 19:18:35 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5797249E
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 19:18:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3D49660D77
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 19:18:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uvwyosxI-vgC for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 19:18:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 51BCD60AB0
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com;
 envelope-from=massimo.pegorer+oss@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=I2aIXQmA
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 51BCD60AB0
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 19:18:26 +0000 (UTC)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so114164255e9.2
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 11:18:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796152705; x=1796757505;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:sender:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=rROS8eOfieRpEQQ3lFqeU8ClEfimyjeHVLe/WAa3x38=;
 b=I2aIXQmArtxcObCaChpmoXLtqJq0/JZkSPuBcQXL9Vqbs/BGVm5mRxDREa1+CcQ8Bk
 bXowgBsMAY/kI3YtRCmx0/5xeCNI7yXXh90EjmtiGlU1zYvi0cu+DIBSrCvUDH7r0eIn
 8rLfGnoLvDWxGNYuezOuSExpHIRZ40jTj/gfHyhPKm66RFbWSZNf0hym5CGVStMlTx/x
 6Jjv9O9lPmRlkLKX7u53+LisxTl3VEoSKxBedQCZfZjAXq+H4FWxGbxS/fnQx/0pBV2o
 3YcNXn7G2ceivnf+BDfvqt69z0ZKR68ejlL7gVXcSNrj4c7D8UK7c6kt9XJWNUCz4W1c
 yBCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796152705; x=1796757505;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:sender:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rROS8eOfieRpEQQ3lFqeU8ClEfimyjeHVLe/WAa3x38=;
 b=BU+V02ehWI0kzThoe6iylAzUINYGCJbVEckm+I3DMCIhZOUPn9Od6WJ8JX4zQTFjDg
 NAyLmTdK7wjDZVB/g7Edm3F7y0AmI/BkP32d41uGtgKfb2oFZ2FjlW2uV2vpOibLaYUI
 3JNfkEwi051Nyyv/NEvYR2xPNHUEyU+wVHGq/yA+7cNvGMzHI0G0p10PzW3JroX8Bb1z
 XOmTscPhZEV2q1fpZUFgVscHxXm/Ogd2aQ5FDSiulBrf7y2Ta0fmb/sGFhs0fRHnVGQD
 dy9a64jwOhSgKIJlFyPf4SfwF1PYboCXbOYG7HER+spHcTqTAfJAUnErVkP4SgoCuMPj
 MxQQ==
X-Gm-Message-State: APuU4Z80pbafD+GdZ45uWGhy4F1FeNkBK92OnBPPpXuPwWsFCw/0uz2I
 ZUoeJwlJyYzh7F4+jGloCRhnbJnLpmOC9iYsXvtF3qJfdIfjLnjEoS5u
X-Gm-Gg: AZFdTZeq91fUkiH4akEOHRRuoV4LjEbZeoBQlQACxxwXQxIzxj11w3zOf0PrXf6EWyU
 weoA9aGX3Uy6SrW5cEJnbtXo1N3sp/sWO5V7Qv1ujjMsoqfWjLe1dYSEDAsT90S8FjqdfCdrf2v
 UbKsgdiAAGoNCJwdkIQYRSpb201aN2YR8rfEcsXjPe9pbCi7U3iBMbNOnIgJrTH6qheKeSdZcIF
 +Aeq/53Jn9Fs+4ZjI7CwcTZrWzq6butf6jJ41ySMVuCNrmtg+lp0W7YYPbflba95zyuCw3/7F+C
 7qZ9Zg8JkbaC3oFvTuoAzAKzg6Hlw62FyAd6QjMhwu4SI97pXWWD4W0VrNrhakfVu+R3pQmTvE6
 DkIRLHelRt+FGadJzRAqwuSqpH+UO9hAI5FcIMCVamVX/hMyWd/DC2dGbWKmdi6FrlqsHjE8XZJ
 wEDX1JxE/tAT+gzbQyMzEBAx/gBHShRqB9TconFcmZ8wE/g6yBXUvuVCwXbJmVRs7GYTpak0Jtn
 TFSP9ND97Gff89Z+n2x8PBzI10eiI91eINYn3aL8ZSLLuS8FqpT9QmVJSqZ086RxBnoekNePVl1
 znLRy1Df+69O8rew8EpF6kwPMt836xvvwtu0N9jH
X-Received: by 2002:a05:600d:1c:b0:4bb:9dbd:feb7 with SMTP id
 5b1f17b1804b1-4bb9dbdff35mr471761215e9.9.1796152704879; 
 Tue, 01 Dec 2026 11:18:24 -0800 (PST)
Received: from [127.0.1.1] ([151.71.134.126]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884ab091sm1400773815e9.11.2026.12.01.11.18.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 11:18:24 -0800 (PST)
Sender: Massimo Pegorer <massimo.pegorer@gmail.com>
From: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Date: Tue, 01 Dec 2026 20:18:21 +0100
Subject: [PATCH 4/7] mach-rockchip: rk3036: force SPL_ROCKCHIP_BACK_TO_BROM
 option selection
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-brom-v1-4-06f157a269fd@gmail.com>
References: <20261201-brom-v1-0-06f157a269fd@gmail.com>
In-Reply-To: <20261201-brom-v1-0-06f157a269fd@gmail.com>
To: u-boot@lists.u-boot-project.org, Quentin Schulz <u-boot@0leil.net>, 
 Jonas Karlman <jonas@kwiboo.se>
Cc: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Johan Jonker <jbx6244@gmail.com>, 
 Massimo Pegorer <massimo.pegorer+oss@gmail.com>
X-Mailer: b4 0.15.2
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Deselecting SPL_ROCKCHIP_BACK_TO_BROM causes SPL compile-time failure for
any build related to RK3036 SoC. Indeed, SPL config option is selected by
the ROCKCHIP_RK3036 one, and back to BootROM code is mandatory for the
RK3036-specific SPL implementation. Therefore, force ROCKCHIP_RK3036 to
select SPL_ROCKCHIP_BACK_TO_BROM as well, preventing this option from
being deselected.

Signed-off-by: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
---
 arch/arm/mach-rockchip/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/mach-rockchip/Kconfig b/arch/arm/mach-rockchip/Kconfig
index caa119e79c8..0f8a88dbb8d 100644
--- a/arch/arm/mach-rockchip/Kconfig
+++ b/arch/arm/mach-rockchip/Kconfig
@@ -30,6 +30,7 @@ config ROCKCHIP_RK3036
 	select CPU_V7A
 	select SUPPORT_SPL
 	select SPL
+	select SPL_ROCKCHIP_BACK_TO_BROM
 	imply OF_UPSTREAM
 	imply USB_FUNCTION_ROCKUSB
 	imply CMD_ROCKUSB
@@ -602,7 +603,6 @@ config ROCKCHIP_USB_UART
 
 config SPL_ROCKCHIP_BACK_TO_BROM
 	bool "SPL returns to boot ROM"
-	default y if ROCKCHIP_RK3036
 	select ROCKCHIP_BROM_HELPER
 	select SPL_BOOTROM_SUPPORT
 	depends on SPL

-- 
2.34.1

