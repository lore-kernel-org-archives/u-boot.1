Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72E7E606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 07:24:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JetD5O0x;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OVVepuqW
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 479B841202;
	Sat, 19 Dec 2026 07:24:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id t0yi0vQwH4Sk; Sat, 19 Dec 2026 07:24:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 99AFD411CF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797665082;
	b=PmRJc20knUe/yCl5d5miQQRslbarSzQQuNa6bRTZ/tMDMcDj3WHI4gSStGNvT/me1vSW
	 eKnoh0/3tGe2bMKXvBya8mmq705XXb6iihoZk54ySO5k/a9ZO9X69jYtxioJzIp3AtXiv
	 jKDFiSTaf+alGamL84d18RF9Id76OePtWW2dwKxe/c7nE2BKxKlqS3+4miNOPBlAOPK9D
	 0uCFRqX1W3NFVzf5F31tP8+FboojjZDcSvmdDugY7/PA+AgrA9tuTfeYHu8HW8h64x+Os
	 mumJq3gvADL9cmgKk5tKdzZLQihItBCRN77Ya12Wl+9qJH4iAyErYJXxSwimKHHaN1Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797665082;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=PZWTTt2oj2XLr1yIVd9/0ws3g2KwYZjWxafuqNtWHkI=;
	b=CuP+EF62rAOOy/YUyUVbOU63et8IPa4ypZ5wUVSNngweIsurKcvKnPHOsgaWVDANkdhS
	 LzXyPUbGl9vJAvQVDnq7k8iWlA0TRk6JsPv6IOPVDwIeE0AYddTYGbfWuZJ5P0JdF0jee
	 aP6ksm0vVK7+361Oj0GlEzyz5UgGfmWw/JwhuckTe4FMTdPKOk2ejeW1T3MZMHVdWJq5a
	 vH75X5UDzQhIFYZ21WoW5I84R6V+1QnD4hkwT3YJ8YGbWT21mRzbmcUq8T6zEW6yZNgsH
	 KBtehpjp9ZM31bBzwG9/K4hwZahPl+2tuiowzmrGpxEPQ6Xqa5wR+a8X9RJMLaRdpgA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797665082;
	bh=PZWTTt2oj2XLr1yIVd9/0ws3g2KwYZjWxafuqNtWHkI=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=JetD5O0xHKYb3CFtDijZJb0kF1LeDjdpIwoNE6sQe32XWQGh0fvXBG2edsx6JBI01
	 tGDhuetxN7s6ws+TOfzPevWqqzOqyYAin9R74WuXL1WCDgLsCl+JzPUDi2J8tLYalx
	 RmTzgil0V7lYlAkKEd3o9yjK0NrNodeU4eV3UT1dXvYgko+mCYQLaALjqJHroD4ly+
	 hmJ99Ts7YVXkZsy7I7sOoXE1KkTqkg4zLKZ5mHqD5dsAOMRteseyzL+WIs/+4XlSTX
	 kwOjJRyBuvtZAwgdf+fSZg2wZxP7ifSjqMvfpTiiNr/OfKuA4HuwCrLNl9cWU2e0m5
	 8Ab5+t7bVjgFA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 99AFD411CF;
	Sat, 19 Dec 2026 07:24:41 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 534C230A
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 02:47:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 42628810FD
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 02:47:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xAKufkAYINbO for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 02:47:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 75760810EA
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::832"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::832; helo=mail-qt1-x832.google.com;
 envelope-from=pmazzini@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=OVVepuqW
Received: from mail-qt1-x832.google.com (mail-qt1-x832.google.com
 [IPv6:2607:f8b0:4864:20::832])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 75760810EA
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 02:47:09 +0000 (UTC)
Received: by mail-qt1-x832.google.com with SMTP id
 d75a77b69052e-5603d476bc8so28866181cf.1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 18:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797648428; x=1798253228;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=PZWTTt2oj2XLr1yIVd9/0ws3g2KwYZjWxafuqNtWHkI=;
 b=OVVepuqWqDRQGMAJwYxSRnaVpQD+3i7gLb8h9PacZIuvd0DO1IhxBbixCVGXBY9sQT
 VAeJmxrjoFPARBKThf89QawqEDXQqRXHGoWNg8NBauukbweC9wd9LJmW/mDWL8fY39Gp
 vGPe0JlLctCjUBhBOLaahH0fQILrSQO0j+up4sn8OFPS1dPNFMN4GLB0xCPLxLZ02cVJ
 E40MVawp5JlZDRb0qkaWiQRpmrr0iNwmLoO24Emm2d3tNCGZFRZuz7i/uEsUzFHwympl
 keAcfNVKjqWhi2OrdSXEqJ3G4AYX2v9CPD1FO0H89yUxEfB5gsPkTK/fLN+mHr7EhfSJ
 QHAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797648428; x=1798253228;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PZWTTt2oj2XLr1yIVd9/0ws3g2KwYZjWxafuqNtWHkI=;
 b=Js5C7bXalTyo3Yz8wsb5bHiIbkoXgHxqFpDe2pSnE1682MgyElbl89Z7rcLoGOglDI
 7Zfsk+W0tH3whcvJ8agcGqbUDIi7CK9VZhr4Q42NFnOYWxHpqXxsm7Z9px+Bf4Ob9Hnn
 OdPW1U+58NqpzW0mrig4tgScpPIgfZQMSyTXqmPI/nAcjc9Wb/liZqnHDfo1VhVszWbp
 jCNguUkGau5ebDyBuVjf/aP8VNY1UrOKjb27l54s5JlPLnC58ruzAqPTYSN5GQLNmUpW
 LEO9gOB1KgtY0zEsXwydvo/HwhmAZbAlVSCcjzp4byQLXWsnoNam5GzaeMRLrrJBUnm2
 ofWg==
