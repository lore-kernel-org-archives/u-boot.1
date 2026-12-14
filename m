Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B356606A32F
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 16:04:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KtMsldBA;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=hTCZER6b
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E36FF60A55;
	Mon, 14 Dec 2026 16:04:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DIZHg5inYQ6I; Mon, 14 Dec 2026 16:04:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2F62C60879
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797264250;
	b=Uf0AXdrlzpGxs1oo/k0Hbs1qwzqStzgP7dafWlvlgVEIbC2IlY0YIXV/ksf0cqmd0Yjg
	 ZBEhm8gPr9uDI8lUuIvndMNEyTge6OYDD3juyCoK32pjCjYq0NRk7vUFYuPNRMjHqjLXT
	 NcSbd3oaf/M0L6u1RKaAzQJ3X/4u4Z0+gudd5V5RHlUa0dTAgiwp6bEdpW6mO3xL7T73c
	 LLE3CF6aDRkdjjYXWtcT2Gv/KzPtKpSblgLbWsFnqn4URapOWt20WYV+5yySeRHinngz0
	 ByjnfAOzZtil19IG6MOaZWCVKpbr2MvS5qheNRcZ8GkqX2ivL4UCtW/7k2kgrK787PQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797264250;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=D0lUF4mZfU52gJb8cd5k4t044dWbUvdyGtXntFQt1Rs=;
	b=s3VVw/4Q3o+2B/UCLKGpZlcIhqrqnxeHnVnfxkdjlAX2ldRMXko0QDBmeiSfAGueUEu9
	 pjDqj1RexRPJvZLTXMjzBPZL+uRyKZwMCXpSNE0PfZM7TVx4Zc44OFh1/I+OuZKQ6IxYG
	 6+Q0ZogYEZDqMNdRh4hm+1pq01JqMNd8MOy2+7O3arjZaFgk148A58s0w3Vb03Hv86dz1
	 SELRZq/BnqnGQcB0Nu0UzdVN/spB8t+oZNlh9KzyJnEwKQ/abru56IcACl6hAcuV7gsFa
	 T4xCsAAwi7OqxNpcYaMewyoKDgkyuL08APn+z7L0V/cHItrFvijnBs2HUhse+kTQ6Gg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797264250;
	bh=D0lUF4mZfU52gJb8cd5k4t044dWbUvdyGtXntFQt1Rs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KtMsldBA7YKCN5lyUe0BICbMC8vxGfEpXYMJdkHQLRheK7wqK8wS/OQojiNqhfB9A
	 NTYR30EYttfzLDJVPQbXYaa0Q1RNBiPsp9Gce25peSx0ZC+l85QSZjkgsEJdp6c2lm
	 2Z6L3DyYuZveZ8P04KV+CjWG6rxgLJEEgdh0Fj7vPwWLzh45NA3EX2H54sXyUKchTp
	 3tO8nBGPmJQ3g9fDVbGiYPWOPlX1mD/rrOpKuloo9YiRX9KqmbX2ampTahsNCEb8yx
	 zYXCnvPzuyB3wDTXmv2YKGv2kYcWib0zrW1IV2RbShkoTxnYVwwUL6jv5JWGZSMe/1
	 MyuQ0rY9Qx65A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2F62C60879;
	Mon, 14 Dec 2026 16:04:10 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id DFF24111
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:04:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C64BF40583
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:04:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8DhtDTRPFAgx for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 16:04:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E5C8940563
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::434"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=hTCZER6b
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com
 [IPv6:2a00:1450:4864:20::434])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E5C8940563
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:04:05 +0000 (UTC)
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-48e3b22e971so1700269f8f.0
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 08:04:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797264244; x=1797869044;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=D0lUF4mZfU52gJb8cd5k4t044dWbUvdyGtXntFQt1Rs=;
 b=hTCZER6b4dbpbEnmNsNSOe1fEjD3Ku72PsdGd7SUSrgizJrV474DXOG6n6WKO+Ki/X
 PAD06z9fDB+fKsUMzFSO4kbkc4016RtYFOfm3vbcnj1mF7CTmG1mm0ArUTuYs0D818gz
 w0qRK28mUckg+wXbYu3wsIgAmH1Jj+tBh1bziqy2A84DvefO6VQxCgVWpjA4nSR9r98h
 wDR9l7ccxcvcU0QsOQUQhbinuSynUVeAgdD4Dth9v4K/50qbf0ZTJjtWztcgD+VKvp+i
 P/jfQbuZ0A0Lip6f1NUyyfRIhVQSy+gp6Csesse8z5WXNW5mU22sqYRDGycvK/blHn8c
 EKpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797264244; x=1797869044;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=D0lUF4mZfU52gJb8cd5k4t044dWbUvdyGtXntFQt1Rs=;
 b=AZtRBqt5lo2E+SSZuFUBRqcGl1fxwnQq7IdaELBGhCcOV8ZwLqRx3g2mpd2AU7OHyL
 1iUIfvUGMhVpEBPE5I46Drk+IT8lqbibwkDHUBbb0PhDIm1CrlCRY7zgZrpLJLawZTa1
 1GUg4xT/PZ5HqPHmjwiNLkiK7oM0dv3nIf1l7nYeQQetPnX1NgWTmpJ4U5YXuikP28Fj
 5yBHkZnRkLlxAvKNhk7c1Rp/Q1khR7yT49A/h5GxwyR2WyCdk56QIPcBhhVsyQSP9qW6
 tHYSJEIPZFPjrgYYBW6qffom8HfE8Q8DcxSQvqGpLqCF2PBZqLrd5E22T/WTcUR3HjNK
 Wi0g==
