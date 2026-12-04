Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96B47606A32F
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 19:13:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rPRYoj/o;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=WhdtU1tT
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7089140ECB;
	Fri,  4 Dec 2026 19:13:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hCiFQHaSODWs; Fri,  4 Dec 2026 19:13:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AF7E940ECC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796411580;
	b=dsabt6SDjR7k203gQXqea0IDrk72s5nW0i3M/QIgAFyl1MgBdKwczunv7pVXoW2X+zwN
	 e2nfWD+poXBx9jKpE1sGr2ZOyJ/LW8VnPypOPX66Dp/fihodI+jXPm4CaHegL+KhebUoT
	 d+0+Kg9GsmBTVLLXcd58eRSBRvrywSQwx3YQ0Fb6XWhWRRGsHz9+TEWf7FYZ0hQKOFgkx
	 uKA1SVfCWQKFXNBfo1xN4DmSW/8AWdNqPKutAQMvSZvqoNlEH9p3+lG9/nYIUTJtOsnx+
	 nrkeDkofzjA/7sksjj37x39tJwIQ6dM8EiVzqYyBdV9+L0kPhvCSdQ1AVQ1XD12sQKg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796411580;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=QxCCDn/4jjsFEjraV6G4gBivIY6OexBbXQvH+LAfPl8=;
	b=VVJ0CnI/VXB/hTbFOGUxCgPYkWKXeqcl/CDfMkvOM78Rj3EPG6BDfWLLxAbT4HnqG6I/
	 gkvvc5tqCW+6EjTkK6Rhv+Lbmtbv2ajKmEEaarKHUTcD2pc/j3U8FSDvp+29LwteqgJJH
	 gNwWWLQq+cUWtLbjQwiC/MjcaJ0FRheT4iEZ8nPPcCmYQEMkEa7oXG6dJUOj87PDrxVgj
	 nC7DbjRsxoSqH29yiweFupyMJNGEs+0gSyK/bz6lnUkb7CNCseS4oHvdlHSxHTag5U/ja
	 odgvlWtc0l95COvIkRrqthr1f6LJYMmUOgEUATxcXxPMoVK+5sVWsKNLF69AKoafXfQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=0leil.net;
	dkim=pass header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=WhdtU1tT;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796411580;
	bh=QxCCDn/4jjsFEjraV6G4gBivIY6OexBbXQvH+LAfPl8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rPRYoj/o7i9g5ukbo+0K7qCMnJiJqqtlvGtkm/OOBfoMdIbQ+lhKJwK21HCwJnAOg
	 1oeow2ZUhTf/V7LmPgdDLB1OTIcsnJNsfag7WzjqIvnSLm1I1jxzFrFif2W61QY9nC
	 TnghyG9cdSnGKJKAmBIKOqMiT2aqUekTZ7vsR+JGmCQ0URTuqkhEJ+iiEEko6S40QX
	 mfNgDcQzD3bzGthc6INF/YO6glP1eIZmezV5RwViAYkhWjgyOMPlDl0GLVXGYFJJb3
	 O7yn/58VgzpFqlgt8MFubktYrd0ipTk7yhga8psWCDw17Cj63JBooxkglDYNKqrsdD
	 KjUnDU4PEB+aA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AF7E940ECC;
	Fri,  4 Dec 2026 19:13:00 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1AF2F158
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 19:12:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0172F40E9C
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 19:12:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PTO4LsunjMfW for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 19:12:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0564D40E99
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=45.157.188.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=45.157.188.15;
 helo=smtp-bc0f.mail.infomaniak.ch; envelope-from=foss+uboot@0leil.net;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256
 header.s=20231125 header.b=WhdtU1tT
Received: from smtp-bc0f.mail.infomaniak.ch (smtp-bc0f.mail.infomaniak.ch
 [45.157.188.15])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0564D40E99
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 19:12:51 +0000 (UTC)
Received: from smtp-4-0000.mail.infomaniak.ch (smtp-4-0000.mail.infomaniak.ch
 [10.7.10.107])
 by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jh1NK5gk7zY8j;
 Fri,  4 Dec 2026 20:12:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796411569;
 bh=QxCCDn/4jjsFEjraV6G4gBivIY6OexBbXQvH+LAfPl8=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=WhdtU1tTjB+65Afw7Nv8wCCJMbHLpBrGY9zmoYXGuI7hcx6wKM8uhS/PZ7gza2NHK
 NjnAq8Pa6FZpW6vlDIXK7NTNm9FkOQ+Glef690vIVsyq7yPzggY9h72ebE9ENAhPaO
 S0oxcoYOXYSpTGviHoKiD4mMyhRIag1eiylYJJIoXb/jhyxUMgorBNI2BSzzDNUrsB
 jmaBvBYaTHWlhjVAOBoYgNysZM/bxD1aQp5is0CyfAAL2HefDITRILdr6Kb/PKEpE3
 Hydt5R1VlQCkGDmmzNF/DsnKKKBXsgtl9xG9vFqVZfC1H08BccoUNbrkFNLuhGvKAJ
 ClVrASIT3Qm/Q==
Received: from unknown by smtp-4-0000.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jh1NJ5J90zs1G; Fri,  4 Dec 2026 20:12:48 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Fri, 04 Dec 2026 20:12:30 +0100
Subject: [PATCH 4/4] Gitlab CI: add test_kconfig_spl to the test allow-list
 for sandbox_spl
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-ci-skip-fewer-tests-v1-4-73888fc35b8d@cherry.de>
References: <20261204-ci-skip-fewer-tests-v1-0-73888fc35b8d@cherry.de>
In-Reply-To: <20261204-ci-skip-fewer-tests-v1-0-73888fc35b8d@cherry.de>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Yao Zi <me@ziyao.cc>, 
 Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>
X-Mailer: b4 0.17-dev
X-Infomaniak-Routing: alpha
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Quentin Schulz <quentin.schulz@cherry.de>

test_kconfig_spl requires the sandbox_spl board
(@pytest.mark.boardspec('sandbox_spl')), but this job currently only has
an allow-list of tests, which test_kconfig_spl isn't part of, so it
never gets tested.

Add test_kconfig_spl to the allow-list so it's tested in CI.

Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
---
 .gitlab-ci.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.gitlab-ci.yml b/.gitlab-ci.yml
index b78f7a9775ad..47bf1566857d 100644
--- a/.gitlab-ci.yml
+++ b/.gitlab-ci.yml
@@ -327,7 +327,7 @@ sandbox64_lwip test.py:
 sandbox_spl test.py:
   variables:
     TEST_PY_BD: "sandbox_spl"
-    TEST_PY_TEST_SPEC: "test_ofplatdata or test_handoff or test_spl"
+    TEST_PY_TEST_SPEC: "test_ofplatdata or test_handoff or test_spl or test_kconfig_spl"
   <<: *buildman_and_testpy_dfn
 
 sandbox_noinst_test.py:

-- 
2.56.1

