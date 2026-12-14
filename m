Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B20E5606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 19:48:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fu/f6ySN;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eg9ub6Om
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6FCD960A85;
	Mon, 14 Dec 2026 19:48:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jLSfPlF5MOCw; Mon, 14 Dec 2026 19:48:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1177960A86
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797277737;
	b=DEmWJP9dA1s0ZGlgeFK8z4FXfU6wYuYPuVrV3UtNXTz9svUgPQmHB1YRUY7bGZK7dJAV
	 HHzgbrK1w1RFldiUIeA/xcEovp7b4sMIsCNNFMC2tHjlXEtJ55j1QdDvZ8kYIryxtOvOG
	 ykkAvmfeHr8ua+E+D21gTeWqHC550J0R5A3uCwFtVByjC8/AHesVCVtxYKdPgxqNv4Jov
	 kpWdYnh7RoiiGTL+2555Rlb/wtiQIILjDMSfZJiqYCR67tRfkk5PAyt+TR9ZDosYTQNIe
	 4s9yPV8mzqKtxC2mS8jkBoQ4xCLSWGSwLlZ5c8iKpRuESvQTzqlT0ol0LrHxXnqPbnA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797277737;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Oc5BGGDcRcrh6m3gTazI8iqm3rM6RcczNPb7MWnivBg=;
	b=bcpRbvq+KTdXe5iagmEGFRPUZ1yHMwWQXQDLzGo6WS2df0kSxthfddxJQ5gFAFX5W2I5
	 bKEeEtB/sYVzT2SONyp5fsqFbqNDePfwT80BbNPLQdZorUhW0HW3Op4wFfzlrDPaarId7
	 xhbOT4QuIjRRfadsmAWdHXS8wU4II+ekOn3/I+rP0hqiiEmOLVPczOKxd7Jxl61HM288R
	 4KRLFwFqJnH6rVEm4feNF+Zm5vm6oVhRmmQDfJCxhDsIFnq0qj/6Cvs74mG272x+MqxMx
	 T2vQf9q6QILUaEhoEItpKGFrwRgIqEx/iNiBusK1Zku9wQcALZFZ3E40xOQw3VXyRSA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eg9ub6Om;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797277737;
	bh=Oc5BGGDcRcrh6m3gTazI8iqm3rM6RcczNPb7MWnivBg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fu/f6ySNOxlae1WUOjn+WXYhwwuMBJc+QPtO6BxVCxovJl1TANZUcSpGYYzP8JQmz
	 I0afU4tNt7uBucDJc/L5tw0EIYXHkHZ5KrZdEgm6tPAjwPhW5gGG+MwNy807rUdaTi
	 +yMs5N3mdN1PBlbUwaPJzy2kVtCitq27ay6PowPZcAAgueTwwKSzubRKJAqVuyDRjv
	 pp9qqiEMN1lyPZUN9cmWCY4pfg2NeBQtx6mN+nYwPHnnGVNQGANsynTvXFZND7fYNL
	 RPlGPVAxf17jzBMhNTr7p3gwrWRJ1oIqrPyWc1+DwkcdoHPt9g49f7yI0l4VpQ0zl6
	 TQvLH9RZF4l9Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1177960A86;
	Mon, 14 Dec 2026 19:48:57 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2C6E2111
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 19:48:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2901060A3C
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 19:48:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R6YAc_H0fvJq for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 19:48:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1C2FE60907
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::430"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::430; helo=mail-wr1-x430.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=eg9ub6Om
Received: from mail-wr1-x430.google.com (mail-wr1-x430.google.com
 [IPv6:2a00:1450:4864:20::430])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1C2FE60907
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 19:48:50 +0000 (UTC)
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-4acb44dcd7bso2792414f8f.0
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797277729; x=1797882529;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Oc5BGGDcRcrh6m3gTazI8iqm3rM6RcczNPb7MWnivBg=;
 b=eg9ub6Omx/xNEbPnx/au07G90f8M8MlkZLSHyXUHv4/PjEjmVsIPvlxk3u+wc8fvN7
 ntYuk+r9qKZk2F6whyBSi5BDWPfpn/EGt53NtXtylY/LIgqs2pfmZE/kWOKc4Xb+mDqx
 ZGliasMPyu2LPU+oV4Ok+3SOF/78uORAlZligqnoPST6krSJPsGUCQry0kuHjc1OBAdj
 uyPySt5LlPKYTlABp9wBQsfwzSRPTtlvJkzBcYYi565letJWxbbAtAI9knqNZeuT9nmo
 Gt2uwsGalJSOYEZprSE+Y7wIO+Gb5aQcxzmypNSM3BJ1e0sAy4aNJvVjlaw7HHlpg/ly
 HQbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797277729; x=1797882529;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Oc5BGGDcRcrh6m3gTazI8iqm3rM6RcczNPb7MWnivBg=;
 b=ksHUWa7RN7SZl9B4x+G3tPbWi/b/PwBDkMqGkjN/nmzzHkBtpPZVhFLq1Shvc76AL3
 evX/Oe9DNea5C108skQew2LuYmd9RxYlj1Q3nnlBG3xnO2HpkW/xb5wpybGN54LqPJN5
 arJI1FonvsLZSOTJ1Eibx/sE6ve7wu8Fhv833pZNe6iDCYM+oicQUFhZ41TC1fZEAch/
 87XuUSTBuYIZ9OmEHT+7a3Ux5mT4Z6RbTSOMJIVwfbxRqE/CSxxTGT8rI6/xL+kgRFR3
 cmzZHTXgaRf2vlzHUc9FDurBLceVvIWP3pIQqTREnTXzdQZbiMxLwW7Oa45agcbvax3m
 Q2TA==
