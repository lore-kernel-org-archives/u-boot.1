Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 209A4606A325
	for <u-boot@archiver.kernel.org>; Sun, 20 Dec 2026 16:50:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=W7U4++04;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=d6jF+j05
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E1EFE606CE;
	Sun, 20 Dec 2026 16:50:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VXSGmRwOCz2m; Sun, 20 Dec 2026 16:50:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7035C606A6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797785414;
	b=dumM+3G+db8G7UFCdd3JKk52r0ho0Wj7wmoCefdgm3BA9HTTygfAfDbvc+f59aE/6HBM
	 0kzIy06ekl2TQaOfw7Mi+XmDkBHhl8tKq2z1rNuqZ44oB+2zNQ7+7pMxbDpA6OrzxOWq5
	 7YRQNMxR5SedxhIwMCWfXd1D6BRwsy86t9P6CFbj2fdgFhl6X2tsspmuxHvOXL4dmIzQk
	 GSN1vmgW6p26juRves68X785HnsyTLyLCMDYR/zRnz8cdlNzGDJ4RX9AdbuhURNjTdQRL
	 +EJO94KNNQe4R/upz0WiSzdqu2+D5J7R/lW4wKvtiwp3wVUXxbrt2Ul7lD1vjW5qZBg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797785414;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=WsArWC+z+p13eNRaHu+qGT12XTneHQNKlKOUDl+sctg=;
	b=MFZFfafbvggIcG8oUK95Wc8NVeHNh9Znba/jQD3cYhfQI6emp/7WD9d6pgR7w+bVagNs
	 pCJvrObBOCUE+FYgFrl704ROvXtZjsaxKhnBLj2LVx/nnBITqm2OI52PTIVksGJqNRcPz
	 ypJSZzIasw3OOk4Wq/r0/ghdfz1SAL5M1XKvMYEotr5hxnj2nIUtESrwslwu9O36l5OTS
	 p6+buCmn+1Zo85nRghpPZOP6JqGd+eiasYWNSI25QoFYfLzz5HpgwZDR8AbkM6wONg2ND
	 aFpvdETt9RXAzxTW9W9FxG0uLO6SPctUC3pYzzyIcFhk4VL2pHFXP/d0a5DheX8ow3g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797785414;
	bh=WsArWC+z+p13eNRaHu+qGT12XTneHQNKlKOUDl+sctg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=W7U4++04l26IOeOjRz/PVLqH33Js2VxoKyWq//vMexjj5clJEfMIWR+F0Tqakoaja
	 ChxA9dKSKKUxTXJdQu5NBtqLvm5qvcHU8mms0cb9AkU4l1L3RAbEQA8OwG5IbXAtMe
	 Os2xPeYo1uJiWUc/X3MTmCgKecZFbjSf94kRN74IsDZyY1Sq9F0LhDWYiM/euMsJ47
	 Y+x38Q9OQj+mjv2ZKyfuTD6FfqxrzWxzUdJCl3doBQqVwP/Y9WdfM1RDhDwg6q8otn
	 /pCxCRx4GHUI0RbxlZrDt540LjRz/F8KexMKKJQyGVhmfE99w4mowwyMu96LQLj5Ad
	 Ofx1obUivunXw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7035C606A6;
	Sun, 20 Dec 2026 16:50:14 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id E48BCE4E
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 00:25:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C9A1340B22
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 00:25:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8g5tGOgCP3Ox for <u-boot@lists.u-boot-project.org>;
 Sun, 20 Dec 2026 00:25:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0A0CD40B1B
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.123
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.123;
 helo=smtp-relay-internal-1.canonical.com;
 envelope-from=aristo.chen@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=d6jF+j05
