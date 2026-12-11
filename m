Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22FCA606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 13:37:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=RbN1D6p6;
	dkim=pass (2048-bit key, unprotected) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=B9QhwAxn
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CB43A605C7;
	Fri, 11 Dec 2026 13:37:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nJQDGm-ObfEz; Fri, 11 Dec 2026 13:37:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 196F06061E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796996268;
	b=iopdpUtVIbaqPBULEM/KIlUqJbAkSmkqVI0fqZOfQpcIxI51oQnV1UiHQ9U2UGCYbEhc
	 RHaLjbZJZ5gez51yqCfAN6QfNZVdDyZYiSsGbKsrkHWYI0J4i774XBo4qBV7HN/X6wOA1
	 f7VLQ0pQFH0J3uXdGRqYtEpowC8Ari65gNXBYD6Ak5vZ6GwOYwQKxqvRsPuX1Mb0DSzGX
	 guUHXlrkDXSfiWrA7iJPrFmaBDfAcqcii0M40bNHGsmfswUACrXyk3uiNIh+rmZY0HStu
	 gOvzD3Co1qH+TjpoaP+IoIpRWyO3tDCm6SvRkEgrN19C4V5Mt3zBrVHGoGJd5/FaMZQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796996268;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=op1WFra8wYpnvSZvQrJqIZDWVAAYkVJd3lCEiAEs8Ro=;
	b=rvJJKTqnPE01lkJXqbsTVBKtrsSePnMGZjEF2QeHTJTunOq2DfrLxajeStElHZRFgjEc
	 ieutS2XiRPxftYu+hS/J+1Zuc2UiMHw7xW1BxAjVbHr0siSVHftrPR1uE49myL5ebvCeG
	 8V/tLEFs1KcCUtHv9o80DgUJS4Tg4eHmlqL3elRVkyckDPXKBNW2qqhLMzpdsnCVY/woH
	 WrZu+iyTKWsOyUBLJAJTAlf/tRjSl8LHvxFo+EeZ4WJpZhFLhlXdsPdViSPvkUfdyjFTW
	 TbwaAKzKF2oXyqf/2wuFAkmLMApN/6keohcerPbyAC7/Oz3VktD8cFHz4J1fCrzv0CQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796996268;
	bh=op1WFra8wYpnvSZvQrJqIZDWVAAYkVJd3lCEiAEs8Ro=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RbN1D6p6nO7VOdouPRRHar8rVAyb2MB5+WnNHi0ghkIpPuhyaEWCY14uf9jKI0gOG
	 pT0G8rxAIceU5b038vnnKeCclDhlyoBifhrlcyn3K1py5piLc52AkP9Od1GQj9AJX4
	 JNoaQ6/9GGAd/xEVpSz8t7/bcUF/pV1TgoirHV9W13GfTK1oRAt4lTDeMXCvFUVkGF
	 3Vx2uhPQGTqC2+wMkW3pQGxod0wcIDA9S5EX2HcbhG47+7PtTcv9mLX6Hlkxz3sQgB
	 gVFbWdVzMd38z+fCQPcMOG1KVBrmPmeH1v3KSV1vgLy6zbJv6K3kb7e6q7nKldXWiI
	 BunClHm9ZoSLg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 196F06061E;
	Fri, 11 Dec 2026 13:37:48 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id B95CA2FF
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:37:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9F67340A99
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:37:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nPtss6s5xd0T for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 13:37:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AAC0540A97
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=robert.marko@sartura.hr; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256
 header.s=sartura header.b=B9QhwAxn
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp4.osuosl.org (Postfix) with ESMTPS id AAC0540A97
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:37:43 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bc2a925194so5461595e9.3
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 05:37:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sartura.hr; s=sartura; t=1796996262; x=1797601062;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=op1WFra8wYpnvSZvQrJqIZDWVAAYkVJd3lCEiAEs8Ro=;
 b=B9QhwAxnbhor9WadMa4dvuEBpuUsgw5ub2dFcPfJfXVOIrzsPJEzRHH0CPAneJLjfC
 J0aZxo9kpNeDjeOMMQwl3l2Nv7XMlDzsyOAvC6v9lgb4xjQdz0DA6xYpO16E5kp/ZyhO
 N7Hvwg/0vQZZiHvbNIq1K0p13VWCTgieEFkIa6tmfjnQB3cBHtccLIeH7BiErp6JdQMr
 scAcOhbJ/HrRZLHIyKC53oJXzXwJuXKOvuNxNZPmPX/zbqVEXnDX56uFjiZZL+GRbesA
 K3vuQllA2ytf0if4OW1Kx6wsCHAemCwVLHMI6OOmF2tYwdztet87jt1KEjPJNJIK8i7m
 jsQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796996262; x=1797601062;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=op1WFra8wYpnvSZvQrJqIZDWVAAYkVJd3lCEiAEs8Ro=;
 b=REk9eHq2GrT8rC+0qFjZ26ATiTNCe2aJ6LZvfXMcFsRfrxG5To9Q+mVzUJFH+aLtNr
 iYoQGMIyl3BJDAs+oK9UnC+8HQfrWjd6rB/j3pzQtOaGVqitVCoU+ixogQA3tSI7p0EY
 v6C1qy7W09RLRzYhCPEzupbGq6do3kVLORuyMokBBu0quRpm4QcJAiKxZ7ntLBowvg6r
 f42K6OvB2qBGjGrZPK88CmJI+EWwM0LnPmenvBqGPaZOgw3mSjlANmLoBxn5piJxDk1p
 XYNSIvZYg8VFd+8Mr/lRc4GXujkwvcJDzAwc7idtIpxdLfPP2xb+0IKsTKGa2jSk4OQk
 z/RA==
