Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA6B0606A32D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 13:39:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=IXZ7clDR;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=LPyAhQwC
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 55D7880EBA;
	Mon, 14 Dec 2026 13:39:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a10E5jdIQDkM; Mon, 14 Dec 2026 13:39:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7A4D880EA0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797255559;
	b=HmHD41BGJrSfMIMP1JQRwpk4SeTn02SF4Tm7E4htNq8otqO/LKVX3JlTbQwlIJmAPUo2
	 Jysalpue3twCWOOl5NtcWyDabPUgKnUu1o80kssSWYiciw5j5l/fNiPHCRhwAETaQ3ame
	 J+EhwdlHQ293kdLDjfPvsjULHGqZbk6YdtBrWAhmzrgiESFMqgc5zv0ftzZYQ34zRxyhJ
	 b+eJJJGj5uSSmd4EBhIqLGvQlgM/41xNQSaBYjUGAFM8QLb/6doRbzlpD2sXvvhomiFSx
	 pIbdD7j45bu2v1XWSRsK2MUaO7XwmSPE/Oo1wIPbST9ZfcbDEg0z03OIgoclqeylYTg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797255559;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=05NdPLGi4peO3lRTlN4AhU7FqBESiIJhP/j9JC62bQI=;
	b=R/zQYOOSpiLXp0HKFdS0aJhjK09UYKFAmZ86SRougpHhBmapXp4s/0DUyx4bo0A/9UIR
	 Swg4ZhcvS+uZGVMb7mCiKGjrCMBhmwNvwX3rcGi0hvhTXd6A4Vh9F4eshtg+8fNH9nJe4
	 V8Jf0CyAQn3oZ10ZoOu6dqtcDLptk8IljcOhvbq/kdDoMSHryb9xfvzoe9YFVGaurZLmj
	 1jqe/UhIvP8MIqDU/yTEhVywtsMp0/FHA6I5VidX7UxX1EpD6j7MTDfhmlXDDGcbf2j+/
	 Yip4PWbdswkp2lLVE96mlecV2Y7f/XbsBEwPxIvCT4cCYE3qbWylpfJxmzryN6xi9Ng==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797255559;
	bh=05NdPLGi4peO3lRTlN4AhU7FqBESiIJhP/j9JC62bQI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IXZ7clDRWN4SczxDpN/SNnwbTJq5UB59xPIrFNXt/iqNklkVH6jGM04mHB4Daz8+s
	 2/jHyqPdvavlzJUMntz/ga2kobz1M2u7DQOFOm/jQWB9sCLKCJqIM0cxckLbbW2PRb
	 lYCdFWrSiM4xuRkVJypA+nY8NGDn99pHGJMOEy+CF3EyfeXeO4+LNEylFPdkr2rHLu
	 Zicq293eq6cQ2NjwXQ9l30smoEOwtcBX62daE6RZhe8Y0ZPFOY3VftqOVjDEHPCFT4
	 BIgd0ubHg1RuqsJ2GuAqBZZBe+xqBIsHjFLTkht4Or/Y7X/Nm+UXf1xGZWPKA3q/Qn
	 5cZwbNj3xjbRQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7A4D880EA0;
	Mon, 14 Dec 2026 13:39:19 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 752F1372
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:07:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 733D7606E0
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:07:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 32tygIjsp_BV for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 11:07:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 91112606E7
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.122
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.122;
 helo=smtp-relay-internal-0.canonical.com;
 envelope-from=aristo.chen@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=LPyAhQwC
