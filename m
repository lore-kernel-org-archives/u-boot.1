Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC12606A33A
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 13:39:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KXX4gMOW;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=oiM3u+Hx
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E733F406F6;
	Mon, 14 Dec 2026 13:39:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ys63TzUxXbXK; Mon, 14 Dec 2026 13:39:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0D8C240608
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797255558;
	b=ke61nXVR6loGE4+yKgc4l8XAhIHLvQLlaZPG7NUPLpm4+pF99R6coarAfUswrTzlWHyY
	 cVzO+pZj5zYlrMH87/pHWPJqFWxAj6D9e8RHDxOJOEnqbGZ/oBTGvn7HCmS7e3wXBUzTf
	 d3BGddMp2r4ZSdfSxeyfuPN01qV8kuPBtiVflU1c1bCMjciS6/acxtNzO3wF2RlNeVelI
	 jdouJPKwhNEBXnw+ZLlX0Cftz+VkdXoYtuZ5NeIDPpcF80rt2+Zphq9ek4h0QtbrE0gbo
	 kvYEMHGl/v8xPh4/Nde7RnjL5VpCZW4CYUUJNpxV3tLAdT/uYci779mvjGjeN1U56MA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797255558;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=l63FMBG1ZK6GuVTN4TSVXTcJLK6cToQjPyT6eq5bB84=;
	b=V5vSUMsosHax9YhbQpW12VzYey5dglOb4q0755qrRPq+oQ9Q9BCxsMuxSqlPsqCOqXZR
	 qsrmvacYU2dPwX8s2Y2c7tecFTvUlhGTWcMvCeYPM9G7oV111wTL/G1ART37gIIveLjMi
	 TMvSr81sHkf1/Qbo6A92f86xfAhEnYXqyq/8sSEKYN/9MLqM5zPxJRjZTJqBsx/HPTuKQ
	 QDSTUGjEujJTfBiQJ/crZ+UUJ//xOSSOmhcshr+Yk+Wu7sCjIMiXtluzB+0psn1PqJPTS
	 pZOd3xu0V3J4nZPDu49dEduh75H2Ox5OGnzkgTeWkAW/w2jeAKplOL0Usc43rgjAqbA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797255558;
	bh=l63FMBG1ZK6GuVTN4TSVXTcJLK6cToQjPyT6eq5bB84=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KXX4gMOWYPBubN2vNvw3yVFIypU+2gYM/JrzZOJIUK/knXLQVBK/ZpZqF21UF+VT1
	 6ezs6nuFmi9ARE7v+Bg0hrOSY+StjzLrYN3Kmk1zVCfcmJ2pWl/OK35Ui0a+z4mHWh
	 FqtSUKCreSwejshqgEmGdDvjw69mAlxDy9kyvD3Vw++IGx8S3XOj3YBjUBi9F/kaAV
	 645Mx+MParPPfpwqdd5jKBa8xYO3JAZgTV+mWpL9hSkY46vxaiQP7ttnGnAGq3ZYXv
	 SDFQ56mwXpoO0FQqld5+v6/j+7AksJZrXXlU0xKuvdwUeNBPc+K3SlJ3Fd3lmjHA/o
	 31niAGAfnO3hQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0D8C240608;
	Mon, 14 Dec 2026 13:39:18 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 80D8A762
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:07:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 72B81606E0
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:07:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p0iYlCxB5G61 for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 11:07:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 58DA660649
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.123
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.123;
 helo=smtp-relay-internal-1.canonical.com;
 envelope-from=aristo.chen@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=oiM3u+Hx