Received: from smtp-relay-internal-1.canonical.com
 (smtp-relay-internal-1.canonical.com [185.125.188.123])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0A0CD40B1B
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 00:25:19 +0000 (UTC)
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com
 [209.85.210.197])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 3243B3F2A8
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 00:25:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1797726318;
 bh=WsArWC+z+p13eNRaHu+qGT12XTneHQNKlKOUDl+sctg=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
 MIME-Version;
 b=d6jF+j05SZ+ZbAkut3g++01A55diav3zgFzNS3pMxFSGskB1CLo05yq8ETmWZ1l6H
 2d4e6UEBY+8+0cL2vi8NnP/ujZ69WXfpb81i/UoK8/Q8bM5l+tMuFLaQqVD0Jrfl5b
 5P6OYQMm57lxAwQR79FBSMRYlI058iB00Etvmn9KwSls2FWuHo7PKsaZMeZCz68KKY
 +Gf9mEU42p/qZrkJC7fJS4TdzB2sBUOGwOsPtc1kgkUgDUJCoZuG2uObwH2nhGexrw
 IE3mc2fbIFGNzhgMBRVLRAr9Lq8n76izM1C9wNxOwLYYfoyxd2N0vpDONxkfllKAAg
 H/Ql80hi5e8qTEY0rxHTLx6/aHrDqh2eDnUESLP9wDRsJSDGlyWGYFIMq8ecK7Iq3P
 YpQAnQocR/yQhsNY/1eGbFjDpliBtMfanIr+vch6sdTXUZ6LOl8fWvChgJmOk3NcHm
 tBYmq7DHakvt5Jd0jFsblInNDd925qzr7OGpG5hmPbGWFPwJSVw58w4C6tTtMYY26P
 JRfZUk+TdK+7lMNyWJ2MDJlHE2RPIaOBO4aMhVuBcguK0c6UP/UB02jMOwm6xA21o5
 14Z1dw84aljxCqBq0rQ5JRsFzVW1mgvcv7Qpzree3+RRfwTRPTf/eui+eSfg0sa6M2
 zj9bu/nBPOk94hnED0bj8o6s=
Received: by mail-pf1-f197.google.com with SMTP id
 d2e1a72fcca58-8e1b177df04so2292655b3a.0
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 16:25:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797726317; x=1798331117;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=WsArWC+z+p13eNRaHu+qGT12XTneHQNKlKOUDl+sctg=;
 b=Stq5cvR5jxAvhUJo8EMNShg+L+5kW+y4mTp7fwF/j7GsKAQKXIdKl10P4dcNSYRQQH
 WCwvRwMrkZqBf0+SU8k1Av8KA7p0QhGJyCQm1ggOaceqZURDADkFCvugST3XZZ1foSEq
 HOViz8SHzJShR3sctRIr2WkFz494R00p39qziokNLLzflNcnh/8SGvnO88qHjq3cCysH
 rFdZzbiD02wC9hBLcr5QCRRjkAPH1k1n1uTNS/UXlcDF7pff38+GDf2IkgTs0T/YV4j/
 jAQ25sKSjMKFNKFSDRNgHP1bORyVpqY9Or10YLEs0OFSQ0RzbA2lUfnhTGbqWzCl1XOL
 IylA==
X-Gm-Message-State: AB4q+uEIUYthsFmh9JTwQUhl2reiqtwiSKQf++xEUJTJNyhmKiSfPipj
 Q/B3+4MKJbehLWzvzE9jI214CuxVxLOz2JirhJs1Tt8tZhHdOpNou8xcIwgHKtBuqingR/GD1hc
 EoBu11ZY8rHIqkBUJ6MEgjM8aRlN7yB5jCCy+gA5dJjjP2IDzIMYmJgHGZZSEx3OgPRpXVor4w7
 X43wkTpB6gPhIuNjOEzA==
X-Gm-Gg: AZFdTZd/GBLBleMED5wcZaKRfF+zh+hCdR7sL/NqVwwVn5cwYquDWN6LZSxE1O0L7yZ
 fILKR4q3xRUui9Yv3PZJHakdJJwWyz1KDhzJ8cmTI75FyzEh6FkzSEPy6oChgfzuF9Pabi1uCg5
 DograRcUTYVF/z5rMqCDRf1cr6plg62Nq1/4e1Pk+NeHfmQZ+BCiv8jqk/QFjTGh4A21kZ9MeGZ
 n7/jhsNgEHzqiWFU2ssXPkynpystAMgzDVtKhl10iLGytgUWWQQgAB9Mx3LU8De4cj5FkOA8lOc
 Vdi4fFSEndBitb7/3gA7RNauW/F2IuN3Y2Zh+N6rAblfw+5rtFepbHs5jTtmpZGWJS4TF2druBf
 qDAuttmX4BeEply66wrPeaRQDbjV9fHv8iWEQTZNdAd3nucvwtxfn0ysKYVEsd0mkkE5gvxP2VV
 r0OWp/tjQlfzJidT62tiHG5tjkFHWqThj4T6D0nBKmeppAFvCiRQq+7OUxFOU2AMErtBGdEp/W