Received: from smtp-relay-internal-0.canonical.com
 (smtp-relay-internal-0.canonical.com [185.125.188.122])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 91112606E7
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:07:10 +0000 (UTC)
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id BE2D73F2C5
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:07:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1797246428;
 bh=05NdPLGi4peO3lRTlN4AhU7FqBESiIJhP/j9JC62bQI=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
 MIME-Version;
 b=LPyAhQwCUTJlG9tTiqZ6xLYcrFKY7SYMdvlfkckwv3kB4mNoDHuTPust8jiJP2JQL
 LikJX43JJ/D2Wq9yqeCZiYmXGQ5DebS0ntEL/faiZkxBKq0dKmT5/dd81ElAlc8SPx
 +NdLjW3rTVr5BoZliAPfamFSFONw3pB4eqoI3mgST9M6vCRK1UUJaZzajEQnI+6DfS
 qOl7Hy6h7YGlFTmyHAIz0tXGMW8yzO4FM+Eu6IdQgF5pv+QPRocPeOYDWRyv2N5Txw
 8/dENmDIbZr0pm+2xdBRzlRTyUwRvHACpKyrO3AGCnL5j4OfBeTsw8GTn1YBqSPLGv
 yLHQrIgNlCjkbhYvXSQKOKU4UwT/Wm1wk/pPqV/JaQRsDUu5Kke9wvyjySDshXiOtC
 o+9458I/lW6SFYgVbFy/T0+8vLrN4f054j9IPx4Y9v489NJEGmDTzGh5AZcMwWTBJZ
 dfkPYlUKmwRxqjfoyWPpEUM1A/YItWpyXau2bohXSO9GPTaphfyN1CpdwMyDbftWKl
 YDzt01QAhAyuTLL+aywAoedx4/f48PsqSt67vy9ouc/kXYej6uDahdxVma++RzESOY
 ZNyEDBvPSbvTvumf4s4667P5BR+P3oz3usW/LX0kdu09j24Jnvoo3z2qZHTabxuFp6
 fsN6PFVLuLVpqm75QvrMuA3Y=
Received: by mail-pl1-f197.google.com with SMTP id
 d9443c01a7336-2f05b674e3eso31186835ad.0
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 03:07:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797246427; x=1797851227;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=05NdPLGi4peO3lRTlN4AhU7FqBESiIJhP/j9JC62bQI=;
 b=BkGdwaXBvYEg3FewWfOe3/Ego9gAJxkdSi6MpSVXu1/iKSw4gFo46Hzf+rpRs8XccW
 ldDm8nSo/FqPfbh/4xPTYhejS18fScNZ1s2J970l5Nn5iD8yiocijoO+Gw4wLCWq6WTo
 9rRQo3PYbAQ1Br83rJ1u8sQBZpkB1KaCtqyCPoecOMb2kRoHe+0MbX+9qDZY7+W8gOWw
 8XE1+kdpfmZAAXRpa+8/khOJch9eSiPxtfo200BijgCXyXLqyFdIhtxVeCDEXWn8WpV/
 l1dbXERWtvBCLCpGaqSZKnryTNIzfasBov+vaZZsClM8uruQIqHupp6YnKcPeR4yYkJE
 3WzQ==
X-Gm-Message-State: AB4q+uFiNoNFy5LKiq6CkHvwbl71yrhTiAISuszc9zHT2IMeqjFXJ+ya
 gTKgsgw91DrSDRdc4IPAOJQ3OHTklwbOG5ugI7jucQJi3N2xew2mNuqerPzF1PDpnb1p8bnuw7G
 ftTdfvNNnRIdfGm5E2ABjKfHxIoctTYkCgWjecpKlshTdsepG5hbtszQWH2dyqKwxIDzHiLGkPn
 WdJ7TezhPKTQZYLfYZ1A==
X-Gm-Gg: AZFdTZcuOxV83DzHmJ4q3MKRDUzheSWhwd57ncRR7Tcx/mQbnBHoWFGsXyKhnkZB8Nk
 W1ttnGtDSka/ywxZHZh47M5dJ8lXXBucGPWMP8X4BXuEs0coLc6339zWXJbYtUWZOkD7fP87wxk
 jQaNAm1AxF+e460qdOGkzmDGFAO1aeAptWtbOHMH74Hwss6Jlw8pnBfRM6XKdk+tP6/FIhx64BC
 XpgIptFhtWaPcQbj0e4LZtgsWHIqcp9INo97b1qKiK2OL9grW0JY2n/GGKWUMDyUSePqAopXIhw
 L597bIKdetUMn6u3vTt11XxWN5bpmhvoZTmWZkUaDQG6dj42AbYB/Td4HhI/tB2FiYmlGzyp+/9
 O1cxeMBzO0dpjhnhCrGkKGgvvS6Br40YU1P3o7yQ3FNU1vlPej7+5RYFP6FJx3R9Sj1S+OQrw+o
 M5EaZxr7A2b3hE4oR+J2Pqq0ciClnxDF294lZg7NrYPmCsa5gTqTaXZ5O+M+PQzg==
