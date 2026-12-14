Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 513FF606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 19:48:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vhNhgyp9;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=p1ApJXMO
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1EE8D80D01;
	Mon, 14 Dec 2026 19:48:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q1BL4m_Ee4ma; Mon, 14 Dec 2026 19:48:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6B55A80CF1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797277733;
	b=Elrinb0biYlpPm3xSICWpZLvu10y6/BR6dSaWqbaEi3eSQhUAkA7exGcvHc3bSczSiiL
	 MhCMSE+NoXUia/AZYapkNY2Pn1P6lQ4sMoSqC7X+tZtRnt/l+Oi0h9KU4qWyZdigGoEXX
	 4aFsJo90mLSFcYBXFg5/5KIvtpoqHGQuevrV2ZSMvG+Q8q9wpptNomOG4KEAky16CQP0G
	 i7zTpIt+tw2sQo5DftoKNzllWYvQHFQdGQXgh+8aheF3p1Vo0F3THpWdwHPLqqJOHBl3Z
	 OtuUp+KeeyvQHO9cGFPOJJb7MdPWimM35m3lW2thYtzM1fWgjfJmf4P9W5eaQDIk57Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797277733;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=4SYt5A4S54l0nBTBo6MSUchBD4FFkll44aP0YKo2Mts=;
	b=hjku9CyBkFlSLRb0oIz8PpOr/o6+eqilsK/4adRFMONqyNjZFWZfCoEkINoyRXJrhbT/
	 ytUmoAd7JkHKbJEnKdxQ2TSrOdPKVNciCFwUvTaqp3Dmltri2ff9GiHGy9xzIsF4o8klS
	 Dn8OKhDkZPLzPqNbxPrk7Aru9dRVBI2wetQ/gIPA2g7sSv29A0RpJG1CM+38GDe8wTwqa
	 xoAEanowlKzl3tfqGWkU7O3BrMotvx8p4quqDWVQ1Zbs9YzOxL0cE/VrdhA4mjHmcMw/5
	 cmzajri80npKsuE+xpKfjRhHXpmuxsHSrntKWTq8JmJnfYMYnkrxZy0Lta4bVWumOAA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797277733;
	bh=4SYt5A4S54l0nBTBo6MSUchBD4FFkll44aP0YKo2Mts=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vhNhgyp9WtEH1jy/FcEDz04u7UhDBT6xjcv2ND5XtpiRhSsn6G6k17G3ySI79KYWb
	 bnqWvWqaDN9U/vD6B/WVzXt469Mb45EsyipYiQ7Q46hAGGQXOswSw0xmZ9FxUmJ9qI
	 0NJL5Ow+S6RJH7Yts+Dp2ok9HvYCgEQbI8+crk+EPhV7hRbYTghEr1elPraUKl2YB0
	 DTBokT50lGJL9v4awNbo6VFfaJONorkcHydmMymjaufcrTu7Te1fd6kGUydEqELYh/
	 qgcTfk2jWKshF7+tw7IOMFjBbQ7lTRll4bJKKAWGbbHlkIeNHUmECMXY9MHue+vExA
	 Z5sbxE0chvFUQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6B55A80CF1;
	Mon, 14 Dec 2026 19:48:53 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 89223111
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 19:48:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7B16240533
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 19:48:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yegaivRWJ8rE for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 19:48:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8C5A840515
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=p1ApJXMO
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8C5A840515
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 19:48:48 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a00so475e9.3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:48:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797277726; x=1797882526;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4SYt5A4S54l0nBTBo6MSUchBD4FFkll44aP0YKo2Mts=;
 b=p1ApJXMODh3hGBalWVFfBmU6ylwa/e/VtiPF41gqnZAvqBa25U1QCm9ktPiCnRFyAV
 sosDuNuIbPwiHwPz37EpNaerCh1dr1p5pAddgiJWECRG7rihJ0S80w5iNVARmoKVGlkp
 9otQ9hVEqzL7ks4L0LXkQJRWeo5wdHV3ir8lzMI1GjTMcgbrqsLzrJfHiO+d6pHG4SX8
 OUN4WGwutQ9ob5JFXkdqniH8jvWqCGJ3wNZfE+UjoL2JTa22mlGRdKbHe682R34qfFPt
 v4Q3wxGuY6lmjh+PdrMRIdMxYvGDjTnZfEOGqQ5N79F/5DX+6wtyDXBl8Xu9p32cG0u5
 6XQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797277726; x=1797882526;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4SYt5A4S54l0nBTBo6MSUchBD4FFkll44aP0YKo2Mts=;
 b=TYa+qaTpUc/qbU38dcqVOjlzRsTPZTrVi6PObvOoo+kLLkQo35xkJmEFPfBC1l3WC1
 /CL/+DBEEA8emQ4ZzkJ8ltpinaUJAIrOpgaKrJi1u+61F6+Bf7ngptl17LxBUw/O1DVr
 vAtDWVCVnHOVh/otM2UV9N7lxZ2dj36AY9QKBjZctAdZJnHA0XUn/AMa3Fvcj41PSB/6
 3pL7ZDE884gkjq/pSj5yTn182uvRJuvNUYy9Vx4Kl2HA7SZ7Itb9YcMM5nd5ccCtVv5w
 KKki9HXlm734Q+Ew/hSXQ0AfMD72FAoCL38aFKY8MeYSDa/ITglez3p3z6HYVttdH7I8
 a8fw==