X-Gm-Message-State: AB4q+uEAAacMUnjbNgocweM6VdVeUmY+wlHzeMMGPfFICtFwkwAnpOTS
 sIoc91hUBcNPv2zMD02+x7l1mVOgoAujOn0DOyYHOUraXkrNQ056NICUxr7a1pB5S4c=
X-Gm-Gg: AZFdTZdG42JCsaIXwTMaFjC/PxOE2n0mn8JfM/zV6Mh2FYkQnk/Q9vE5u/vXjNjLb2K
 R1DzGuC2Jcm3eRZOuhL9L3STMK8BlxtIq/IvkGcbkg7nqRmNx+zIqLG1pUfkEJb2mo7hqNs89o4
 R5tESdfFNjfiSxM1np59B9uAot3qXoKJkGLJx1PcXXkMsjroGkxKTdLJdZ2c2lGJrbDAeUfH/KH
 O0uuZnI3EvFZ7twKc/X3vJKjTSTrD/o8Sdf+9VD/fS55xCoatbvswcZFsrjTmRhkGyLgkzos+36
 CtU0E42/HDTikKEstuugMCANCBjbTBNZ5gJs/xskzP685Jy3XSS6LnkTSensHqP+Qv0Q5FvXP+J
 ayyq0fFUQQF6rUX3n+xCiqkEWPVJurx7b79U+4mnY2h++25DyMF7BUZUAk04i4yUnDm56Q9L5jC
 5IgV0eojcqF9gq/YAbwgo8l2n5hixNy2y7sh6C8OKDUOLFA9j6Zt08tyLJ1NXGV9d/vp9AR13TO
 +w5QJxjJThW0GJW3McnbkVBbcCXRyKVhtEVJIqe9d3SsyFDm5BnhZ4HlF/zpsh+LTCZodt5iPOJ
 36fuaWa/mj+eJ4MwJi7jNbzKBLHkL5Z9BiuJ0IefAOclmGfRfWf0Be3llqJH8iJPmayEGFa4uYI
 uGKgz6HRjHa91zYcKIgxRVEDyUHgR9B++g4EnvXNiUI9zSEiDfd7/D3q+Fp1RBVX7s1lWZu4MxV
 +rnJIfHquzBR7klOOgvrYpQo+eYpR80bw=
X-Received: by 2002:a05:6000:2c12:b0:4a9:dcdb:2e23 with SMTP id
 ffacd0b85a97d-4e4e8d15d44mr14208130f8f.56.1797264243983; 
 Mon, 14 Dec 2026 08:04:03 -0800 (PST)
Received: from [192.168.1.100]
 (2a02-8434-7c41-c701-8278-849f-666b-c282.rev.sfr.net.
 [2a02:8434:7c41:c701:8278:849f:666b:c282])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c6d9477sm10917815f8f.28.2026.12.14.08.04.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 08:04:03 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Date: Mon, 14 Dec 2026 17:04:33 +0100
Subject: [PATCH v2 3/7] doc: pdfdocs: instruct LaTeX to cope with deeper
 nesting
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-fix-doc-building-v2-3-6c7ed0f476f6@baylibre.com>
References: <20261214-fix-doc-building-v2-0-6c7ed0f476f6@baylibre.com>
In-Reply-To: <20261214-fix-doc-building-v2-0-6c7ed0f476f6@baylibre.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Julien Stephan <jstephan@baylibre.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some pages nest lists deeper than LaTeX supports by default, making
pdfdocs fail with:

  ! LaTeX Error: Too deeply nested.

Increase the "maxlistdepth" parameter so LaTeX deals with the deeper
nesting.

Based on Linux commit 0df8669f69a8 ("docs: Instruct LaTeX to cope with
deeper nesting").

Signed-off-by: Julien Stephan <jstephan@baylibre.com>
---
 doc/conf.py | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/doc/conf.py b/doc/conf.py
index 0d56e4f7c3c..c634e83b815 100644
--- a/doc/conf.py
+++ b/doc/conf.py
@@ -360,6 +360,10 @@ latex_elements = {
     # Latex figure (float) alignment
     #'figure_align': 'htbp',
 
+    # Some of our authors are fond of deep nesting; tell latex to
+    # cope.
+    'maxlistdepth': '10',
+
     # Don't mangle with UTF-8 chars
     'inputenc': '',
     'utf8extra': '',

-- 
2.56.1

