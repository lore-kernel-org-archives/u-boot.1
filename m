Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8066606A325
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 15:30:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=MGF0hDS5;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=ZppWpkqN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 35BFD40C82;
	Thu, 10 Dec 2026 15:30:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1ouOgq6QBCD0; Thu, 10 Dec 2026 15:30:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6D97540C39
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796916619;
	b=c/fPeaFD8BaR5oXjApzK3jUJduE1vL6dOaJ1Vl1LC6tTTcFB9KUXOC2llQraEiBqHgOV
	 1lh/5Bla/wkJvqCAEAvyDv8U3FNr2JkLCbWJtZcFk2Z8X7896KDn5I5hmhOi1NEYeOxoZ
	 qisWiN6zwiKuHKY76dYxuAMv+i96Pwq24/f1IQG5oNHiHcRNZP73G1Tzpz8Owh+9uau+o
	 oQ5Xs8DSooDUwyC5zLqzQiDLpwAmVijzsx0NzgX6RswY15SoR5vSs2tr8m/SlRrcdW0DA
	 whYi2ua7IEEVtPhXN7qmLhNRnAdUe2BNaSUzg20FaceRtMGzbpPtyT7MfLMC8GyNsAg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796916619;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=9SXvu+KOGWQCXhpsnKuW810Uhlb/Bigsh7qVUPmR1NQ=;
	b=LuHiRBIy1XCFT6lU+R8onyF5Ik0wnIZUtp3EJIUphhTif6nUU9IrqIONixBadfekLCLX
	 LpBV1cL71NG4zxfb1L2rX20wYSu7BPHB2HzoBp25wDXha/T6YbUJ5HUUXND9H0Ugi/KfP
	 Np5/k1jeXk2NtKMsvhNTMoCSED5VKc7vbE/dggc6FyniCZdc2/zi8vfVcLal9ogD9fKni
	 Q56Q3tzDt55+z4lHdd4i6jTxs6Kch0tk64SEirvfyfUVJ7UEBy3gUopRrlwmVuwbX1OEx
	 Gui9Sth16mzsMsBIngw+0lM0nHwqMExATOzNvuKzYl9Ifo9lPROGE0zUYSQILy3v/bg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=ZppWpkqN;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796916619;
	bh=9SXvu+KOGWQCXhpsnKuW810Uhlb/Bigsh7qVUPmR1NQ=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=MGF0hDS5De9xlBHY/pw+CScvC546nZzdLTmN5Wuvm7arZfPX7hU8nA4zkA/vsyvQq
	 OZQdQZhBq92D2CUAwm+qlH1fCH8JFrMdhdgwh5pJqHrSKpNDUdCMtEmD3+zaOMxjv8
	 qdAo7SnC8TpE9MrbR+JS2Tihz5jZ5Rseu4TV/4vKA+q6zUf3Df2F69qdvAJ6l4Syb9
	 nydYsgQ815KiK4LTlUn5cojlyzy9AKuYl+SJNjJWKDpwoS/5PwyhYxMAjjWnMurEyY
	 LPFAAr1ywjNCPg430OFqtUnK0QSHA9OcrXHwZt3MWtDnNEiYdMfdYiE1YNIAdaxaM4
	 EfkZPwTSzc8YA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6D97540C39;
	Thu, 10 Dec 2026 15:30:19 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2D25D325
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:30:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1EDE240B1B
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:30:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3iY-_7kr2fTe for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 15:30:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 02C8440C6D
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::30"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::30; helo=mail-oa1-x30.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=ZppWpkqN
Received: from mail-oa1-x30.google.com (mail-oa1-x30.google.com
 [IPv6:2001:4860:4864:20::30])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 02C8440C6D
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:30:16 +0000 (UTC)
Received: by mail-oa1-x30.google.com with SMTP id
 586e51a60fabf-4ad89c49e0dso783632fac.2
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 07:30:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796916615; x=1797521415;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=9SXvu+KOGWQCXhpsnKuW810Uhlb/Bigsh7qVUPmR1NQ=;
 b=ZppWpkqN/d357TOpDY5GfKtrSIN9BzfMSrRJMQxxfYIlEpYaKgMailtPzA/5hvaK6K
 05wsnjp70bOjC0BlQg6wOi4cZdvmj5D5yW3CHpHGPdy5dSWlVlIU79VqeW40OyGf51q3
 zCvHtsPNrLzySJ5W28kyescMSDqEt+uREmlTg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796916615; x=1797521415;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9SXvu+KOGWQCXhpsnKuW810Uhlb/Bigsh7qVUPmR1NQ=;
 b=g3N5/HqPnFeVzpjK4OV7lhr6BWPqC7QwXI9PZ0zIxmmzSI9O6iJlu+o3wDSq+s8LKL
 kMt3KN/ocBnBxIcU+ZQllQf9cd7IGIrwAu0nxfmq5enfp4RIYW/2YAWj7yPEbWXp8XDu
 mxm+6LFQ+rW/5eTC0Qb39nq6iZJUJ7uFiWh48Lg8k6vcluY5EM10oj/p9wJyPw+jqlkk
 kUcY4p4/y5bU/P2ti2+0kNmcBvQOiDpPlbh3g0e+jpAbtF8aItYQRbn9hVhYsCo0P2DO
 nL4MLU+5mrEpQJgGu1RDB/uBxOtsk5UsuRvkXZq5sSz2C4BA1I18CSUmXBHhUhf3o2Bs
 Y2Gg==