Received: from smtp-relay-internal-1.canonical.com
 (smtp-relay-internal-1.canonical.com [185.125.188.123])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 58DA660649
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:07:07 +0000 (UTC)
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id BF1363F332
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:07:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1797246425;
 bh=l63FMBG1ZK6GuVTN4TSVXTcJLK6cToQjPyT6eq5bB84=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
 MIME-Version;
 b=oiM3u+Hx8yhED2rpxwHt5tItaxG0pZbtwFX6RejZLZPtT5i9dBOH8DpHkFL1O1zar
 KuG/UBvjpQqQ49OvcJ+1AYGWjJ2K6aZc5mUI1rsDBWznRrmkx8oDM0BMJFy/AqmNxF
 EOx/XIJdrrfj6ADeKS84kkqzrlmV27ovHri8ljVQqWeCUgCqGjOP/Uty39UZz6f7EQ
 sSSjzJCEDPSkJEbpBogvij7ahiBV/fTERiGX2MLAXRP2DhaDdvm9Lwjit5FyFwJ1/1
 WQPf8nYhz9htcruKNyp6Kn9uF7JFWJIV4tOnlCJO4UtJEt/uvPog5ttD8qS8Ixc3fX
 pbdaVlFm5//iSgjCOwyWDDJi+zjhxaFU3k4uJgtnAXGqZDvb0K/rNUX//F1w4mtxCF
 dwWTcYXeRqZ1NokgPJRW35qZCmU0vtGz4RtbOamxeroVzoVmUErrDS41o06iUNid5M
 oM1m0OMllPeh8WHFfwQY/K4py/fi3sZOkGnYzBY1gr6eMtuKh7xnMKudCMk44fKcA3
 MgxDiPoaPQg840xp2jD0+hCqce+TNTztxvpXqfrXi+W7uz6GIpGE4PkAn/LTIcfQ1G
 bSZDVunlOrY40AkR6H5HkQUbiyNe5+2r56dVL69kMOATh2iVXqdyX1zAmBGR2Oon0k
 Coh8Lk4MMKVL1fncahb3cS+A=
Received: by mail-pl1-f198.google.com with SMTP id
 d9443c01a7336-2f022026e60so30668675ad.0
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 03:07:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797246424; x=1797851224;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=l63FMBG1ZK6GuVTN4TSVXTcJLK6cToQjPyT6eq5bB84=;
 b=AiZbRgbZod5kPzQ7muoMg3GPbM8tAOY2bLmVax67wCiKiKfu4qlGp//ANpOjS9G05q
 hGmTywuL0M4Rr058P6VUzES3o1OQ6W+BbuPfocWnii55XjLI+rD1VD4dYEAcg2daJ5A8
 LjJowsjVseq/m3ClsrwsVqPecbXP9fAn3OvK35rJpNxo3ZE/lCikrwt2vjvkzA+5F7aL
 Hiz/AkodSQ4mHL1L63xkyRqVRnz0bY/+fp03wZVR08+ph866V49ojWP5uz2s9EFb05uy
 VNLrOQ0CENSIFGmwV/JSkYML16KLLZmfndIFyjZHkaM41YCNI9NlO1PoZvUB5T3XjhrA
 5Ccw==
X-Gm-Message-State: AB4q+uFDkoDXrTF6P53ia6e0nQuMhhgrHB39V/0DpGXMYLva/nQDt4s+
 ZCXkn4Nq/Fle5L72CEOIRGHFjSKMBLggPydLl+kKvLlTYQRVWErQX0Y0ZrsfuKsWOlQ/m9nOszC
 B9stwIqaayYWSG06mkjbPpVBrwBtP6YJqfx3Xoov5r5bxQ6/vE6p46co2iyndNkbRWdbWoaE69s
 PAuSJniwi2dtjnwKkDTg==
X-Gm-Gg: AZFdTZc326hXM7EdCAbPG2tQl8g/VHFk5Pf5jLMeaPcBhqpi6lNvU3ZNa/d/2nJqA/z
 5zipHC82HZFyB0r+m7JYQnf6bMZtXP8HqiWTvtSLnaFmNLdYvjEkJBvaqY3YSmdEMvRbLLFp3qN
 li62WzoJU30+cIe0zyUgXXBFpeDad33a8wWCAcDN9X2tMOuUc/tvYQUOVrvdu/BceqB1aIAcCgf
 jHFY/T+m88EwgYmo7GaN0ygSpmu+bk4SQrSD5K51uo2SqJ05vm8vvrG2FGcFY8IvTUWiiyyT+8k
 5YsWJFyYiQpl97lOcp432M+vZ4hRrLCTMqur1nOHKQVMnoemlSPBQPvr9pmdqWr3OLoH1z67fgK
 3tBuhlIs5vW7nGikaz1xVe3HM4sYSvYRIBsRhMzzPSgzEzsj6LZhrSW8k2B6RQA+0Cn8xEDt5tj
 6euAdprV4bMy52pxjbm3PHrttAm+3KzPj3VPZIPoULbP4m2k/GYV47p79kVrV/PQ==
