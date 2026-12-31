Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D68D3606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 09:04:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Ya8eM5iN;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=vominov.com header.i=@vominov.com header.a=rsa-sha256 header.s=s1447476 header.b=TmKzb7Rb
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B45E0606EC;
	Thu, 31 Dec 2026 09:04:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Yn2_RUGYjkXm; Thu, 31 Dec 2026 09:04:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 122D860708
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798707858;
	b=rA11s7am5phwEBHrYC0iFx0IGsFgsdLiH0zZkT4+UbpgY0xvCuXuha5keaYpqCMA354U
	 BPpRIsjLXvXlGOlb5OdLeeRBctpPG5erbyYuSAlZCauXBP3OW5fd+KfmPCWxdoJX3GGQc
	 YnRcHZ34yoiB0JrzK/dxYd+Tqqv5iB/04gR2HleQsPehHq2xRXhq7mjYlIpKsuVfA1ord
	 ksvJvr5CEOmHoi/ESkFxm4n2LbAstM3OnqO4Vs7JRoqwW9YC2IN78U4D0SOLCTX0PjM1M
	 0hQDb/RjL6k0U1OV7f8mYS624rkxEk6raAl0lKQftQOCEI7kMYe9tUrQZiG1uowmmiw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798707858;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Report-Abuse:Feedback-ID:X-smtpcorp-track:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=NLIlPJZ18UOLx++lBHCx9XKgQ+U/a6VLEeblv1b5S+s=;
	b=s21QN0lRuRMhD25nE6cu3xKQ//7/SdtidTxCHQ9yP1x9dOtLtSCCU7qlGrsMdHqOKCME
	 7N7/8WZNhdAVLGK7VMdr9zW92u7p9XUrvrraQTjxNp5O8mjXtV+pUN3GIeaf9BxVsjE6T
	 lkKvZgsEk/cCZx1qz3EXpKVq0J/ZufaS3w/poB/e2kdp50TTr/HEdZeJsfU1Fhz5FK7te
	 HnA947qsstWia35C8z6+fzixGactWh+oyBBNsybqjF8SH6X9mxkI2dLbY2v6agHdRyoti
	 2ms2sbDhgYx9VbY0QW0lm0OFE9NBX6VfrA3C/bMP4DCN4K3Y79ELvmeo+24tlKgrblQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=vominov.com;
	dkim=pass header.d=vominov.com header.i=@vominov.com header.a=rsa-sha256 header.s=s1447476 header.b=TmKzb7Rb;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798707858;
	bh=NLIlPJZ18UOLx++lBHCx9XKgQ+U/a6VLEeblv1b5S+s=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Ya8eM5iNwspAJnm2cnUMUN73XH/Nup3sM2CFP84QRTkHOMzox47W1jreavbCAhIlQ
	 5UJAD9LI3U8Me7oj0i0bpnBxFRDWLaXvrM/oWX/qhkKSwYQNxqRXa3Hexx/Ji3aQQO
	 nC3WnKjyB3I5WwdKecM9oAa6h3J30gqvkG1WFLmLbvmxxzglflkVY/6nJMD5zslCCj
	 8KMHtBnp3a7iJpU1pF42FqDi/pbGtSyzSZcGlO0ydsCrfArJWGXcf2uihzQSAkJxzY
	 Y7z3c41UPMP7J+OMlcA3xdD03RXnX4HBl/Qhx9k2qbstIlvAK+5t0P3IdBG2Yl/eng
	 NV+BPlxy/CN6Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 122D860708;
	Thu, 31 Dec 2026 09:04:18 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4773E3F3
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 09:04:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2CEF660708
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 09:04:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6yWasLMIyPYg for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 09:04:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 6BC89606EC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=170.10.71.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.71.151;
 helo=a5i151.smtp2go.com;
 envelope-from=bounce.xxirzq4gm1cnge4=7l9q6zn3b2p0=g18le86ugjb7fw@em1447476.vominov.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=vominov.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=vominov.com header.i=@vominov.com header.a=rsa-sha256
 header.s=s1447476 header.b=TmKzb7Rb