X-Gm-Message-State: APuU4Z//0OLdkONMfQOU3v5seVKjYt1drIqTOq8cPGBYex9cbmKvTSdI
 PMK+zPzCTtEnNTz4DgHTh4elIZO9020GIB0GrnTr4Ig7vpD2pMpNa0sVkyQXDyjn/ak=
X-Gm-Gg: AZFdTZcrE0Co88oiFfnDX+Sr+dNn4viQURrjso5H/KcYyLP2m2AWrPKZ4HRMbr36mmk
 RknwL7nTSWzzFvTZIBpeozOFFXl35kD+Z+8EhTVeZU5Ka0+20YLSsR2Iev0c4VfqoyQyXdWe536
 N6l3jY41Wx5Iyk2+i70NIZSN78h3RZsV8DqRqNRa9e1OKialm0D8vRCCq3TiykELeugot6cnZZz
 4aatuGRQgjKL/rszBxAWy9Qmx8u/1QbFp41s+YoZrt/qfn7hg1oIYScEHBPMJKuJi3KiWyFEejZ
 +K2IUTqsD6/6DOuPo8k1MDj+tRa6rEBzT5LmjZlkyS+DBzGo6XBm7EjtIPgCygIGrmqNm9A4T7v
 04UzV1Z1BW2rPBLXfvjgNfRJbBKpVwNnGyZYwygNlJxStPBmaOOj1CxAaHNKyxv92VNwu2cRp5e
 SAYXhVjYSbOjZy7//3q84yVJxYjSsbjHh3FzyYWovRlpNZ3T4UU+0+lSruuffFH/HD37R0f8dus
 fNIoKW4tDPsmcwVtmbws2mVw0pGmSecjkEoQzlSJnt38iW8mDoofaP3lOf1YxWqFj1pNPh6PpWW
 f/+/Dctn/obiu8XoQW/K89wZtQfWdj6ZlTW9wwyrsaNEqpH9XhGiQL2ZxRTnr/23LSnPWxCD
X-Received: by 2002:a05:600c:3b9b:b0:4bd:813f:558b with SMTP id
 5b1f17b1804b1-4bd813f592emr83163145e9.11.1797277726225; 
 Mon, 14 Dec 2026 11:48:46 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e90382677fsm39929f8f.14.2026.12.14.11.48.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 11:48:45 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 14 Dec 2026 20:48:37 +0100
Subject: [PATCH v2 2/7] u_boot_pylib: gitutil: add a format argument to
 log_cmd()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-remove-patman-v2-2-6b57f86e3c0f@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797277722; l=1567;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=FSGcw19JuWYnuMaM1Sd38w6ACn/X5xvSoNuyhhUkgGQ=;
 b=J4bzbKlftAjYSsfqftatjznMVaSAWXr21f7ZYIgaLxZUmtDPHN63U/wXCVz+EMR60xqr5noq/
 IAj6JOKK6nSANfz/9wQ4vZ4ldmQY92rd5PVbB1BQGSJ5AALbAgVXSTY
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

Let callers ask git for a custom format instead of adding --format to
the returned command themselves.

Suggested-by: Quentin Schulz <quentin.schulz@cherry.de>
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 tools/u_boot_pylib/gitutil.py | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/tools/u_boot_pylib/gitutil.py b/tools/u_boot_pylib/gitutil.py
index 80a41adfdcac..1035d081c3ab 100644
--- a/tools/u_boot_pylib/gitutil.py
+++ b/tools/u_boot_pylib/gitutil.py
@@ -15,7 +15,7 @@ USE_NO_DECORATE = True
 
 
 def log_cmd(commit_range, git_dir=None, oneline=False, reverse=False,
-            count=None, decorate=False):
+            count=None, decorate=False, fmt=None):
     """Create a command to perform a 'git log'
 
     Args:
@@ -25,6 +25,8 @@ def log_cmd(commit_range, git_dir=None, oneline=False, reverse=False,
         reverse (bool): True to reverse the log (--reverse)
         count (int or None): Number of commits to list, or None for no limit
         decorate (bool): True to use --decorate
+        fmt (str or None): Format to use for each commit (--format), None
+            for the default
 
     Return:
         List containing command and arguments to run
@@ -43,6 +45,8 @@ def log_cmd(commit_range, git_dir=None, oneline=False, reverse=False,
         cmd.append('--reverse')
     if count is not None:
         cmd.append(f'-n{count}')
+    if fmt:
+        cmd.append(f'--format={fmt}')
     if commit_range:
         cmd.append(commit_range)
 

-- 
2.34.1