X-Received: by 2002:a05:6a00:400a:b0:8df:7343:746a with SMTP id
 d2e1a72fcca58-8f2460e7fbemr2258957b3a.13.1797726316672; 
 Sat, 19 Dec 2026 16:25:16 -0800 (PST)
X-Received: by 2002:a05:6a00:400a:b0:8df:7343:746a with SMTP id
 d2e1a72fcca58-8f2460e7fbemr2258945b3a.13.1797726316271; 
 Sat, 19 Dec 2026 16:25:16 -0800 (PST)
Received: from noble-uboot.lxd
 (2001-b011-3808-d077-d008-542f-2e85-3fd8.dynamic-ip6.hinet.net.
 [2001:b011:3808:d077:d008:542f:2e85:3fd8])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24628eef4sm2030303b3a.46.2026.12.19.16.25.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 16:25:15 -0800 (PST)
From: Aristo Chen <aristo.chen@canonical.com>
To: u-boot@lists.u-boot-project.org
Cc: Rasmus Villemoes <ravi@prevas.dk>, Tom Rini <trini@konsulko.com>,
 Aristo Chen <aristo.chen@canonical.com>
Subject: [PATCH v2 4/5] slre: stop compiling when compile() returns with an
 error
Date: Sun, 20 Dec 2026 00:13:09 +0000
Message-ID: <20261220001359.3326-5-aristo.chen@canonical.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220001359.3326-1-aristo.chen@canonical.com>
References: <20261214105815.720604-1-aristo.chen@canonical.com>
 <20261220001359.3326-1-aristo.chen@canonical.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 20 Dec 2026 16:49:59 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

slre_compile() calls compile() in a loop until the pointer into the
regex is at a NUL. Called from there, compile() returns when it reaches
a NUL, and also, with an error set, for a ')' that has no '(' and for a
'(' that is not closed. slre_compile() does not look at the error, and
calls compile() again if the pointer is not at a NUL.

For a ')' with no '(', compile() leaves the pointer at the ')', so the
next call finds it again and the loop never ends:

	=> setexpr foo sub 'a)' X abc

For a '(' that is not closed, compile() has stepped over the terminator
of the regex, so the loop goes on with the bytes that follow the regex
in memory. In 300 runs of

	=> setexpr foo sub '(a' X abc

on sandbox, 272 printed "No closing bracket", 22 printed
"No closing ']' bracket" and 6 had not returned after 8 seconds.

Return as soon as compile() has set an error. The first command then
prints "Unbalanced brackets" and the second "No closing bracket".

A regex that compiles gives the same result as before, and one that
does not is still refused. As the bytes that end the code are no longer
added after an error, a regex that has an error and fills code[] as
well keeps the message for that error, where it used to be reported as
too long.

compile() itself still reads past the terminator for a '(' that is not
closed inside another group, and for a regex that ends in a backslash,
for which it sets no error. That is not changed here.

Fixes: a5ecbe62c25c ("Add SLRE - Super Light Regular Expression library")
Suggested-by: Rasmus Villemoes <ravi@prevas.dk>
Signed-off-by: Aristo Chen <aristo.chen@canonical.com>
---
v2: new patch

 lib/slre.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/lib/slre.c b/lib/slre.c
index d0bc0560fc0..de640383f34 100644
--- a/lib/slre.c
+++ b/lib/slre.c
@@ -437,8 +437,11 @@ slre_compile(struct slre *r, const char *re)
 	emit(r, OPEN);	/* This will capture what matches full RE */
 	emit(r, 0);
 
-	while (*re != '\0')
+	while (*re != '\0') {
 		compile(r, &re);
+		if (r->err_str)
+			return 0;
+	}
 
 	if (r->code[2] == BRANCH)
 		fixup_branch(r, 4);
-- 
2.43.0