X-Forwarded-Encrypted: i=1;
 AL+hErH0/zUTm7ucJTKyShHhXXYm+0iPgvE6t0Ta/cTVttb7vxwLo5PDYL/CYfcqbZ88s+y/ONV2/N8=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+73W+2NikO+XjAFRK8klEQmGjXVdfjAbgaGm+nO6V0DuE6bxDh
 vXkd8tKZDMeZAZg4X6DJJOWLRxmoSSPbSsp1uN2EEmSB+E7P4Q7U/s2ldyh1Tgu3n/A=
X-Gm-Gg: AZFdTZeVFK2d+3L0xD9d1QGJ8wkHG7Odpupqguhnsw8/RAxs3A4hms59nHNh4JPqgs5
 00IKRI+s/aB7mC8wtldVE1ss2gTDVrk7jQS4Jn8peZTK7Q2lxYJkgiLR3GlsopYXavnODTI3phX
 uXb5oMAehE8WLQKNE+eHjyJAtFZ4hZc3fXUohWkGwq1Edng7bAOYnEmvqht4VAm3h0sWdC5qkZ7
 N4m55et1aj40m6YH9xh6c2pa5dWEeqOsvgC5kLXQ8lm2jzYc8/io1ly2rUvF4FhUtMnoyDeGLKK
 xOSS+WR+A0rc6r7eHzDSXPWCvv6B23PESuFKCd1E+zbiAo4jof8OqrEV2ONYoGywzd2V3Oip0R9
 AD2QQzt4JkdgLLX2aWo1ttG62gyEXuceZeECjKW/EkW0fneYVHEGIFmpaO3qZK5kr+Bturxd7C5
 tlB7hk3JDHW3ZqYKdMITQzNEau6NU5qHxQN8QFIXnFf6dvJHc6/DuT7+MqCnyur/ZZpmwvXEdNE
 tznOEhEY1DpeUSebVunPudTrAg0R8QTgB1hXik9Pi8LDCRhkrrpP7mscjO3XIIICw+Q9hfTr7TH
 H/R8N6tpTNykFZvbZVzGMS0XK3VKGBuT4A18YMvStHAM6g4L6R43YS92dNrj2CXZCs322PFL/ie
 H7QsKFF0ktBmO+lfifeIHrOsKzc1I9GDFv/uuqs/ofciAlZNvjy6pW8AgQx2FtS5LxtO53NJ2eA
 AsWH3Hndn9GTC8oNO61WoclC9k
X-Received: by 2002:a05:600c:8011:b0:4bc:1bc5:6d79 with SMTP id
 5b1f17b1804b1-4bc27a17a59mr53113735e9.18.1796996262228; 
 Fri, 11 Dec 2026 05:37:42 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-143.globalnet.hr.
 [213.149.37.143]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a469c03sm80647865e9.5.2026.12.11.05.37.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 05:37:41 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: trini@konsulko.com, lukma@nabladev.com, hs@nabladev.com,
 ehristev@kernel.org, peng.fan@nxp.com, jh80.chung@samsung.com,
 tanmay.kathpalia@altera.com, jerome.forissier@arm.com,
 marek.vasut+usb@mailbox.org, u-boot@lists.u-boot-project.org
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v2 01/15] arm: define ARCH_MICROCHIPSW
Date: Fri, 11 Dec 2026 14:36:19 +0100
Message-ID: <20261211133730.975206-2-robert.marko@sartura.hr>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211133730.975206-1-robert.marko@sartura.hr>
References: <20261211133730.975206-1-robert.marko@sartura.hr>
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Define the Microchip switch SoC architecture before the driver patches
that reference it. Keep the option disabled until the first SoC and
board support are added.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
---

Changes in v2:
- New patch. Define ARCH_MICROCHIPSW before its driver dependencies
  and keep it unavailable until the LAN969x target is added.

 arch/arm/Kconfig | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/arch/arm/Kconfig b/arch/arm/Kconfig
index 93a0c663043..b54e145ec2c 100644
--- a/arch/arm/Kconfig
+++ b/arch/arm/Kconfig
@@ -883,6 +883,15 @@ config ARCH_MEDIATEK
 	  Support for the MediaTek SoCs family developed by MediaTek Inc.
 	  Please refer to doc/README.mediatek for more information.
 
+config ARCH_MICROCHIPSW
+	bool "Microchip switch SoCs"
+	depends on n
+	select DM
+	select OF_CONTROL
+	imply CMD_DM
+	help
+	  Support for Microchip switch SoCs.
+
 config ARCH_MMP
 	bool "Marvell MMP"
 	select ARM64
-- 
2.56.1

