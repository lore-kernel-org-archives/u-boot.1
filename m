Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ED33606A332
	for <u-boot@archiver.kernel.org>; Sun, 20 Dec 2026 16:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=aWmltxl6;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=U7/idnLX
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 18B2660638;
	Sun, 20 Dec 2026 16:50:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kUtC7tAlr9TA; Sun, 20 Dec 2026 16:50:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4A10A6063F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797785406;
	b=GBenoge+7a7TxZJ9EakKTAd1w0yfFmIsYnn34VEIBddh+4pkaSZAxu3o8r5SfCBQ0yzu
	 Pi40wCJNAjqNT2dfEAEvGY8UdHTISI3e4JxX9miDVx8STQuTrmyRuFtTIGLSDSP2SYZsA
	 TIMVlPkzjxFT9ukufzpggaRDzDQg3BBYrBQ/iWQ1uva0BhKQtRJ/Ua+5GggIrDELHBbRB
	 xK5bwD+hduXKBprcjNPUHHxEhD1RXvnbw+pwCZcUtJM5vfhvCCAHKuOcP3lCJ4sQJRY8H
	 pQt0YaQVkhD1bPzDZIpQ35Mxh/bsHkwMQmbw6JE5Ge5EF7kNJXSTfo9ZFFr1/XxJ6zA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797785406;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=MeTQGPPu7db9/kk3EHlU5FGBzKqrIxbUmIgPgCkitgA=;
	b=or1i7hJa7fW4cNGd4koINwu5WZGorxvp79L3716bOulErbjobfgBPEkAVtV6IJGsG0Fc
	 vr2NMsMo4w3RadieSSWEiKdNv+1GPeXG2GpYWy72evC6Fx6+9KUgXb8yYNTS9ERd/3wtE
	 qaIEbKCGAquKEDaDOUA8tdQh2NFLul0pkxk07kN+dLhwNRd36+cfTlt1VPM+tGYZQI0cW
	 pCePLyBnd9+0fPGTIFv+Ik7ST2l2v1zOQYmSLM8NXEBq9n7BcFYVST1vq7Th3MCd48bTS
	 kmmiHVD6NZlcYBPSpiYuFC9W+qfHyo2J6e5CWplU4ALpJLn3o4ouwMtb3uokrX6dPVA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797785406;
	bh=MeTQGPPu7db9/kk3EHlU5FGBzKqrIxbUmIgPgCkitgA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=aWmltxl6aKNfbdm+DdUd8qOSBqVyLgzcVhpbiYHc8gPmPzCaUbTgZmdcGmKBSzoWg
	 Z37Fx5qW8/Q+V+Hfu4TVcYD/QhR5I1LFufRhTnO3ndAe30SAK/Xjh3wCEIon1JZv7o
	 yUbPC+uNSD/Hb0cBl1eiJOjTS+ywULQpEMiBizDOchB1Nrgo3QycHCejC0+ILYkEGP
	 SzrltVz3KE9QIrcIIjk7oSHrjpj7o46F/wKZIelk95EDhhL3JETF+OJ0OX/9sw4NGG
	 pQVskLwiIPjV6FEZWuP0Imm2wcybMT5ojOU2ntOxG9LBMNgxo0QDMlBNQWZUE49Wh4
	 cofE/GgYaICzw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4A10A6063F;
	Sun, 20 Dec 2026 16:50:06 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7FEB96C
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 00:25:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7239540B22
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 00:25:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cn7yrWaveJ4b for <u-boot@lists.u-boot-project.org>;
 Sun, 20 Dec 2026 00:25:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org ECD5040B1B
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.123
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.123;
 helo=smtp-relay-internal-1.canonical.com;
 envelope-from=aristo.chen@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=U7/idnLX
Received: from smtp-relay-internal-1.canonical.com
 (smtp-relay-internal-1.canonical.com [185.125.188.123])
 by smtp4.osuosl.org (Postfix) with ESMTPS id ECD5040B1B
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 00:25:12 +0000 (UTC)
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com
 [209.85.214.199])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 14E823F4D6
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 00:25:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1797726310;
 bh=MeTQGPPu7db9/kk3EHlU5FGBzKqrIxbUmIgPgCkitgA=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
 MIME-Version;
 b=U7/idnLXhq3PBmsBleHfDkmgiSGjpnSMRfx3i4qyRM8894RNMncj9nG+hs9I1NReE
 nq76rUlE2NT0b/l6VqsEPNeOX6MqwjAVZj7mowaf/x+L2cu6sELyT+GDfPZtm9Vsz7
 dcsKqceiv8/JvXSsXDp/Z46SHzYwps++3V3Mq+6EbtHqvLLDJThwhbbKzgqYAa2R2S
 TEQ/6Iruc5VoQp/X81kOyF7CICRIH2hgvnkBlWpi7w7FDc/yBiv0ye7rHATBpgXVKj
 eJC25UdVv/2Tsb0/keebAAlVbZcZROrqqjVRaxbqj54yuSwMLI8xr4EzoxbniAmbUL
 0ZIQelNwdyWtbl4gV0blO7GuIcsEUX9VRJc3y6X/s481uWQxkppyOI+hIXhQlb9sLk
 HJjaP6e6tMt9CdB3l5SG+oQKSI1YKOC8swonxJ3YwOwbKh+uRKtC70SDk/L1HJ+1qw
 O2zwkdShnVWXZNrDN/jx1mh8geQ97eVuU3mn7CxOtzKlskYfW6dVmMBwI64WGeDSe1
 nTUoyScL9m53XZLXzQFYp0TuHtofcmwIjCY05QkurS7ArCM920JroervyY6zWu7dzt
 XioLcmOXkGNKMhnl+kffSWAqdzcaXGWBLB8bf45G1qDOWcQvCIot1iV4c/jsBESAZi
 m4Z6BCAoDsuBTSVtG5hfC4bE=
