Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18000606A31C
	for <u-boot@archiver.kernel.org>; Sun, 29 Nov 2026 03:45:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TPwUigFh;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pwOCt/7u
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id F2FBE40604;
	Sun, 29 Nov 2026 03:45:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 25YRh6fumM1T; Sun, 29 Nov 2026 03:45:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3CEDA405F5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795923945;
	b=Yxu+ATFqoiUU24RIcarWO8cavzY3z12yLS9DtxHyGcwhP9KFqfK+wHGJE83dgLHJrz3a
	 DyrcjULx4J8QOIDFhCKFyfo1omMMs0rr3/HhmH52b+hSoZlYdtNU5bUTpnEIHcUjAdocr
	 +czrxCgGvE21PwrKXCGhpxboIO2mgAwj+niJZOgSwzGANTzuLC8KadkLsOYeNzk4MPPze
	 KRcFnbqKRIKvl+fCfY4Sebhmah4ZFA9nipjbMe6rvv3lziPWutCXSbJH+x+Y0u/ziP1wz
	 3UluJnfVT38rcNSZCRC25X2Crq15lyzi+Fj/NFTR1oT/mSpvzpwrIzOKDWHS08wPY5A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795923945;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=9bSL2x4eF5GtWrZuYIDJETJMuRWByGBI5wFvXyK4tRc=;
	b=fsHY0contvK0vRXCR0WW39kDFh4EfH0e00VdxIduPC1563eG1EAMGOYKVin3o5fh9Rr2
	 YIs8WtOx4yqrARnUB6BaE04ujOj6INeI+eYsfaYCn8baDVdaNay3TbI76mstpf52W2QNv
	 foFn5QaIWar6fStfI139hposeeL6ZYxDyyEFfv0NYnmpEjd3kdNmkZLrL3D1kr2m55KaL
	 3nw+lZ/ph+O6RdhLCauH86RYI/D/hqeR8lNEgxXo5RttisdA6r4F8IjDfXR55zGqQLM12
	 Dk2LtUUbqZLRhHv9WHo7CGv1UBFEIBiUEk5hMiGkCjUrgB3qanhPXQb+FXmHOlzTkww==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795923945;
	bh=9bSL2x4eF5GtWrZuYIDJETJMuRWByGBI5wFvXyK4tRc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TPwUigFhoKfu22ZcMYMhXZNSEWKlhdfY1cozpFqc0Sy9gJYlr9Nk+XKDB6ZN6a3mU
	 lnvkypAGaWoG/P08hFlLq1gwf5YYrDOj6FudPXTiCjDBhJOdB7vn20TsNcQ9Fmk3lM
	 58yhtFHTyN6YNlM93Q0KBEFi5l48f5S1OOmomqC4s59trPMteFFTrexVtLjE1RTA2F
	 5/Z6EycsPnbKA8T0OamfhwRVOLteAQIKi65Xx/8AfeDe2OeD6AjWHaOr6797bmJdSz
	 xfsEhnJxPHQ1bhRo8ezUJbvskoNHRu7EHopBENoe8Cn3HBqKy04+7BkB0A3GShHRhi
	 qPuJBUCPHLVIQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3CEDA405F5;
	Sun, 29 Nov 2026 03:45:45 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1E2EF26D
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 03:45:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 100F860619
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 03:45:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k1UXf7csHejM for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 03:45:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6104160616
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::36"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::36; helo=mail-oa1-x36.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=pwOCt/7u
Received: from mail-oa1-x36.google.com (mail-oa1-x36.google.com
 [IPv6:2001:4860:4864:20::36])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6104160616
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 03:45:40 +0000 (UTC)
Received: by mail-oa1-x36.google.com with SMTP id
 586e51a60fabf-4a85c656c58so5666819fac.3
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 19:45:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795923940; x=1796528740;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9bSL2x4eF5GtWrZuYIDJETJMuRWByGBI5wFvXyK4tRc=;
 b=pwOCt/7u4rsByictlBXTuMOn054hEgMpSRcpFdZDevG8y/OHcB5jomCI3zGKSfYBqu
 iyAtrXbyA7aQMQBp0MKrW/d/Azg/X7at1ksd3XBufOlDv+53D6nsYFg2VN9aklGK8GUt
 BmS4WN0GXwcr0zhYfRCcgPnnS4exR+Jl/IQ2v1/OdMTTLUth4JLph9rT06JgoII7JrlK
 Gn1tNOMpZ3ClqBYZRIDVvCs4zBNJ1NtvlAK0urHk/0p1sWK/yGfpeT+8mSCr8s6IJKAs
 rfHFYhs5M6i1Itm76Cj5W1MhZERg8qqPYs52/feD2MVQhawb+pSNhtK8cmd+i8ZNHBWi
 Ftaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795923940; x=1796528740;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9bSL2x4eF5GtWrZuYIDJETJMuRWByGBI5wFvXyK4tRc=;
 b=tLZhSwvknszQv50pKs01s2eLfiZkeQsI8qVjGNXTsgNlEJAnHxXbb88BJRMcDzHGQ6
 +PuafEyOpr9A8yf7wkYR+YaLwXgk+dTfnCesLrcH82bFG7zgvW/Su3o+8eMsFcL/ZvOU
 DLx/SifK75aTD4z3Tr2jP/NgLV8sje9jpF7/TtSrAG25yoeW9SXdVyArP7EDweYpZhb5
 a9A0miWCFybOU+UAhtZEYoduFcpzXrjF9uwMJ9fl5QJCCjSCL1+Xs1dKAMwdnxbFlKYt
 ddnYD6bVVGLHcJddTcnr3/VZuIqg+gemr1noXZUxiDydTUVoTtMlwIpZ69bMARRnJwrZ
 hkEg==
