Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E0A9606A332
	for <u-boot@archiver.kernel.org>; Sun, 20 Dec 2026 16:50:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=H4Y3h0FE;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=IMtByF+E
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6CD0C6067A;
	Sun, 20 Dec 2026 16:50:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f5l3sKJNcaV9; Sun, 20 Dec 2026 16:50:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 21E146067F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797785408;
	b=n5fHgVhennpbVCJIZFmuBRR8dKNszBHLsIC9RuR4KNr7nXvZhbh6pvWEh2H0Oj+VRIdn
	 qvh7s/Xdbps6oBYDZ2HfeNepWeinIunqncKbdvARSkMZl73o0ZBscnub9BRKgLmM92JD1
	 +KVJ2HWlJyQWeKmknx4lw7uLSs1Yg1ENC9ZyXcsO5RWijCslmqdQiACF/EI+mG85be3bL
	 zUcL/acwNu/2SZV+Kad1rKqFi7MDEqw5X4lgo/g1/GGCVrTJU/YtNqcBB7Iu1jmxKlj6t
	 lDH+15qhjkkYkdYhynupDIp+rKsUeyskBtT+v8tl0YuROkK6Ma2X30rQ6CuiLittbcA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797785408;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=XHrq3+bdrlMKiMAaYaoqUnzUTLYfaWFarOP6t4ur+4c=;
	b=Y0nGalGeo5l6tuGMFVj96TR9p87aY1ZX5vY2d5prAKoVXYQlqXj/MZXJCQfq+wOh+S61
	 wh5JoKKdusyGHTxX4hZa/H1rkwWqxMxZBZY3bW6+q6Q/Q6SKqWlvdxWIvGFKjj1cO1qK0
	 pzUnnLlF6tKZcUL4g88ObojN56DeW6Jv+rshDVCE4UIj4fPdP8jRHz5g28D2hjRsKN4u1
	 uL6hv6nTRrToNni6Px+H9Tymqucy2SaiaQCEr8j7WAMZa2onnqlZMOzG/U587KOd1/8e5
	 wUw8bNBmDRiCM9U12in4LanmIEZNGBc7ohp0TDDt6gYsOdRNRUByQ4E418+Oqii5wJg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797785408;
	bh=XHrq3+bdrlMKiMAaYaoqUnzUTLYfaWFarOP6t4ur+4c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=H4Y3h0FEwlVTl63sBoI2dh9D/yv4fO9HPNXVPJcaqOb/fGafRh7LOMN1PzpDJ2eqk
	 9gqliaSQhINeFrQ2n2yepqdikgEU4rbez5rveRZkFsECOQp3dABb1xwXkJk5Cug8/C
	 J6Cj9WmpgBa1J3nzA14nxAhCkL78Z3S+nhJknX+M+TMSt4wlv4rTVzBTxscoqfI0uJ
	 PJtafuEZI6SYBII5Y/c6cFFD9x+rFQ5pReGCQR43HrIIBfWRxskVgG+5ILjFamlGTQ
	 csYtkIUvPMrNkyu/M4Q21NRYdQychWEtzq+TvoCBn9ujU4/inWM9MVGmv3flXvvh7L
	 DyKrJospeQMXg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 21E146067F;
	Sun, 20 Dec 2026 16:50:08 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id ECA4AE4E
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 00:25:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D2AC080FA4
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 00:25:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pv9iSDOvrh7s for <u-boot@lists.u-boot-project.org>;
 Sun, 20 Dec 2026 00:25:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 72A3780F90
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.123
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.123;
 helo=smtp-relay-internal-1.canonical.com;
 envelope-from=aristo.chen@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=IMtByF+E
Received: from smtp-relay-internal-1.canonical.com
 (smtp-relay-internal-1.canonical.com [185.125.188.123])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 72A3780F90
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 00:25:15 +0000 (UTC)
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com
 [209.85.210.199])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 8CDBC3FC9E
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 00:25:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1797726313;
 bh=XHrq3+bdrlMKiMAaYaoqUnzUTLYfaWFarOP6t4ur+4c=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
 MIME-Version;
 b=IMtByF+EkzilwF6a3JgVSD46N1dQy4J8HNyclwiRCYdzfIQ4wgqwRHal+ctH2l1YS
 vMGeXm0ABe2a9rwJNVApj86p7ce/brlQK84X4Yaihygb5SgP7y84G5zuHKriwhSOGr
 iHFZ0jVLqrt01aZs3f/1BGt0iCg91yPaRFpy0OVB1tN0MLIswJfIHk/fJmwpOdJ5mR
 jVxP5ttXkUNg0FshcblFRTKgvlwKBeaxNphtRhiciyHtRTibNnF6SrgQ7+0eHMnFq3
 Oikxk3/lXQbU5UgrULNYtzwAQFUc1lGvb/8HUYYOCTbxhruRQb2zJiGzzWbC+IDjPe
 LxTjeYZ4ILA8PeyPFJJpV0JY1xqrPAMMIk9BRdUoUX2ZDxggJyTbqBvIR4r25GvpmV
 XcpaQzkGHb7XvsWnZaIdIWrMe8tc7Z3XOg37LDW9LKNjFpPyaTiSeQbS+LZqKPOf3G
 FW4gr6SGyE1mRRw0o7HDPjkkEONXsAbP0H2idNI6F1OnhUZnB70XGt7bcM/Hdlpjc1
 Epfg8wHG+8AAcAJEVYiWiKSrjzJTV60Rmjvc4GVUGY9/PEBMlSjIUAspJeulXlc+eI
 iCYVsrwagkAxGOit97QkOdHoX8M/xJHNhORZkpKecb9w2wwp9QtfP62Zq9HGTn78bB
 GgzYm5x4XuNhA2ZS64ZcV6mk=
