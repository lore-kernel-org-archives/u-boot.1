Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A725606A333
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 18:14:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cixAjRKb;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PuQ22rYP
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 16FA061189;
	Fri,  4 Dec 2026 18:14:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7WIKO4mvjoBL; Fri,  4 Dec 2026 18:14:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5875861164
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796408044;
	b=FQFtPOeeNL9AmZoR1aOohS6OaCn2TriE6y7vV5pmlTwi1IVqNlLLVJaKVyy1W1PVJxZx
	 X0F8njSSaRkcyDLo1XGciW502Ac0NlvrOJ9L8KReRyp38vKDFj5FjWrW0BM/8UaAeaTa2
	 IliwASMeRu23vclE8lqMO9b+JHggZGGb1DkrHZJUWzi6O4V1AGmSbPHxsHAOjQjZejqBc
	 17sXplUv5jCnhTxwVAPmigj7fDz+u+I55nzFrD84GQMrrRsnopGHpnzuW68/X9tssALEd
	 tqezRVTFuKCD3Wplt9I7NPkiDDIO+U8jI0HDtAG8d6FsmDHrLtAeTftDFxjeID8xG3Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796408044;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=5KZSz/LCtl0HRhUiWw0+4GgIvqrIdy8EFvp1IFOFqFk=;
	b=gy4iOBng3iknJnYI53gXOgsB+M7Iss8N5JhksK3QdRGWwjRPJhFjMVBZ2ekv6KnTVqdx
	 r49au3VpgQ4jT8zbqQnDlBEPjne5T28REHeA9rvM22b0VgOdulMF4Zkdd9LMOB7X7qJkm
	 bpFSse2DDZhNT0y0VV/l81eOsUXJrQYjv1hUhVcdZ53d2n8XInIcF4NC3h75baskvoMAJ
	 LQKsL/3bgKSNw5ocPr/Asfgpa2o0fDxDLnXJZBe4SAB2oPuCg8YatY6croIQooQ38KRBI
	 hzt9Ovl2AoqfJqSTaUgkPKL75VgAgi+kL5eYlw7sGcR6eFlydTObutH20502czumMTA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796408044;
	bh=5KZSz/LCtl0HRhUiWw0+4GgIvqrIdy8EFvp1IFOFqFk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cixAjRKb9bzDoyxDlfVXp9LfTHfuGUvITHwpwazREJCf/u84J0MvKi6BuTZkZsb8J
	 KqOa2PFCOYAM/1FUzMhl6ygDmHiCW0nJdc1NomAtU8EpR6Bo2OySfiaidhUOM9KgZT
	 F4WaFetn5d2Tmd1A65zWil1pigSx5gYp046/hMNh5fUiknIsfTOuCgmgkjHLaFXIDz
	 e8wEdMy/XWLmdsV7w0rVlrSmpSM/WmJwOEsDu34YkTeC9hvAyJYI9iEysIKNO7nPTZ
	 YBmaA0uGHhJW1+hlbR9PzEcRC33qTHLX6bJNdGKuk964cTyDbyI2zJDJQRXRscPM2B
	 TlPmUrKIK+H8g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5875861164;
	Fri,  4 Dec 2026 18:14:04 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8C4592C7
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:13:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7EA8B83A74
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:13:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uBfrZLdoGcPG for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 18:13:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7880F83A63
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::435"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com;
 envelope-from=andrew.goodbody@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=PuQ22rYP
Received: from mail-wr1-x435.google.com (mail-wr1-x435.google.com
 [IPv6:2a00:1450:4864:20::435])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7880F83A63
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:13:54 +0000 (UTC)
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-4c84abcb549so1026565f8f.1
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 10:13:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796408033; x=1797012833;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5KZSz/LCtl0HRhUiWw0+4GgIvqrIdy8EFvp1IFOFqFk=;
 b=PuQ22rYPMDplV3Fe/4y4KCA56MZqRxp6Mqf899m/NlcOjzZ/uOfpsa6YhKYZnvPg64
 brVrtHZ1vC2IGYKGDjw0O76cWg2qj3Ml7XCSzF6cQkfcxyZn8fXUNoieAMt3b9Du6U3j
 MiDvYB0Dkup9njFEpwIxWWg7sJFK8az3ToV2rdtHl7YdoKFT3AHOIRpwEDfmS3lsI+ZS
 9ZsPqoAvg1l1ultZJ2Y7XWJP3/C+zLfX80EdSlwUDG9k1puk+gO/DqzsIcwYodKuBper
 IGS1xigipE6dU3rZSFFe+YC2iG7Y6sxYGV8v5LYrz+lJ1zdyRCXcFssIWEkI4ia8GuMz
 QKAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796408033; x=1797012833;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5KZSz/LCtl0HRhUiWw0+4GgIvqrIdy8EFvp1IFOFqFk=;
 b=mUOnKDmVYLJNDAHYTZgWB6QONKQxh2kFEMEUI8m+Kq9lpZP/2hpAw6ZqBFK65Vzu/B
 wHtBYr/LGeYaJ0EpcyetGJ6VfkmcDlIL9rx1xKQuPwINmUIdOsoi8fXwhgxFc/fKDZMo
 FwGvqWIi9ZFVHjU1pCvCSzXlfwTWghpNGUd6niVt3lZG6Yu3V7E/oyLyKu5c+Fr9jXni
 rdvrR6dG3kpSUw8fSJEbRlrl7OL3keYrWNjeroWS+Y3UNEjtCZNDnMA2pl0DzVObATXK
 i702V0f5ibY+uwBAh5VRiptpGDnWo6Zi8WsYhWBXGq0uDY5n9ECxEMPiVO+ci512CRUC
 FjYA==