X-Received: by 2002:a17:903:2351:b0:2ef:ced4:35e8 with SMTP id
 d9443c01a7336-2f49f5d7785mr50834475ad.52.1797246427052; 
 Mon, 14 Dec 2026 03:07:07 -0800 (PST)
X-Received: by 2002:a17:903:2351:b0:2ef:ced4:35e8 with SMTP id
 d9443c01a7336-2f49f5d7785mr50834225ad.52.1797246426711; 
 Mon, 14 Dec 2026 03:07:06 -0800 (PST)
Received: from noble-uboot.lxd
 (2001-b011-3808-be6e-17b5-cbb3-cd12-603c.dynamic-ip6.hinet.net.
 [2001:b011:3808:be6e:17b5:cbb3:cd12:603c])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f4b30b328fsm39323725ad.32.2026.12.14.03.07.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 03:07:05 -0800 (PST)
From: Aristo Chen <aristo.chen@canonical.com>
To: u-boot@lists.u-boot-project.org
Cc: Rasmus Villemoes <ravi@prevas.dk>, Tom Rini <trini@konsulko.com>,
 Aristo Chen <aristo.chen@canonical.com>
Subject: [PATCH v1 2/3] slre: look at the previous op only if it is all there
Date: Sun, 13 Dec 2026 12:31:13 +0000
Message-ID: <20261214105815.720604-3-aristo.chen@canonical.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214105815.720604-1-aristo.chen@canonical.com>
References: <20261214105815.720604-1-aristo.chen@canonical.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 13:39:14 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DATE_IN_PAST_12_24,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a quantifier follows a literal of more than one character,
quantifier() takes the last character off that literal and gives it an
op of its own, so that the quantifier applies to that character alone.
To find out, it reads the op in front of the quantifier and the second
of its operands, without checking that all three bytes were stored.

They were not if code[] filled up while the literal was emitted. The op
then starts at index 254 or 255, or was not stored at all, and
quantifier() reads up to three bytes past the end of code[]. These are
the first bytes of data[], and it decrements one of them if they look
like a literal of more than one character. For example, after 252 dots
and "x*" have been rejected as too long, data[0] holds 'w' and not the
'x' that was stored there.

They were not stored either if nothing precedes the quantifier, at the
start of a regex or of a group. What quantifier() reads is then past
the end of the code: bytes of code[] that slre_compile() has not
written, so that the result depends on what the struct held before the
call, or, with code[] full, again bytes past its end.

Look at the op only if all of it lies within the code.

Fixes: a5ecbe62c25c ("Add SLRE - Super Light Regular Expression library")
Signed-off-by: Aristo Chen <aristo.chen@canonical.com>
---
 lib/slre.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/slre.c b/lib/slre.c
index 5b07c476d0b..d0bc0560fc0 100644
--- a/lib/slre.c
+++ b/lib/slre.c
@@ -304,7 +304,8 @@ relocate(struct slre *r, int begin, int shift)
 static void
 quantifier(struct slre *r, int prev, int op)
 {
-	if (r->code[prev] == EXACT && r->code[prev + 2] > 1) {
+	if (prev + 2 < r->code_size &&
+	    r->code[prev] == EXACT && r->code[prev + 2] > 1) {
 		r->code[prev + 2]--;
 		emit(r, EXACT);
 		emit(r, r->code[prev + 1] + r->code[prev + 2]);
-- 
2.43.0

