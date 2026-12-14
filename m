Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A746606A31F
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 19:48:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Q0883XlI;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=MV+pEGql
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3153860907;
	Mon, 14 Dec 2026 19:48:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xIYzKlr3kwO0; Mon, 14 Dec 2026 19:48:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 52D99606EE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797277731;
	b=RLiTLLhSC92RVtlS53LECJj5FQI23ivKipevWrKBCJbUkktE63L9DSYk/BauMImL0XvP
	 huCDlGBrENOCKJ/ge0PbzxobdS25nrHdwUbMZe/+Bf04NEk/UyJT2x9onuojMby9sTnho
	 TamteovF5g66ysNXP8dLysMMOqTz78qyycZhOrM2hn1DHlUr8sH7YFKrIAWCLaJ/roT9W
	 v1xD1+zL/DI2G+QkX9sMnqzc2Ygs1Edj5+NaFDUE2y1e5q+ObP4AAWULVc5+XrE1tN0N9
	 a2I8hMgbPMHRhiVPxRVqEnpKcjLm4Sar4RsO05TTUc5WaLeBkXzE+7A5Ifxr/Jl7s4w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797277731;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=aQTkDRSfh3k7uGiAEdmEZEpApSrcorR8xOT42bRpam0=;
	b=qM+UilyZjAU4PNvUFslRhh1Tdhck5oYWO02tYiXFh1l3HHZ9VM+Bc8Rp4Kau91PB9bt7
	 YK1jZ/gPU79qApyGHAhssfT4ae3OMuw1zSVBD2psizpA9nezQmu/vOrZdPIT4czVcNUtS
	 4BD55DD+1QOKPDyLhzkBhX+xeLNWhyWRIAAWz/p+jWenGB475wr8j49gKo/hK+PB7WxJb
	 /YXNO7GH9kt72HjUNqSHzwi+T/fSlt0hhMb6sUJfp34T2i2qpAFLqxBM5mKCM2Ok43XdJ
	 AIFTGlnMjCUvdIQe2v+s6MEjpYoUD1vNJfuBr9YeMaSr/LzUWmvohbgH7C+i1khz+BA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797277731;
	bh=aQTkDRSfh3k7uGiAEdmEZEpApSrcorR8xOT42bRpam0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Q0883XlIsDeP2kRb9d+Y6EoRl4YeI9XpYvf4ydIYrHXR3wi1wO4DSZC4T9sSYEhah
	 I03YdGERufaeF/Ala504FQLaE1mtmOQsKkuxrAhbB1DI1WxzFvFYbno1qChXTI7Vsh
	 Zj2QCJ1q5SHlYrCFl8IshtXlM3VkZgEFTgRUcWMS8fegXQG/5pnCDMQG+/Y5fvISEG
	 YAW8Wmy5D0IlgLHvp7j07qN5unktndgCaPeXxYh5lD+rPBHnAIZtc7VTOo09XaCUy+
	 kAqQcfNLlZ6gwSATdWqXPbRj1RTmDVpsDbdOF6eoEZNTI4/UlngXy5QuaV8+51AVjC
	 dM1r9iVuSdWfw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 52D99606EE;
	Mon, 14 Dec 2026 19:48:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2130A111
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 19:48:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1E0A080CF1
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 19:48:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xKKfHO0YuGLF for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 19:48:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6D42080CEE
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=MV+pEGql
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com
 [IPv6:2a00:1450:4864:20::32a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6D42080CEE
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 19:48:46 +0000 (UTC)
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4bd86ee2b3cso52185e9.1
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:48:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797277725; x=1797882525;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aQTkDRSfh3k7uGiAEdmEZEpApSrcorR8xOT42bRpam0=;
 b=MV+pEGqlf2JILJlXUb2qKGw0f7u6eEU/84Pp4P35mTyYx4174tLL9YHbNULB8guHgu
 STDH1iCqd6WF6JSoW8jiGkAnJDAH8hA6CkDHLA/dESRdoRIWN1pOSE1AlixzofgU3iqb
 SrNXvHPfupw+qWDm5ltkXBO9qV2lfQW+Sn53eD0vVPLIAjiMIjAezLF0fGNi7k3Y3HoH
 SxYi1R2n9KbJzvqm+Qxj0wtzlyzkUfdoRN/UbWtZUB00l3rIqfXjiQr50kEoCzaurNGQ
 4a+KBtMrReRXSR8KCr5kIB67yboa9nzVozf5EJFzVyJqYw3w98uZbW0Z2mOqBphz8ZXi
 jYQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797277725; x=1797882525;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=aQTkDRSfh3k7uGiAEdmEZEpApSrcorR8xOT42bRpam0=;
 b=1I33pbeunrDQzeQJFPL/wiY7bqXclAiUiwSAytAH0XnE8Mzdg10bFARcXSSX83FMXS
 wztpRhT1Oxu/6M6YIlYG+RVJAGwXIOYNFchr8hojVb72V3ScU90onNPkc1FfnPgH2ZTN
 Xf3czUk/UWTlxezTPA06Q9UZVrTEhqNutEijQ7EGZw4VHyJeQeBzZlNZBstA6WIhzR78
 Ce3XGZUHjN0/pYMGaBhu6E5X5ztlDphV7coF5MoJhoP1m/iigI5rHt25IbUVcl5G/UGh
 80Y0fs2XK+tKiOVmp8rhcm1Wdzkdw3jYYg/2jcc+XXiNTpwRwkdLQGX7NvaOVcWLGUXu
 4tow==
X-Gm-Message-State: APuU4Z/Z5bkYQ82Ll54Z7H4hg4iADBdc/Gun4PUN0TSLtvgIlw/F8FwL
 viWtlVsam+GvzDPqIjv5kn7ra9H5I1tcQTTVt3hgh5RmzeDV7epTqlC1QeDv8lcKK0c=
X-Gm-Gg: AZFdTZcD5t9vzQzuKlIcvoShFl2ZdO0bzsceS8cxk8GcioiDN/ho41RCz4vDohx7qAz
 7ImSdZffPCP2xjUMRSksvhbI3j83S6kukHTUg6X/+BOaGNOJzNdN/COlh4kIrL244/YmbtQLMRv
 yTR8ODecxBgH1tRIUtCwbPwEsAHgYJT39tHvvIKZX1ql0dGYsL7/vtwqGuhPPw/6jShKIrMy2yq
 QGMEfcHsxU0ZiUILJgs96/HZhOFaLOwSF1GEwv+v0L6NQbcs0Fz1OUM1Hoo/FPDrlU5QY9TGZA/
 7rlG0btFj2Sx346eRhdFSblIDP6uYM7ermnIxKkkwV24kZ7CA546O5BQlPu7ixcvr5TMpSlEJgn
 zRLS23mLnR1ZeuytA+JPsg6Kq9YG/9ZNBt1tshFU8monx8Aky8Ecl8unhk2TarLq3JdQZNP9jjw
 WUuflyYDNSpiQuzIbvZhGmq/D/HWgrYJSjcOpJTzNo10mQZLyixxMEfJNEzm3BDsPwuq1nVv+u8
 qkizJN6QPFJrNcUETB4T1v2YYByqPFynx6TCyTaJR9OjGxh9m7HStveRcKrBcvew6PomsLwDrRk
 tgm3Umvbp8X1unzVHpWyc4vJyrZxnIHvt7gktMwTdwnqYknkEjx9
X-Received: by 2002:a05:600c:621b:b0:4bc:2f60:29e9 with SMTP id
 5b1f17b1804b1-4bc34d35087mr135820975e9.18.1797277725168; 
 Mon, 14 Dec 2026 11:48:45 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e90382677fsm39929f8f.14.2026.12.14.11.48.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 11:48:44 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 14 Dec 2026 20:48:36 +0100
Subject: [PATCH v2 1/7] u_boot_pylib: gitutil: ignore log.showSignature in
 log_cmd()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-remove-patman-v2-1-6b57f86e3c0f@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797277722; l=2045;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=EANXtwo5yebPDvQPSXVD5/ykBULVeCsJgK3vhWGFuho=;
 b=srRfvKiWryQgjn45FL0gVgZla9Az6crRDv+G9a57MnmuCAZIINb0npnOVIl50uWySX62aRe/t
 18EQkFPcgURBsG6cioe7rxX6A6mg3rfOiCUgHcmueDtoX6Sx3KMjbtI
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

With log.showSignature set, git log prints gpg output for signed
commits, so the helpers counting 'git log --oneline' lines return too
many commits and buildman builds commits below the upstream. No
caller wants that output, so always pass --no-show-signature.

Suggested-by: Quentin Schulz <quentin.schulz@cherry.de>
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 tools/buildman/func_test.py   | 5 +++--
 tools/u_boot_pylib/gitutil.py | 2 +-
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/tools/buildman/func_test.py b/tools/buildman/func_test.py
index fce615ba8b83..b369002d4c3b 100644
--- a/tools/buildman/func_test.py
+++ b/tools/buildman/func_test.py
@@ -301,9 +301,10 @@ class TestFunctional(unittest.TestCase):
             return command.CommandResult(return_code=0)
         elif args[-1] == 'upstream/master..%s' % self._test_branch:
             return command.CommandResult(return_code=0, stdout=commit_shortlog)
-        elif args[:3] == ['--no-color', '--no-decorate', '--reverse']:
+        elif args[:4] == ['--no-color', '--no-show-signature', '--no-decorate',
+                          '--reverse']:
             if args[-1] == self._test_branch:
-                count = int(args[3][2:])
+                count = int(args[4][2:])
                 return command.CommandResult(return_code=0,
                                             stdout=''.join(commit_log[:count]))
 
diff --git a/tools/u_boot_pylib/gitutil.py b/tools/u_boot_pylib/gitutil.py
index 59688aa71476..80a41adfdcac 100644
--- a/tools/u_boot_pylib/gitutil.py
+++ b/tools/u_boot_pylib/gitutil.py
@@ -32,7 +32,7 @@ def log_cmd(commit_range, git_dir=None, oneline=False, reverse=False,
     cmd = ['git']
     if git_dir:
         cmd += ['--git-dir', git_dir]
-    cmd += ['--no-pager', 'log', '--no-color']
+    cmd += ['--no-pager', 'log', '--no-color', '--no-show-signature']
     if oneline:
         cmd.append('--oneline')
     if USE_NO_DECORATE and not decorate:

-- 
2.34.1