X-Gm-Message-State: AB4q+uGf1jMpBdRt2CHEJ3H/Rj8/4Lne1OyCuwV+JdCGAlq+fo7dnzZO
 QYV6ammDhB0gFN/nSc3vZx2rORlDCsQ5M9MLAInowL2csqn8IbomIXNVL51bITawr+pQ4vih4Hc
 PPLjLbKyRSA1U
X-Gm-Gg: AZFdTZc9AOlNWJUcGLQcCkHPTNDRgqm+Gz2Web0W46TqxTDgJbq26Slv+tnxfaTsTHb
 kKIZuxwLnUMFvhUSClpzzgd9ToVWkOLO2USCWQB6CkMRB6uKZ45Xm/3KLfSKf2uvsZL4aJYqmgQ
 pYm4T8aRFPcKzzwGq8vDsw2fJsR5sExTLCtlmyMRsIjNzmx7uDoMCHg9GA5XAhvm280FlADbMEa
 5y38W7adj+VM9JCED+9AJm8HbMv+hqIOzxTMAHYsaO8ZiK+cRvoQge186g3aTHLgNtdllplIsM3
 16VyndV9YrimOTKPaLsxucPvRzfVA5I2BXBv6Mx4Ms6qlmXuq5wMT0YwST5pfPUOY94JGgQgwkl
 rr/rx/omYdsrHUNMY2dJ0hGll1pd8wHY8kkpkRjW+o4QECzFJVHtGYxtwyD6U7yvq3gPo/S4jp5
 v7p+f2NLBEzON4/AoJFZBUinaZQEdIyjp4wHl9Qj10sJ6jvEEjYRgcY4SWY5job1hWifetJHxbo
 ScnN/rpw340XKOIxOQUTLxkkZXCrgV1/CdPUg+nFeJBdbvcMgN51/c8it8X7zeWRidowjKRyxzj
 YmvbATXmE/ZvZzZyz6MexYiAQFsGBIDkqE18O53aUFqq5Go5HtHRLFjtOUeMcnCX/y4SpYs4VEc
 Yg+rQSH8WBkswMpVfkJBKbr5Nz3OcIJb0kqtt4BSbdeR69ZtkO7IrMJ92dUQkgl+S+9PFsZoL6Q
 QCSU8BLE6paVohz4qxqe7jnduN2KvWEpXrej6chkU2gyFbVl6OJ2VNE6Yf2JiJUURvKj+sSyK5f
 yuy
X-Received: by 2002:a05:6870:e0a7:b0:46b:b3f:dea6 with SMTP id
 586e51a60fabf-4f50d062d52mr5130906fac.7.1796916615201; 
 Thu, 10 Dec 2026 07:30:15 -0800 (PST)
Received: from bill-the-cat.tailc58245.ts.net
 (fixed-189-203-100-56.totalplay.net. [189.203.100.56])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4f4c064da7esm4540124fac.9.2026.12.10.07.30.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 07:30:14 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org
Cc: David Lechner <dlechner@baylibre.com>
Subject: [PATCH] test/py, buildman: Update filelock package version
Date: Thu, 10 Dec 2026 09:30:13 -0600
Message-ID: <20261210153013.2975022-1-trini@konsulko.com>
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The GitHub dependabot tool has reported 10 moderate and 50 low priority
vulnerabilities with this package. Update to the latest version as the
package once again.

Reported-by: GitHub dependabot
Signed-off-by: Tom Rini <trini@konsulko.com>
---
I do wonder, if for the few places we use filelock here, if there's not
some python standard functionality we could use instead.

Cc: David Lechner <dlechner@baylibre.com>
---
 test/py/requirements.txt        | 2 +-
 tools/buildman/requirements.txt | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/test/py/requirements.txt b/test/py/requirements.txt
index 832c1044e5cf..45ccd1ba7de7 100644
--- a/test/py/requirements.txt
+++ b/test/py/requirements.txt
@@ -1,4 +1,4 @@
-filelock==4.2.10
+filelock==4.4.1
 pycryptodomex==3.21.0
 pytest==8.4.2
 pytest-xdist==2.5.0
diff --git a/tools/buildman/requirements.txt b/tools/buildman/requirements.txt
index 7590e6c25fd7..075bcb39b2fd 100644
--- a/tools/buildman/requirements.txt
+++ b/tools/buildman/requirements.txt
@@ -1,2 +1,2 @@
-filelock==4.2.10
+filelock==4.4.1
 importlib_resources==6.5.2
-- 
2.43.0

