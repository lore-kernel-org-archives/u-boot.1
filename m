Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50425606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 19:48:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TZ/bef2+;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=j5cFZHxB
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7FB6560A7D;
	Mon, 14 Dec 2026 19:48:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OxYX_EfEky9H; Mon, 14 Dec 2026 19:48:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DD3A060A57
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797277735;
	b=Eh2+uZxZwcasr1H0wyW/3K+brL+WeTRq+jbWsWax1gf9p0RQuCo5la7GE9J5t5i1zw3Q
	 gBMEMA2UloalRH2d1X3m9eo/isRzqtzf/zBzkxP+zR1YOZYYbZLdnLHqEQQkt1qz7vV1m
	 tlxWH3eE14Lef6OiukNW8S0UgSBoqp2/0w3D5y+/ciUiwMQUFLfpz/dN0ynDsL7wGny3Y
	 pteUp+nQXR5IR24BGXGCzgTJWVd7J2uIDh91P8SmO1NSCv476Ds12OLPcyVtM2QwXe9uA
	 NnRhJEHvfMgG4tQBJXhgS/zJgJIqZD5DWFmAMWDufmgX9Sm30EorNRAyxzEH4EzwBHw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797277735;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=7KAdpxe2S8ThZgCssUgD4+4SZdI5L7t95YBHoMxx2Vs=;
	b=IBosN1ZutG1ksRLcMBv0vOg07RrUFK6sV1nJiVgBHf+Rxxj5k6492DXD/d7eShlXomzc
	 jj0N/iGJlrPBAt7ckEe/YiX5XPCZeSzT8b8vA2fTYKwbiBxCLkw74oqi5lEovTx7ITg/F
	 9MBcRGfmG4dOTO8Aom1d8oUVdJGkYdcgoyeDli6H64CrQJHRwANtlZah7GpH3f51QAcgf
	 2LdO4CX3eb/0c6agZlY4EEra2fD4u2M/6e7EYw3DHF6hEVKxQpoY6z7pJtkDkSnLU2l3J
	 6NgRl0wv+3+zPwXWON83qTFsVbgYISEHSgqWH8mH1mVpR8YTYw8y0FQAF3nxF7FxeXw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797277735;
	bh=7KAdpxe2S8ThZgCssUgD4+4SZdI5L7t95YBHoMxx2Vs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TZ/bef2+9u5m3MZE0YD8HETxxd3J3HEdvMDhEd998rLQva9kANa7O392oyivDdqJB
	 9mAYuXn5ctF7+P4SojRXQnmUz4ElTJ19mGR3SZce4LqoYTrucd6Hf63lnXCCl8b5Qe
	 PymTmwhl+Yz2Q32lJAN8szvq506JtoR4ngI9i7XRnwZ8ou3Kh6lphMsA1EfrIM8e4s
	 R7RHUlPPxft14JobEoL7Ev6zFXbp2vS+z/GaKFtmA5gjUgScv+1fp9PPw36MqqjpOB
	 msjwNZkBG46afGVfHARjDeY8Z0tFqyCxt5/DLmx8aKs7m97Ra0bOEaZbRfGa6tPIgU
	 xOtIpV1PO24mQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DD3A060A57;
	Mon, 14 Dec 2026 19:48:54 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A1606372
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 19:48:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8783440136
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 19:48:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZJFXyLwxG5Z9 for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 19:48:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8FCB240120
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=j5cFZHxB
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com
 [IPv6:2a00:1450:4864:20::32a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8FCB240120
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 19:48:49 +0000 (UTC)
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4bc287e4799so82105e9.3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:48:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797277727; x=1797882527;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7KAdpxe2S8ThZgCssUgD4+4SZdI5L7t95YBHoMxx2Vs=;
 b=j5cFZHxBKFT6WhJOdMw7jaQSMIPOOkyd2QPTKC5Kj1PCELp29eZJ6Rwhd8uN+Nmn+S
 o7HQpap7oA8hly8gBVucJdtvzU0lCz3JP60WUU4G/OG+O8tGxbU613oBN6uvYtspyamY
 +SLOBHfcknpeZ0croyiut+ukyhEbLU0BTqNtPzPiH/F0dNMchl7N3gWpJ/zhILW0tLw/
 AszV9CDSjCUE+KaEzNgUuRfhcwsKUQ37yOJqPYFrcdv+T4mmT/e+AE7nwZu4pJwygo/3
 QCfKKHTO2zIaN8/mg8eec6gdN85UqZZRd6PgcyxpXKrYnP3BfwdpHTdJKqcvG8eBFjau
 cnfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797277727; x=1797882527;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7KAdpxe2S8ThZgCssUgD4+4SZdI5L7t95YBHoMxx2Vs=;
 b=FjF8tolck+9lDCrTOYXAVz0I/G+bJnaY7+3XbHH4sauOaDN/FFaJqj9pjNJhU/kvlx
 GogegdMoJACzOQ4BIEN787zB8JV65CNWPy16hoep47jFsoTCONMa/aZ4S/BF9aDw0E6x
 HViVfhyodeVsHc6Mj0oqZ2Xyl7vhW3kZT3tUHey6B8p+izE/e5SBKZ6rngjWXsrz+CBF
 CPfjymt3KbxpUY8DliJF05czvOrsV6sJS/tGmyu30k5KA7hLKn2CQmZAeNjpQrDTzGso
 5YQfrTEx0Zud2QrkG7kcdoXaB5ZdnQ5JYSSleYMcV+HtZMx4e2vkDDe+N3mTnFXVoIZ9
 wpWA==
X-Gm-Message-State: APuU4Z/woozWCsN2MkVSlNj52oze9TIr2DjTvW33AQhc9NF/LbfPbqrB
 E5t0MlMcV35VdXaK8sun/8vB75k9TFnZ6BTg8vFV2MuduCoWAFES8oefqM2vfBaaDLM=
X-Gm-Gg: AZFdTZcD3H8Q2pTT012DLM9A87H6bQ41pwh+dVqXWHWAvy+zEbIXOoV4xJ3lL2ywOSa
 wT8QejNluiZSAC/3JJposmXvWbAtd2GKEx96ntiE+8ZF8v01saaO4GxaqYFDmUlHyGupoCpCenU
 1o4HRvZ6Wie/t5c8+1mGBJgPUMriRmuC4i9OcoUBr6b4OeslmLBK9mCjTT3QpNC27YKw0L7cxmy
 RP7sWxloKBCWsTwZ245sS53IFYzgM8OG9o0kI33MIWMYZO4Ae83NoakUdBHFX0GFQ5Aek6prVa4
 GERoPfXPoTScic+uvyBgzqdLdAeb0yJTYlIqqY8qn6I8cQbnEkOrCKKb1Ia2yrspRs7uhSf7Avy
 zhZPwqUKL4gbX1R2LhBWBrsBO/PYRlTwTWIsiC49xtcJB79P5W1GFWMRe/LmOkarweNCHSt5sih
 3bqe7AwFVIbU7Pb5ODPqL+ApGO9uDhWi9MLdlveuOONIxZE3nvVdTuYwxLPZYP8Zr4rm2IhXrD5
 M0WTtoi++CrwAZ8UEAfW9Rha3N2q2vkPb5Egx6yd42R2P1JsxdpvCijbwPnoozG1WwLfU7uM+kt
 MXZx/JtuRWTCHS9fvvBHg7f4TTnM7/suip/U1yqRDYBVyUkrh835Dd2UBzvGANjNK39lH23wvQ=
 =
X-Received: by 2002:a05:600c:37ca:b0:4bd:8494:a60a with SMTP id
 5b1f17b1804b1-4bd8494aa63mr60709135e9.23.1797277727395; 
 Mon, 14 Dec 2026 11:48:47 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e90382677fsm39929f8f.14.2026.12.14.11.48.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 11:48:46 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 14 Dec 2026 20:48:38 +0100
Subject: [PATCH v2 3/7] buildman: drop unreachable code in determine_series()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-remove-patman-v2-3-6b57f86e3c0f@baylibre.com>
References: <20261214-remove-patman-v2-0-6b57f86e3c0f@baylibre.com>
In-Reply-To: <20261214-remove-patman-v2-0-6b57f86e3c0f@baylibre.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Michal Simek <michal.simek@amd.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 James Hilliard <james.hilliard1@gmail.com>, Moteen Shah <m-shah@ti.com>, 
 Anshul Dalal <anshuld@ti.com>, Alexey Charkov <alchark@flipper.net>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Johan Jonker <jbx6244@gmail.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Peter Robinson <pbrobinson@gmail.com>, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797277722; l=2983;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=Ol62VV2q5ScqXGQ7AW2iidXv+oc00qZuTpbkcRV5Blo=;
 b=mCUPuHqK/gnE1DbOcLk8VfV0vr8CLnEfIY+vmoDaKGZzysurMUsl2cAtfwNGROYiSZvs3KI5Z
 sOlpxGqtKJBC6FLjDQtIpIPL+uTKOiVTH2rGNYrB33XOesbczT16BlG
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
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

count_commits() never returns -1, so the 'count == -1' branch in
determine_series() is dead. Remove it, along with the comment that
describes it.

Reviewed-by: Quentin Schulz <quentin.schulz@cherry.de>
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 tools/buildman/control.py | 25 +++----------------------
 1 file changed, 3 insertions(+), 22 deletions(-)

diff --git a/tools/buildman/control.py b/tools/buildman/control.py
index 4dedd333551b..95d6445a1f16 100644
--- a/tools/buildman/control.py
+++ b/tools/buildman/control.py
@@ -268,12 +268,6 @@ def determine_series(selected, col, git_dir, count, branch, work_in_output):
     Returns:
         Series: Series to build, or None for none
 
-    Read the metadata from the commits. First look at the upstream commit,
-    then the ones in the branch. We would like to do something like
-    upstream/master~..branch but that isn't possible if upstream/master is
-    a merge commit (it will list all the commits that form part of the
-    merge)
-
     Conflicting tags are not a problem for buildman, since it does not use
     them. For example, Series-version is not useful for buildman. On the
     other hand conflicting tags will cause an error. So allow later tags
@@ -283,7 +277,7 @@ def determine_series(selected, col, git_dir, count, branch, work_in_output):
     # Work out how many commits to build. We want to build everything on the
     # branch. We also build the upstream commit as a control so we can see
     # problems introduced by the first commit on the branch.
-    count, has_range = count_commits(branch, count, col, git_dir)
+    count, _ = count_commits(branch, count, col, git_dir)
     if work_in_output:
         if len(selected) != 1:
             sys.exit(col.build(col.RED,
@@ -293,21 +287,8 @@ def determine_series(selected, col, git_dir, count, branch, work_in_output):
                                '-w can only be used with a single commit'))
 
     if branch:
-        if count == -1:
-            if has_range:
-                range_expr = branch
-            else:
-                range_expr = gitutil.get_range_in_branch(git_dir, branch)
-            upstream_commit = gitutil.get_upstream(git_dir, branch)
-            series = patchstream.get_metadata_for_list(upstream_commit,
-                git_dir, 1, series=None, allow_overwrite=True)
-
-            series = patchstream.get_metadata_for_list(range_expr,
-                    git_dir, None, series, allow_overwrite=True)
-        else:
-            # Honour the count
-            series = patchstream.get_metadata_for_list(branch,
-                    git_dir, count, series=None, allow_overwrite=True)
+        series = patchstream.get_metadata_for_list(branch,
+                git_dir, count, series=None, allow_overwrite=True)
 
         # Number the commits for test purposes
         for i, commit in enumerate(series.commits):

-- 
2.34.1

