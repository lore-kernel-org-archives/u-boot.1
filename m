Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53DC3606A31F
	for <u-boot@archiver.kernel.org>; Sun, 27 Dec 2026 23:50:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LdEENwpB;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=UnaqpxzC
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B94DD405A2;
	Sun, 27 Dec 2026 23:50:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K7xDHiH-MWRz; Sun, 27 Dec 2026 23:50:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 14F9440586
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798415408;
	b=Y2OH4+FCe9Q+cK0Z86QJlN49pcW03BGSwcFM9atE4mSsNLjXy/YxhYWsukib7/0LJqj8
	 uBRpwYdcq9z2igDPUfNOMJj0labQFi3hG4YsZCNmkLD0ezinT14xZTsaRuhJ7/Om+ZX8K
	 3+Y26QxBASytv9qyQ+3PSsYoQH9wX+9W8IIybivEBbWAcyYEmCHuvg8oEnsTHOGKWmy6C
	 +WmafgZcC+a6SBIVA62L5tN9eqJEUH6whOhj/T7ilbRZYjWxYwm3aEGd3PahVvWY4Zyab
	 lpXrX3ptsSM5txeAn0BPQxzpWUa5n62kfmz7QhJgr0OaNZgl2z5sRGR7PkRGhr7duXA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798415408;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=BBfTYvzBra9gQzSqflhfX2+2hYg1WMYhq7DubCRTg88=;
	b=tVwatPJuYBMQ9wAQbejZ5UfbZcSK8aPsLc2SEAdn8A8mj1Wx8Q1qOKFYSzlNadlS2MkW
	 2ZQ3cjHQVfJ8+YwdhDhymn59pUIDQlNCNRLtm85huG5UR6M55JnINFBsxtrjS3WGLkcHw
	 to9UxzXQX/H/lN08uJLq7ycE9l+Of3+TlgbsMlYgEiZS7qg3txNIjjw0DMZkmkTfImgYi
	 rFQCNn513ujclLkibS0Zl5rFytQspdhEp2ubc7EjB+tanYgRrRFY2E3cYccPDFawHcxS/
	 boTRKBX3ZjfWsu1KxPBWuMLPyHLEcABxpqtovpghdMl+oBkQx+Pub3SSJXrSP6KbNrA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798415408;
	bh=BBfTYvzBra9gQzSqflhfX2+2hYg1WMYhq7DubCRTg88=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=LdEENwpB/Fguuce7qGo4bH7VwTFt1RX4SkyzBzBJmqLWcVWK354UehFjxQ47KOY1y
	 ztvlu86av6eyjKlAgrt01z9DrOq0Hpx+VjPgVE1GXORLfd3WCFkfGpIAxCkPB5wrwS
	 HsTEjGfO2qjVeN6JIio7uY25PV/yWUXNiJ1FPSxnRYpAr42y1oK/qRuaopFVdHMkar
	 MJ6Y3MFTysx5Gwn5c/UmFHdDo+OYD9M17MQkOQP3cHywBfgWh/hDI9NLtN7ltpgY43
	 weBH8CJJhYiFRpaMeI+eJU9tH4WJEI5pqiDKcQuX02xZtJekLZerOeMM3toY2sFY80
	 FO0Gn6x+Dx9rQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 14F9440586;
	Sun, 27 Dec 2026 23:50:08 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 999C9296
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 23:50:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8B3586060C
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 23:50:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OUxXVZGiIK4w for <u-boot@lists.u-boot-project.org>;
 Sun, 27 Dec 2026 23:50:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D2BE660608
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2f; helo=mail-oo1-xc2f.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=UnaqpxzC
Received: from mail-oo1-xc2f.google.com (mail-oo1-xc2f.google.com
 [IPv6:2607:f8b0:4864:20::c2f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D2BE660608
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 23:50:05 +0000 (UTC)
Received: by mail-oo1-xc2f.google.com with SMTP id
 006d021491bc7-72fdbc0d8f7so2736855eaf.2
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 15:50:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798415404; x=1799020204;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=BBfTYvzBra9gQzSqflhfX2+2hYg1WMYhq7DubCRTg88=;
 b=UnaqpxzCNt1uKzJVOfep63zR/ahWIPdpEpEQJPx4+VHp/C+rBV5otFjDMTs8EZlmR/
 kyWmiP2CeU/K0crOJ5GpC1aDRAHoyXoa1rIewt6iOni63w5gOL4RMSqqHE829W3QfGYO
 tDWlhIAycMJlO42JP492dvWG9ynwpgBntk17c=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798415404; x=1799020204;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=BBfTYvzBra9gQzSqflhfX2+2hYg1WMYhq7DubCRTg88=;
 b=clCSUZNkGH4sUgjmeloHu2rG1i/TAHe5OnTRFf4vvaenE62MTSCVGoNFjbK0oWbHz2
 0ukNQPf7ukoL+9ziKVWPewDdDakCoO77pz8m+BC031o4DJ7079rm+X8MGZvq9KsO24Hs
 OUkhqWiM1f9DgOkVl34lVk6LP/p2o1fru1AlsGXCDAzSXTKmCwy70uGkhifJYHAwTt1Q
 hEvqDaeNonxnu3c9JqrWdy0jv2iHlJFwaEdbb3XtbThBKrxJwrz7yHmysJP9jvTq1spU
 rbqofd0wFi/sIhlYHMyR0LdfQLnjfzJUXDM2k9yonrfkEhRrvNaX4R+h1b8gX10eyrrk
 H4Ow==
X-Gm-Message-State: AB4q+uENUnkt8bOifDzZZ6L9Ucih8zhm52rzp/zTXxRS3SawzdH9IcCd
 g+zs0tbmStDIwXeUDrxi9xVB++V6yb2XsXd+4CkvwsGsiw0Sq1rcRVcGtFkJTC7kVkGFNp/sXGj
 pHq17uc4uwA==
X-Gm-Gg: AZFdTZdoR3ml4txqROAzdj2PiB0nNjY66nhjC4xL8G1qVlxNXS9UTcrs7ZC4psNhgNX
 d1lxIm5q2tEnCSQ0HVeFzmbufR/wR9OVJfRcNtAvfC7SEHPfXXmT7zDRq/ShVy1dTiajihri47w
 HITqwUM399JEGq4Ax3MYu4RjC8x7dUl6lxJcHWaEYHvZPRne3aGm1zswFmKz2BwH7my6C45ChgJ
 SHVXFHRExFXI/ldxF95Tz7zrkyTcGVfQbsiqoo4O+sXAR0spsk1XWYwJ08eHMJol0souUl7XTW2
 pT1KYKDzeHsrldI1AGIy9VKXRw0W16i/RHMAkjcJst0HEm2SV5Ixwg+j85vIrIo4HziDzi9qzMI
 EKJPwHYmuLlKfRR4MgtLj5u/4SKycsYTcOH+SmlGbPMLs5Lmy+x5yvak38KpGP/05Rb2dCDYTBn
 cf5SdTfhNGSpzmIMxJXSo/mn0626BrI2a5EBNKq8WN3JxQ+i830h5CkwiLvrpUbDGSMZZvzg2Lz
 GIHn9wHE7MVya8W6OkRiF4tJOMogHJedugRF17MGCrC+PIHXPtCABJ0Fj5dGRopTgA2C+wtA2RH
 ViX24W5Qlpgi4d96qhyA411fIs+g0jpLo29ZkS9uu8bRNGHnD8sbJ0+bZEHV/7tCVDEpa6jSDpy
 9/LHf2VFWFPjth8/EagsCxsMEE5CNfN0UZ9/+wjoEs8XoaWeXlV7k8iR2GytnBGZNSYrae3XJwd
 pOGBi6PLqARpAk6m1QZaRBEJUNZpdNlEkH0zRiK2Fk8OupGhE4GvgoLp28Pjl//Nt9q/xgwvFVs
 SQ25w==
X-Received: by 2002:a05:6820:c3c5:20b0:6cd:3ffc:ad01 with SMTP id
 006d021491bc7-73ac8df2924mr9384740eaf.81.1798415404616; 
 Sun, 27 Dec 2026 15:50:04 -0800 (PST)
Received: from bill-the-cat.tailc58245.ts.net
 (fixed-189-203-100-56.totalplay.net. [189.203.100.56])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-73788b39dd2sm16677132eaf.11.2026.12.27.15.50.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 15:50:03 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org
Cc: =?UTF-8?q?Yal=C3=A7=C4=B1n=20Can?= <ylcncn@gmail.com>
Subject: [PATCH] arm: Drop no-thumb-interwork flag
Date: Sun, 27 Dec 2026 17:50:02 -0600
Message-ID: <20261227235002.3109350-1-trini@konsulko.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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

Looking at the Linux kernel commit 22905a24306c ("ARM: 8766/1: drop
no-thumb-interwork in EABI mode") and then at our own history, this is a
place where we copied what the Linux kernel had been doing for ages, and
had not updated when they fixed something. This in turn lead to problems
building with clang ourselves in some cases. Drop the flag here as well.

Reported-by: Yalçın Can <ylcncn@gmail.com>
Signed-off-by: Tom Rini <trini@konsulko.com>
---
 arch/arm/config.mk | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/arch/arm/config.mk b/arch/arm/config.mk
index 6bbc7df3e5eb..b73d87e15f43 100644
--- a/arch/arm/config.mk
+++ b/arch/arm/config.mk
@@ -47,11 +47,9 @@ AFLAGS_IMPLICIT_IT	:= $(call as-option,-Wa$(comma)-mimplicit-it=always)
 PF_CPPFLAGS_ARM		:= $(AFLAGS_IMPLICIT_IT) \
 			$(call cc-option, -mthumb -mthumb-interwork,\
 			$(call cc-option,-marm,)\
-			$(call cc-option,-mno-thumb-interwork,)\
 		)
 else ifneq ($(CONFIG_ARM64),y)
-PF_CPPFLAGS_ARM := $(call cc-option,-marm,) \
-		$(call cc-option,-mno-thumb-interwork,)
+PF_CPPFLAGS_ARM := $(call cc-option,-marm,)
 endif
 
 # Only test once
-- 
2.43.0

