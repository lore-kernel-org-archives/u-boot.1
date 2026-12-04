Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB50E606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 18:13:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ORtzBN0j;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RpuS7DUs
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2F83D40E11;
	Fri,  4 Dec 2026 18:13:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hIovBxIEiddV; Fri,  4 Dec 2026 18:13:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8014540DED
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796408032;
	b=SjTDYK9Ne3BRLBCqyicXMf7gI7367kc4gYr5lhaUTsaF7iEqiujsWBfY+QF5thphKlIU
	 kNrdtc2hZDTbhBw27CkesMcTlhcIL1/tqNk86GKUHO6CekbZGjzNsVlfan8QBGlBFyNGk
	 bgCCGCbhto8yXL7NZkbIoatJ2fgfH6mx+fWZP8oEYmwB0ZxyNnrY5FteDJl8oj1Kwloeh
	 Kd8KPNDmSkaAUxZmBBhNP5WAMFjsr4U5QdrNzskhGu+TLIlr2/oMfs2uRiqm05K73GbTD
	 pAhaH5PIVFjuMeY4njnDLsXNYF9bOsteOAjC/UHUqmtE3wNEuaU0etHvbaG5TsrD0KQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796408032;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=t/6mMxKjERAiGlj++S50BloqX5naNjwr3Vd1kKZro4w=;
	b=oLi1RqV9g/pi+huCMX9vRBAZWRFc4vf/wJ/HzAtsd6qez7G4b2UV8nXnZ1YUkMBqMKbG
	 G+U6bo5qFy7hiWdCRrxoyYakuyx6mML67hrknT0FZQ2AZCSQ7mbO9Jk4MdSZTrrfK+0DC
	 7D216JLeN+LzZDXlF/rsCKht2AVftmyfNGkUqv9OG1Y3pyd4DybbPEglZoGLdWdLdrApf
	 lnX7GNHkrlvd7357SDgCgJkdQU+55W1tIfMC21SQ8p+Ad5FQ+eQGXuweJHB4MRnxlvMG3
	 iTNqOvfxXDFUlIzbX+FtR13XaKVaieUgO9yPpL3WV0jcyP1003dSrjnGyxwsxh89yvw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796408032;
	bh=t/6mMxKjERAiGlj++S50BloqX5naNjwr3Vd1kKZro4w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ORtzBN0jaAi87gzDfEAVL1VNfr1BP3tyGkJZmqEdNW3J35omWiGUjB+nR96sG5bqF
	 Rb7Zu9NcDNJIDslZrvvb4dgA+uyOeCwbz0xQwbwFpMPpDxrb+SjvyMnUlCdfhtbK53
	 fz1wVm5KDSZyVEsH4JWZDNAGBOQ+6dSOSCebNO49nogm7GXXaxYKbep6MNFhvHBLya
	 t7DPBGaKtryBzHHad7CANG4IwORHfhOdoyD3gHU/CO96LuWtVhGW9tiknQ/5RIvYd+
	 O5mKBSDEKW/oIo0DuOix4YPAfpIATZaHlnwH7bTmLOuYxyvmcOEdaOwMHYNQVxfAgY
	 W8Gr+RFN64foA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8014540DED;
	Fri,  4 Dec 2026 18:13:52 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B87AE2C7
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:13:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9D8BF839BF
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:13:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JC4BCkshLGL3 for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 18:13:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1E629838F7
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com;
 envelope-from=andrew.goodbody@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=RpuS7DUs
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com
 [IPv6:2a00:1450:4864:20::42a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1E629838F7
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:13:48 +0000 (UTC)
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-491846221ffso1103312f8f.3
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 10:13:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796408026; x=1797012826;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=t/6mMxKjERAiGlj++S50BloqX5naNjwr3Vd1kKZro4w=;
 b=RpuS7DUs/cfpbfsmbRz+EijaQwVNku9ct9mW/Q8BIN12NUt2IBFPnm+kca4W9itUGe
 m/a6jZzjj8Qsov7wi2mTLtTg7BWtAejs/VqCF/QDmxg4mdD9r5yvWoz9naXByKi411P2
 53R+jodiQ4OYMXdSJQpifvtyRTO5UyvBDlCJzi5PxX1we7YZO5pTrN5nwrXcKcAIhAkc
 d2kXM57SXALKe17CjvIF00yGj42MLRpgGS8tWWyxnsfokDdkPHkhbsRf5WFBAjzrKzO0
 oymVIqJ6qFmuoenWLO/dcN9BtvuhH3pMMyto4h7eGgvazAZor92Eq4POU7VcN31gchVG
 tB1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796408026; x=1797012826;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=t/6mMxKjERAiGlj++S50BloqX5naNjwr3Vd1kKZro4w=;
 b=aCxZ+EceM30dfkzp1FTRa8d5v63XnDv0ZHUUGpbiBhuicO8MrRVRkgkApzgXSXAbeQ
 CWzWghvORohcQOez30SK4hstRwH/Zm+yxs/MbkgYA+A8dqCiTTTSyPe8Wf8zaFnZcMsm
 oKxWC0w5vYKLG6zX0JE7xiXgaJLqBj4Ku9nu+dmhX0J9IaG56/mEM1IGGuiVfUAA5c4V
 EL5oipoAdF9VVJFnCwDTMuitV7viVFWxIPs0uf7U9KRNtQkizglbvvPsV4CcOigmFojh
 951M5ss8LJrks79lqi5oZ3UmirbeOzkif2Mf1KCJxaX5NAFcvj1PkFdi232gIxstHlQj
 scAw==
X-Gm-Message-State: AB4q+uGXC/ZJeLSUQX9dmpN01r/T+a32WRw1yLwEwwRolx8sZVy6xdEH
 lo5aB4rIMsLUnu4tGW+nY85Z7y0YDIk2sbY7djOSI+qRAv2kRrP//C9rFkYJqhVKy0Q=
X-Gm-Gg: AZFdTZfDxBVf7cYUy85QFe/wNixmq00VPszpcrdSFiRuRvHv8sbO0QvSZHzo2L7c9WI
 rZcawiqEUev1HrG2RLqo9jWtQHs6KIAl0jVJ6WEl3cgJLy2aGc/qRUvKbe54eTHGbVlGLipr8uI
 9AzuQtJ+IIOhgmauYNlRf77OMdwzBOBefsF9dMcOgI2fr1CviqNA7/A38fiY+oQWFgrLH8Q9Nea
 qeLORsEoKxBhIdCOIsSQgR7bZ29y02geSJFEJ9/jlsimZDm+xlvGq2hCS3bKqNhlfD0BwjgHVNT
 o+rk+SNGlFtPKaoIVNnMk8tlH4XgXj1/VLV9gthz+m31ouGsP983sFbb1LxB3FFxa3aYtSwZzwc
 F1/5LSwHeE4ohtP86UYvBsME/K/+d6jDETlNE008J5QMNEO58edeXU2ViC/NPhBydUcDoX/zHQA
 i8iSzRcgkN+SooZR5i/v21wgpuC6v2/fmJW1MAc+ZONwgbPAxRamTkAmfj6JyMK19XSVkaUUNVd
 t6507z51Cs1s9X2SG9DsE8l+rmAeHwKjOvZK8RqbSDfrcn14kFJfX7vTwcG4zoX16zi5gjJjYN1
 p2BatwxQ18yi9BZdCvnYcIjfHFcQIWPT7bSh9sGl4Mt2De0Z
X-Received: by 2002:adf:f9c3:0:b0:4ab:f5b0:a7fa with SMTP id
 ffacd0b85a97d-4d1ea97daefmr4159769f8f.33.1796408026104; 
 Fri, 04 Dec 2026 10:13:46 -0800 (PST)
Received: from artemis3.elfringham ([2a0a:ef40:ee3:3401:7071:3a81:cc99:9c2c])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174452809sm6915361f8f.53.2026.12.04.10.13.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 10:13:45 -0800 (PST)
From: Andrew Goodbody <andrew.goodbody@linaro.org>
Date: Fri, 04 Dec 2026 18:13:38 +0000
Subject: [PATCH v4 03/14] binman: btool: lzma_alone: Update version
 function
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-qcheck_fix-v4-3-3cdf2e164297@linaro.org>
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
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Simon Glass <sjg@chromium.org>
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

lzma_alone 24.08 now prints its version string to stdout instead of
stderr which means the current version function will not find it as it
only looks in stderr. Instead look in 'combined' which contains both
stdout and stderr and so will work with older and newer versions of
lzma_alone.

Reviewed-by: Simon Glass <sjg@chromium.org>
Signed-off-by: Andrew Goodbody <andrew.goodbody@linaro.org>
---
 tools/binman/btool/lzma_alone.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/binman/btool/lzma_alone.py b/tools/binman/btool/lzma_alone.py
index deba3ff7677..ac346cbca12 100644
--- a/tools/binman/btool/lzma_alone.py
+++ b/tools/binman/btool/lzma_alone.py
@@ -116,7 +116,7 @@ class Bintoollzma_alone(bintool.Bintool):
         Returns:
             str: Version number of lzma_alone
         """
-        out = self.run_cmd_result(raise_on_error=False).stderr.strip()
+        out = self.run_cmd_result(raise_on_error=False).combined.strip()
         lines = out.splitlines()
         if not lines:
             return super().version()

-- 
2.47.3