Received: by mail-pf1-f199.google.com with SMTP id
 d2e1a72fcca58-8e2f375c5ecso2257557b3a.3
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 16:25:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797726312; x=1798331112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XHrq3+bdrlMKiMAaYaoqUnzUTLYfaWFarOP6t4ur+4c=;
 b=FUXMisLKWnj6xo77ysab8PkYWqlnOXJbDj3ZrLPeC9OpJvE5nIrjJbVQhFJT/4Wc4i
 JJYPkrAa59SxvQDqZbzHvI7C5lQmrWpIzmGFeaO8J0Re1zXHH1xUe50FbLlT9pEjuGoC
 XAGkXRNgsDcwS6+vwHVLyEjXwOMdLMTTF/obTIqbdag+3ePXgzplrO0p/O6r8Jcys4KX
 ZONtDooI/Ey7vLWNBRFw/LrERkNx9UV9szYUyPa/3wx5MaeJRBV4BRtYYf5yc5fymyxj
 rrTN0FAiUKzN+O4v7vkbphJ+l70FrXpfE1PUGeP0Gp5phXdyR12IX0ZFOnxRyzfD6Yhd
 x4+w==
X-Gm-Message-State: AB4q+uGxmtJSJP0a2wWQ/OLgSgGoqbokzKV+e5aip9c1ZnzlDc7ckAoT
 yxOqGvdojSc2VGaeF5kaAgdt4BvR0+J0FDT1qzh9GSAsSCKHJmIzXRJ/pebRhoA0FR3Fjn3mKud
 IuQsDMIvw3oAp5pwPBpfP8UV6k+j6EMqU0USs9kp/c2P1FuQbaZRt0lothS1jYbLMXOjbIyONPm
 VvRWesQjyemsnjHZM6EQ==
X-Gm-Gg: AZFdTZemQ5QJqe3ywgEe4+z42+W7ngenierPgt9Wf5bXbVfAlKuL5L+TUE9WEiiuIfr
 aslkvPoT0IWkY385c4tp6XJ6GbbAK2BW90rz6tgMBCNbuqzmkeNb5CX8Vs8srP1uLBJ0r2xV60O
 YEUhvj4w4xIzrtpeXzvAkwqP+L9QqQF2MjsLz+lBmLLwg5TDZnmbP2kMlHKXLZAi6g6SKr3kngH
 rEjkoRdGbNCliyXqq6gaeQzUPg3Je/8ky92L6FkX8QNz86d1RzehWmI5LHu/eFQqEfcsR2mKzss
 rRzAcrCoTvgvoWvtY6hoiN0c4A1tPYDbXdPiR1Fx3uhdTTFC96WPoLk/CzH8nsT136vlnPRPyIF
 Tt34caDhaxfNMF7JhLcALomCLhizVf9CZ/zJpykDP/YsK42Q0jp5CD6iDzJhT4kxuOCjl0vmU2G
 w02g6fGcH50+psQccELzYCh3xo4FUSgTV+lxHWsBZhVY1y8TkAqi2sM8XP9p8IfLkrdGA71yIQ
X-Received: by 2002:a05:6a00:f94:b0:8df:75ac:24d7 with SMTP id
 d2e1a72fcca58-8f246d9cd73mr1978540b3a.48.1797726312038; 
 Sat, 19 Dec 2026 16:25:12 -0800 (PST)
X-Received: by 2002:a05:6a00:f94:b0:8df:75ac:24d7 with SMTP id
 d2e1a72fcca58-8f246d9cd73mr1978535b3a.48.1797726311675; 
 Sat, 19 Dec 2026 16:25:11 -0800 (PST)
Received: from noble-uboot.lxd
 (2001-b011-3808-d077-d008-542f-2e85-3fd8.dynamic-ip6.hinet.net.
 [2001:b011:3808:d077:d008:542f:2e85:3fd8])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24628eef4sm2030303b3a.46.2026.12.19.16.25.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 16:25:10 -0800 (PST)
From: Aristo Chen <aristo.chen@canonical.com>
To: u-boot@lists.u-boot-project.org
Cc: Rasmus Villemoes <ravi@prevas.dk>, Tom Rini <trini@konsulko.com>,
 Aristo Chen <aristo.chen@canonical.com>
Subject: [PATCH v2 2/5] slre: look at the previous op only if it is all there
Date: Sun, 20 Dec 2026 00:13:07 +0000
Message-ID: <20261220001359.3326-3-aristo.chen@canonical.com>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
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
v2: no change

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