X-Gm-Message-State: AB4q+uFW+mHklm01iT+ncA3VMtg7/iJYoNoL32R/+F0d2zCdQHTQfiu7
 a9BuNyCrwpxKVk64Dcf4ypDbcSoDyNcIRVsxN3QaMRaiKt+NPrSBL/OkUfWLjIWMdrs=
X-Gm-Gg: AZFdTZcAy6/on2NRzcn/ZcE0JrYHsUHDgVFkVnIiRyq8xwOD2/udziMgobewQOxhRbw
 5aYERNkcS65QRfoRrGpLGKN9OGy+jpxgLyPl0F8NDAkNU2RKBIde+oj8mt0CSmcoOCaph674f7Q
 yzi76lyT7RRFY2cpScM4wtkjzlNWjkgynknNez6fpOJxYXFyhhcZCPP9Sc9KPM4PYG6i6KwGTPs
 ID6LfOXxgneQLbMG4Ia2wkpfzcHcH0M3138f2uTm2/QKc7dcGC+Qup+rD0Oy2SGb96y7819Ae60
 CjBPyqHF2gYEEPRSwsEosdstUk4rBW5t3yE+ntZx7lgUvJ2ANVMgNo7TfPNAUda6hiFFxNgDFcn
 sBaE/+6bxBWaUDwefTEBv7KXx6DdmGW4N5QQDVuyYnjb0eK5Xn0p839Nzd00iVOvIM3pw0LmRKg
 jIJU8c4MeXiofbUYZnptgfXPbXsIVOpHhAjhV5vm8SEcpMLE3uySBno92pf4VD9j1dSRggRTtYV
 E+xq5OEaUK3lv9U4xOIeTB0pYabwtosnCGB/tC8PIigsHNPXOj1vmvIL4C9ssfAJ2l9DyByfTWD
 mdGIXbGqOVloxzHBhuPlg1dDPWOm0UqjnyLVz6G3wBNqshLSJSc=
X-Received: by 2002:a05:6000:2006:b0:48e:6419:ddf2 with SMTP id
 ffacd0b85a97d-4e5582402bcmr12724890f8f.17.1797277728518; 
 Mon, 14 Dec 2026 11:48:48 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e90382677fsm39929f8f.14.2026.12.14.11.48.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 11:48:47 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 14 Dec 2026 20:48:39 +0100
Subject: [PATCH v2 4/7] buildman: stop returning has_range from count_commits()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-remove-patman-v2-4-6b57f86e3c0f@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797277722; l=2086;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=a+Y/3oyU+l/QvdWz4pcvqlqDaTX66g+fL3kRDhNcRmw=;
 b=8YKMpa406nHDpEGSS7fXGe5B7LBzirOpWL8n6M/ZO7Tz5jb9rRA4oWdVwyM0Xes9DKdN5Q725
 SwesTDVfuoCCjpCqbtpvP8gGzus48FxlnNXJromtUxiE+vr6V64Et3B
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Nothing uses it any more.

Reviewed-by: Quentin Schulz <quentin.schulz@cherry.de>
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 tools/buildman/control.py | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/tools/buildman/control.py b/tools/buildman/control.py
index 95d6445a1f16..d8f64833c496 100644
--- a/tools/buildman/control.py
+++ b/tools/buildman/control.py
@@ -220,17 +220,13 @@ def count_commits(branch, count, col, git_dir):
         git_dir (str): Git directory to use, e.g. './.git'
 
     Returns:
-        tuple:
-            Number of commits being built
-            True if the 'branch' string contains a range rather than a simple
-                name
+        int: Number of commits being built
     """
-    has_range = branch and '..' in branch
     if count == -1:
         if not branch:
             count = 1
         else:
-            if has_range:
+            if '..' in branch:
                 count, msg = gitutil.count_commits_in_range(git_dir, branch)
             else:
                 count, msg = gitutil.count_commits_in_branch(git_dir, branch)
@@ -247,7 +243,7 @@ def count_commits(branch, count, col, git_dir):
         msg = (f"No commits found to process in branch '{branch}': "
                "set branch's upstream or use -c flag")
         sys.exit(col.build(col.RED, msg))
-    return count, has_range
+    return count
 
 
 def determine_series(selected, col, git_dir, count, branch, work_in_output):
@@ -277,7 +273,7 @@ def determine_series(selected, col, git_dir, count, branch, work_in_output):
     # Work out how many commits to build. We want to build everything on the
     # branch. We also build the upstream commit as a control so we can see
     # problems introduced by the first commit on the branch.
-    count, _ = count_commits(branch, count, col, git_dir)
+    count = count_commits(branch, count, col, git_dir)
     if work_in_output:
         if len(selected) != 1:
             sys.exit(col.build(col.RED,

-- 
2.34.1