X-Received: by 2002:a17:902:ebc2:b0:2f3:fd5a:8c8 with SMTP id
 d9443c01a7336-2f49acc6420mr39224605ad.26.1797246424001; 
 Mon, 14 Dec 2026 03:07:04 -0800 (PST)
X-Received: by 2002:a17:902:ebc2:b0:2f3:fd5a:8c8 with SMTP id
 d9443c01a7336-2f49acc6420mr39224465ad.26.1797246423631; 
 Mon, 14 Dec 2026 03:07:03 -0800 (PST)
Received: from noble-uboot.lxd
 (2001-b011-3808-be6e-17b5-cbb3-cd12-603c.dynamic-ip6.hinet.net.
 [2001:b011:3808:be6e:17b5:cbb3:cd12:603c])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f4b30b328fsm39323725ad.32.2026.12.14.03.07.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 03:07:03 -0800 (PST)
From: Aristo Chen <aristo.chen@canonical.com>
To: u-boot@lists.u-boot-project.org
Cc: Rasmus Villemoes <ravi@prevas.dk>, Tom Rini <trini@konsulko.com>,
 Aristo Chen <aristo.chen@canonical.com>
Subject: [PATCH v1 1/3] slre: check that the code fits before moving it
Date: Sun, 13 Dec 2026 12:31:12 +0000
Message-ID: <20261214105815.720604-2-aristo.chen@canonical.com>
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

relocate() makes room for a BRANCH or for a quantifier in front of code
that is already compiled, by moving that code up by three or two bytes.
It does not check that the moved code still fits in code[], and it adds
the shift to code_size even when emit() has just refused to add the END
because the array is full. Once a regex is too long, each further '|'
or quantifier therefore moves more bytes and moves them further: first
into data[], then over the other members of struct slre, code_size
among them, and then past the end of the struct, which every caller of
slre_compile() keeps on its stack.

For example, 254 dots fill code[], together with the two bytes that
slre_compile() starts with, and with 100 bars after them

	=> setexpr foo sub '<regex>' X abc

ends in a faulting read in memmove(), called from relocate(), on
sandbox built with CONFIG_ASAN=y and without this change. With 250 dots
and 200 stars the same build reports a write past the end of a variable
on the stack, again from the memmove() in relocate().

Report the regex as too long, with the message that emit() uses, when
the moved code would not fit, and do not move it. Tell the caller as
well, which puts its operator into the room that the move makes: with
no move, that operator would be written up to three bytes past the end
of code[] when the block starts at or near the end of the array.

This does not reject any regex that fits: when a move is refused, at
least 254 bytes of code[] are in use, counting the END that relocate()
adds first, and slre_compile() still has three to add. A move that fits
is done as before.

Fixes: a5ecbe62c25c ("Add SLRE - Super Light Regular Expression library")
Signed-off-by: Aristo Chen <aristo.chen@canonical.com>
---
 lib/slre.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/lib/slre.c b/lib/slre.c
index 117815a6d60..5b07c476d0b 100644
--- a/lib/slre.c
+++ b/lib/slre.c
@@ -287,12 +287,18 @@ anyof(struct slre *r, const char **re)
 	r->err_str = "No closing ']' bracket";
 }
 
-static void
+static int
 relocate(struct slre *r, int begin, int shift)
 {
 	emit(r, END);
+	if (r->code_size + shift > (int)sizeof(r->code)) {
+		r->err_str = "RE is too long (code overflow)";
+		return 0;
+	}
 	memmove(r->code + begin + shift, r->code + begin, r->code_size - begin);
 	r->code_size += shift;
+
+	return 1;
 }
 
 static void
@@ -305,7 +311,8 @@ quantifier(struct slre *r, int prev, int op)
 		emit(r, 1);
 		prev = r->code_size - 3;
 	}
-	relocate(r, prev, 2);
+	if (!relocate(r, prev, 2))
+		return;
 	r->code[prev] = op;
 	set_jump_offset(r, prev + 1, prev);
 }
@@ -405,7 +412,8 @@ compile(struct slre *r, const char **re)
 			break;
 		case '|':
 			fixup_branch(r, fixup);
-			relocate(r, branch_start, 3);
+			if (!relocate(r, branch_start, 3))
+				break;
 			r->code[branch_start] = BRANCH;
 			set_jump_offset(r, branch_start + 1, branch_start);
 			fixup = branch_start + 2;
-- 
2.43.0