X-Gm-Message-State: APuU4Z89yfAik4Cgl+rjjQ9wCGpOHtK5+pNK33H2pMG0KoxRzrlpirwR
 lyvLCngsOpEsIMff9G69AI19XyGrBhEostfkBC1xj8daBJXdzt/J31cz
X-Gm-Gg: AZFdTZc/4oUQuUYcHBoi7IYwIPn5CibhLoZ5hz3uCGPimiJQKoNtAP9GpppBuHloNu7
 P2pSDMZMlXgXksdpX95OdmwVz98aL8g6WWIGsMruPZnkNLWlH0VgSh9I7lVxOPq+4PR19yWo5EL
 px+7jbsjeAiAZHW8HIfR5d3kMbnigxLs9/cjuauROXc4aQX8aCuE5AAHB9via2+RL6FiyOFohBK
 Z73eJXkx3T59sO2pxoGh037mz4Nm9uqJDFZkxqsLbnBb/1x63YioU3k9uURdVOYX8aAYTrrnFWN
 yFR/7vUgrCGaKDg8HhTVLL6KdBCaevDOx+qrfcelpcqaYvFxNkkJIBQLGHof62bn1uFDWhI4Sc3
 ITiriJH3xFl/JUK0kYk8jE1F8CHK4akXWdSoe3MMZYz/IiLVOUGpYDJsC5gERZeKzcw2+i0wtsQ
 miPk7t7hR0DWrMRFmKc87vfQCfDu5pzIR6B7dVy0ajBMv+ns6FY+0PWWAS/e8C3RrSql2Fg9TtE
 Fbpw+NYhJRLvZDBi6DZ5QEBjkUcHSNg15UizLs5/W1HLg8QKdnedxdRJqqY1gCs/HLmCLdLr7Et
 BLrH1HFf3owpNrDA9M1TqCrdvrwjHBooGWUomRSCbU4mSgQ/FwkRhW0mBaakCyKmoOLileuWLJg
 ffSh/y7CBo9Znujcmqoupims79Z+EGAR0owg0YX5ZvTvM7rORRENior1+23BHPCeKbxw3VSPZY5
 wsDtO8/ZTtlN1QiLlHk8pQVFuepvynCGug8K/DjqAAS5vJreWg1z6WCw==
X-Received: by 2002:a05:6870:2402:b0:439:a524:a29d with SMTP id
 586e51a60fabf-4bc7ce7976amr28419635fac.1.1795923939789; 
 Sat, 28 Nov 2026 19:45:39 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc60491337sm24750719fac.12.2026.11.28.19.45.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 19:45:39 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 28 Nov 2026 20:45:35 -0700
Subject: [PATCH v2 1/2] net: correct the default address Kconfig descriptions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-submit-lwip-net-env-defaults-v1-v2-1-261261830f2c@gmail.com>
References: <20261128-submit-lwip-net-env-defaults-v1-v2-0-261261830f2c@gmail.com>
In-Reply-To: <20261128-submit-lwip-net-env-defaults-v1-v2-0-261261830f2c@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Jerome Forissier <jerome.forissier@arm.com>, 
 Tom Rini <trini@konsulko.com>, Simon Glass <sjg@chromium.org>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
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

Name the gatewayip environment variable in both prompts for that
setting, and fix the spelling of tftpboot in the serverip help.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 net/Kconfig | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/net/Kconfig b/net/Kconfig
index 6d6672b9662..65cac974eb1 100644
--- a/net/Kconfig
+++ b/net/Kconfig
@@ -178,14 +178,14 @@ config BOOTP_MAX_ROOT_PATH_LEN
 if NET_LEGACY
 
 config USE_GATEWAYIP
-	bool "Set a default 'gateway' value in the environment"
+	bool "Set a default 'gatewayip' value in the environment"
 	help
 	  Defines a default value for the IP address of the default router
 	  where packets to other networks are sent to.  (Environment variable
 	  "gatewayip")
 
 config GATEWAYIP
-	string "Value of the default 'gateway' value in the environment"
+	string "Value of the default 'gatewayip' value in the environment"
 	depends on USE_GATEWAYIP
 
 config USE_IPADDR
@@ -222,7 +222,7 @@ config USE_SERVERIP
 	bool "Set a default 'serverip' value in the environment"
 	help
 	  Defines a default value for the IP address of a TFTP server to
-	  contact when using the "tftboot" command.  (Environment variable
+	  contact when using the "tftpboot" command.  (Environment variable
 	  "serverip")
 
 config SERVERIP

-- 
2.53.0