X-Forwarded-Encrypted: i=1;
 AL+hErF2oSVfalgvJGYojP5WGXLdjJd3amech7SAlu0i6wxkCzu6fPHxBpIrFP1cixuU1frKdVUFIZQ=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHdEQx0C7ofWEQNu260G8UkWr+ophJs3ogPVb+r6Duzc6z28smV
 Q0GQKLsIs3TAOw9nLXVCAUlymP7HTLsbB1QBBEp33sBc4aL4ZsEjFK4wxB3o4m5S/5g=
X-Gm-Gg: AZFdTZfbNyJ+ICvI8lu4SuiiuIskKPWAG6xQl/npKBqJkMoGiMIOS7KATXUHdGrjfNH
 aornSMioKjGy/pWuj5e6oDwuuSfoZB6JkUj7OFhZ+9k7ilkXlUzXRgmxWpaeal0dc0jyShvUdnd
 2YAQWQU3GYKLCM1NVthVq4qZy+MP2l9hPdwC35Pdct+gPgyoNWgYVhq7DKN+MU/A0OuxujT4QR6
 WeO0T3thgdbIRkI14AyZKoeduUsQ9kAVbv+HiEXKUHgsj8Bt+fLNiAPzVzXHxafczA/FzPbTv9p
 akyBMwSOe1XJBQ7vMEIsCSlaQMA/A+nDt6yHqJIOGP80YgVf7MelxUXZO0CnOM+M4k5tGm6Tw0L
 e0Lq9XflSLW14VCtFiptIjHeFSF5/zQXpfz70MtVkgDjZ0CJ9/4wALu2XDiORbXkmfU3oJrLOs5
 QUg6F/jf4LdOsICUbWP3FouaxaY1Zryq9Ma8gliuEnUrfeH8VDGTSp/u83K2KuAhKzBWo/p+F7D
 Rq8hexY6HST0g/+ZrSS/XdMnOSPAA7nRNZLeouuJtp4chuWs8pN7wyJZN4YnWVAtm3+87juHjym
 AydU4ZIaqBLDbFkvzIV027BXmwikr1mtlRCdy1filGIq5hua4xyAhuXIbB7PRCHgTD47X5+Xm8J
 X
X-Received: by 2002:a05:622a:14cc:b0:560:2a64:ee82 with SMTP id
 d75a77b69052e-5606a4899bamr10487421cf.4.1797648428094; 
 Fri, 18 Dec 2026 18:47:08 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c091:400::4:7657])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5606a66d768sm4365171cf.20.2026.12.18.18.47.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 18:47:07 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Quentin Schulz <u-boot@0leil.net>
Cc: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Jonas Karlman <jonas@kwiboo.se>, u-boot@lists.u-boot-project.org
Subject: [PATCH 0/4] rockchip: px30: Fix MaskROM USB boot and the PX30S OTP
Date: Sat, 19 Dec 2026 02:46:42 +0000
Message-ID: <20261219024646.401591-1-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 19 Dec 2026 07:24:23 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These let a PX30S (RK3326S) board boot mainline U-Boot, TF-A and Linux
in MaskROM USB mode.

Patch 1 ends the USB interrupt the BootROM leaves active. Without it
Linux runs with every interrupt masked. Patch 2 clears the OTP secure
mode bit the BootROM leaves set. Patches 3 and 4 add the PX30S OTP
controller, so that misc_init_r() reads the CPU ID and checkboard()
prints "SoC: RK3326S".

Pablo Mazzini (4):
  rockchip: px30: End the interrupt left active by the BootROM
  rockchip: px30: Set the OTP to non-secure mode
  misc: rockchip-otp: Keep the variant data in plat
  misc: rockchip-otp: Add PX30S support

 arch/arm/mach-rockchip/px30/px30.c |  29 ++++++
 drivers/misc/rockchip-otp.c        | 141 +++++++++++++++++++++++------
 2 files changed, 142 insertions(+), 28 deletions(-)


base-commit: b322dc679d72bbfb5c7fb2690ef198c880054a66
-- 
2.53.1