X-Gm-Message-State: AB4q+uFj2UIQ1gc9eiEIOWAeIKFZtmx0RcAoO46FztsLHJhz69S3aw2H
 6njcoa2ToQNoaTYg4RolWrBlUIAhpQp1+4U+Jg+JRcEYgP+G7yfs8z+sGN54hHjiRFs=
X-Gm-Gg: AZFdTZclgU6GQwlCjq7j5W9CAM0yADODXIKkvKcCnBqFD+cLbQbfjz4mET+IP5unul1
 upM8TindPegOHCYwadAzMTCuSED5LYsujWGVFZC4M5GgqS95Q++8AZDBOOQrAZ8z7cSusrqPTvv
 x+TSg2ldLLZapay00N2ITX+Q6ac3W13UW3Xh+BDxRjin3kSHHLn0hROVrVxb2DNWODio8Plfk20
 Jf67gE+OZ6PBopEM7lOB4sAKJVdKzpkkvjFjtbC7+uVHAsGW6O1+y7InrsVsQXxmVldNFlP10x2
 VW+1c4AYA3XcCbRb/gUnP6oefhf/Bxaf6lG1FLckDUCmt8inrjpCHBlMUJDSWtCdoN+ITJMcwgE
 lAyMtI1lx1uiKXdzNH6rAcFY37bYCJ16p5ycMtUahu6mT0Lxcw5+4G2EWCC1MA9nOwSWY1xTLHw
 /bie9wGFat01c8XA+HOqov3sbmj9BP6igYNvYBV5Kr3UK5oWDYNWwIxzDSplpz0kNxWCUmICUkf
 zBK9pEpZiWcA3zCjVFqlMK3+a/gp5vAOQbQ9t/Sn8fIgADmGjgQzCrY9nOX9kGj5Vz2DjqUAHb2
 TCJxkI4jBtyqdS0JIVbuKfiW+Uay5Aix+pMnbbz2Ek4Y8sUf
X-Received: by 2002:a05:6000:240e:b0:490:9fe2:6a39 with SMTP id
 ffacd0b85a97d-4d1e89e58b3mr6211140f8f.20.1796408032734; 
 Fri, 04 Dec 2026 10:13:52 -0800 (PST)
Received: from artemis3.elfringham ([2a0a:ef40:ee3:3401:7071:3a81:cc99:9c2c])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174452809sm6915361f8f.53.2026.12.04.10.13.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 10:13:51 -0800 (PST)
From: Andrew Goodbody <andrew.goodbody@linaro.org>
Date: Fri, 04 Dec 2026 18:13:44 +0000
Subject: [PATCH v4 09/14] test: Build mkeficapsule in tree used by tests
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-qcheck_fix-v4-9-3cdf2e164297@linaro.org>
References: <20261204-qcheck_fix-v4-0-3cdf2e164297@linaro.org>
In-Reply-To: <20261204-qcheck_fix-v4-0-3cdf2e164297@linaro.org>
To: u-boot@lists.u-boot-project.org, 
 Kory Maincent <kory.maincent@bootlin.com>, 
 Linus Walleij <linusw@kernel.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: Andrew Goodbody <andrew.goodbody@linaro.org>, 
 Tom Rini <trini@konsulko.com>, Anshul Dalal <anshuld@ti.com>, 
 Alexey Charkov <alchark@flipper.net>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Carlo Caione <ccaione@baylibre.com>, Yao Zi <me@ziyao.cc>, 
 Michal Simek <michal.simek@amd.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>
X-Mailer: b4 0.16.0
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since the commit to only build mkeficapsule when needed rather than by
default, the build tree build-sandbox_spl no longer contains the built
version of mkeficapsule and this can lead to a binman test failure. Add
the config line to the defconfig so that mkeficapsule is built and the
tests will now work. 'make savedefconfig' was used to generate the new
defconfig file.
Building mkeficapsule in sandbox_spl is needed because that is the tree
used to run binman tests due to it being built for both 'make qcheck'
and also 'make tcheck'. The sandbox tree, which already builds
mkeficapsule, is not built for 'make tcheck' and building it would just
add extra time to the run.

Fixes: 2f736e8e3f4b ("tools: build mkeficapsule for CONFIG_EFI_HAVE_CAPSULE_SUPPORT=y")
Reviewed-by: Quentin Schulz <quentin.schulz@cherry.de>
Signed-off-by: Andrew Goodbody <andrew.goodbody@linaro.org>
---
 configs/sandbox_spl_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/configs/sandbox_spl_defconfig b/configs/sandbox_spl_defconfig
index 83808c94283..3ea766d05de 100644
--- a/configs/sandbox_spl_defconfig
+++ b/configs/sandbox_spl_defconfig
@@ -242,3 +242,4 @@ CONFIG_UNIT_TEST=y
 CONFIG_SPL_UNIT_TEST=y
 CONFIG_UT_TIME=y
 CONFIG_UT_DM=y
+CONFIG_TOOLS_MKEFICAPSULE=y

-- 
2.47.3