Received: by mail-pl1-f199.google.com with SMTP id
 d9443c01a7336-2f52b177bb7so45054895ad.3
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 16:25:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797726308; x=1798331108;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=MeTQGPPu7db9/kk3EHlU5FGBzKqrIxbUmIgPgCkitgA=;
 b=WPXkK8pGAb+61FWcZVB+9Cc2nL8Gc52ii5dkxsB4hnnNFD5Qq/l0DFzsBtCGKyg/ka
 WhrbhtHeHi/qmYRC3kKyO+XBEeLgZFJ2bJ7pRv7HOr9YwMdH63owv25I89JvZV1/nZOp
 4Sm2Kc25Q7xw2f5Uv/+T2PCOtyIwjlhdxqFeXioUKHWrvG+JP6tjW1M9Yl76oCwaNSrn
 hYTYuzB3Vl9yiu5ObjujqzDG1uOxNBoVAJEgjPB3GL3tt9DVHIDSHdu63MCPmI2LyQjM
 n4g+YP8A9d9+exUIzfrsXBpizbzrDOQsEa7a3PoG7HBJr1UcbrYGsTmRa4sHmnziwkL+
 4Ahg==
X-Gm-Message-State: AB4q+uFwYpxhtk+YH7gOhnyU/mCPv+cICH/yPl2pFxRN44LBGMLSgkzU
 FY00KZvwYKul1J5kSglEHXgwjNZuJjp32qK8bAcD4bQWw0nsEyIY/CfYTmLcgYiJ899nxQzxg8P
 og7jTZJ82SPrbDH0I72PbKozbLomtzfJeYNU4HuZywAvuhDafiUO8cir1g7Y7415Oel2EyM1YFP
 Z0byfFT5lFUlpIL3er9A==
X-Gm-Gg: AZFdTZdEgma5etrUFE2bEUl8WR34XI0FyBIkD9b6B2LmGcCRn40FC2dr4zW5EIlnfva
 DJVRU+A9NCGtc1CS6ei3kN6Lj60FrU2rx7SUAfOxQHNYEFM5P2iW36phkMvFLUedItZL67JXUnZ
 L3o2clWlH2/TqOZ6C7nWzBIZRI+d/OPmhKo9MD62gn6Q55FVkVHVQ0QdnGXyrC1fg7ERRsoGPiw
 YYyuf0S1VikR7sU26ciJzU7WW9FmLbx596lLPY8PfRVzuC1Wa6p6u2qT7mVsT/vOmmiGLI+viI7
 kTeutYwDneTDZBEDzDSQcUx11R+JLZj8qVze+KrunJqWJ1mDH8YjRlbT7Jh3npNQdsFahnDgabf
 r0vSss2obyGOHou1FzIN64+eXb7qmZA8UlO0Baa7OA7gJ52oxcECw8MlhSm0ZNPugExXpCNbST8
 xAqPMxoe6K66GyRJg1SsfGLTM0X4L/eERBoosi+9Zys2QRRFL+ind5fv9AtEH3Cw09b/HGIXxK
X-Received: by 2002:a17:903:3850:b0:2f5:2098:999c with SMTP id
 d9443c01a7336-2f58cfcc027mr25234635ad.10.1797726308365; 
 Sat, 19 Dec 2026 16:25:08 -0800 (PST)
X-Received: by 2002:a17:903:3850:b0:2f5:2098:999c with SMTP id
 d9443c01a7336-2f58cfcc027mr25234485ad.10.1797726307968; 
 Sat, 19 Dec 2026 16:25:07 -0800 (PST)
Received: from noble-uboot.lxd
 (2001-b011-3808-d077-d008-542f-2e85-3fd8.dynamic-ip6.hinet.net.
 [2001:b011:3808:d077:d008:542f:2e85:3fd8])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24628eef4sm2030303b3a.46.2026.12.19.16.25.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 16:25:07 -0800 (PST)
From: Aristo Chen <aristo.chen@canonical.com>
To: u-boot@lists.u-boot-project.org
Cc: Rasmus Villemoes <ravi@prevas.dk>, Tom Rini <trini@konsulko.com>,
 Aristo Chen <aristo.chen@canonical.com>
Subject: [PATCH v2 1/5] slre: check that the code fits before moving it
Date: Sun, 20 Dec 2026 00:13:06 +0000
Message-ID: <20261220001359.3326-2-aristo.chen@canonical.com>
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
v2: no change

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