Received: from a5i151.smtp2go.com (a5i151.smtp2go.com [170.10.71.151])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6BC89606EC
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 09:04:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vominov.com;
 i=@vominov.com; q=dns/txt; s=s1447476; t=1798707854; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=NLIlPJZ18UOLx++lBHCx9XKgQ+U/a6VLEeblv1b5S+s=;
 b=TmKzb7Rbf89xPwOHrV2J8lsDiHNkYtSg6QSA+nRPr//3uEffVyR95UbKt+KKr+I7keiW3
 wahzFiD+lgu3vS4JnflvurAXyosphJYt1dNfipakfLGI3YKnG1M5TASm8+mRgtJdhE742Wy
 CtRLmnnkTZ36mvAmnPdcdPPL3BPiSn5nN0I9bIKSlx8ujOachc0O3nKWn58MHWQ6JsImIO0
 YtsOcqzHoo0QUqhTVoUbRzZVKr9I8WY5fFVsK8Rpm69+C9zXdl+XXWFvKQc2Qb55kzATnqn
 mnoiyA3RvS8VLybHBZh2LzKa6o3v22DJgNtovUEtnjSjE73WI2pH8R56VERA==
Received: from [10.145.253.50] (helo=[10.157.238.111])
 by smtpcorp.com with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
 (Exim 4.100.3) (envelope-from <anshul@vominov.com>)
 id 1xjC4t-4o5NDgrt2rJ-kOov; Thu, 31 Dec 2026 09:04:07 +0000
From: Anshul Dalal <anshul@vominov.com>
Date: Thu, 31 Dec 2026 14:33:59 +0530
Subject: [PATCH] arch: sandbox: guard _GNU_SOURCE with ifdef
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-gnu_source_fix-v1-1-3a3b580b11fe@vominov.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI2ND3fS80vji/NKi5NT4tMwK3dQkAwvDRBPTJHMTAyWgpoKiVKAw2MD
 oWAi/uDQpKzW5BGSKUm0tAF7H1+RyAAAA
X-Change-ID: 20261231-gnu_source_fix-eb081a45b740
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Jerome Forissier <jerome.forissier@arm.com>, 
 Anshul Dalal <anshul@vominov.com>
X-Mailer: b4 0.15.2
X-Report-Abuse: Please forward a copy of this message, including all headers,
 to <abuse-report@smtp2go.com>
Feedback-ID: 1447476m:1447476aU70_kv:1447476sOzmuIc4e-
X-smtpcorp-track: UbtyApTvMq9G.zm2gStttGldd.QPB1XQodbgd
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FROM_FMBLA_NEWDOM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When building sandbox, gcc throws a macro redefined warning. This patch
fixes the issue by adding a #ifdef check.

Signed-off-by: Anshul Dalal <anshul@vominov.com>
---
 arch/sandbox/cpu/eth-raw-os.c | 2 ++
 arch/sandbox/cpu/os.c         | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/arch/sandbox/cpu/eth-raw-os.c b/arch/sandbox/cpu/eth-raw-os.c
index 52f8fb559b6..2e609f14094 100644
--- a/arch/sandbox/cpu/eth-raw-os.c
+++ b/arch/sandbox/cpu/eth-raw-os.c
@@ -4,7 +4,9 @@
  * Copyright (c) 2015-2018 Joe Hershberger <joe.hershberger@ni.com>
  */
 
+#ifndef _GNU_SOURCE
 #define _GNU_SOURCE
+#endif
 
 #include <asm/eth-raw-os.h>
 #include <errno.h>
diff --git a/arch/sandbox/cpu/os.c b/arch/sandbox/cpu/os.c
index e48eb23cdc0..cb995abe956 100644
--- a/arch/sandbox/cpu/os.c
+++ b/arch/sandbox/cpu/os.c
@@ -3,7 +3,9 @@
  * Copyright (c) 2011 The Chromium OS Authors.
  */
 
+#ifndef _GNU_SOURCE
 #define _GNU_SOURCE
+#endif
 
 #include <dirent.h>
 #include <errno.h>

---
base-commit: 4e1287c78c94482dd492405e7cce71df8aeeafde
change-id: 20261231-gnu_source_fix-eb081a45b740

Best regards,
--  
Regards,

Anshul Dalal
Vominov Systems

