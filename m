Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E08D6606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 13:39:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VnxODg0G;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=nZDy9jo1
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BED5280EC6;
	Mon, 14 Dec 2026 13:39:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BAY116GNDreQ; Mon, 14 Dec 2026 13:39:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3649F80EFF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797255562;
	b=eKY/efseG3ly8v1quoW2VT919/UzyFxpHhvtMz5AcmerCTX+kvwtOjTGL8JPD3npOdHT
	 C1RP6K2RbYzUCGGf0/mTeBUU0Mc7ok3KZmincMgQADkQZwBhm3fL/0EVQqv+b9yn3UlwZ
	 UbCOwmBezeBLuETBwHTzGTojM0udQxSPduCs9Hn5Twszkh2Mdc5x2tuL5V7PZRUCWtUJv
	 /6WYkOKQUD4dGANT4y3zk5zWg3bgCEZc4VcP69TXNoGMwttWrwXBvrWoxua6imnuN8DsE
	 BjjAxO1izZCH7fOTt5vBjgot4ejFRaTaRDVWqiA8Zu3W2i0nF0dGNuWJcLBpsoi3y3g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797255562;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=bU2zJZDE5P0KJpFB1HKuAj+eDYKAxEW3XaWeiOHSba8=;
	b=DrXDwJF9W53Fe6MvSM6oMrZdIwJ5ZsZe28zsoBacgFNwwxEZhFL8fWs48dXZqyhL9mZO
	 oA78ETnbWSt1TR6dlNbG4FOGseFieMsdMzRwGnoaLapJ2J/X8X1NUjHCG6u0SqLQB/ZWp
	 WQbxWenhVSyFr2I7jv3CiUJxwYjQiMlnwRZ4tZaCqW9uiOz34ErUiBGGo9rY0I+27UWys
	 pj3utdYk+Ok2Plwk6dICJgPwaxX4KKww12Z5L7SS45GmTUtoNm0qy4+ye9K/E9J70Q76w
	 W0uWvF+X+vAjjWC27JQ0bWN7CnfUIkujqArcXQf2gd0c7mmjX6Sv4tmefj2s9a6ix+g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797255562;
	bh=bU2zJZDE5P0KJpFB1HKuAj+eDYKAxEW3XaWeiOHSba8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VnxODg0GHcERmLNfl8A/uPH7u17s/MDqQmEZUiqA8NJ+lfjLVrbGDjaMqnwt+8fW0
	 wCv6zArpse7PtUzGgg3wqUziM32Gl+M+MMInCGuzv+XIQB4GQco6RX/V+jVP60LLcU
	 OFojAJrOHEFa24O1DzpNYNP7rwa56P58n9J39MVAsDhZ4w5OKlnAINklX1Kf0Otmg6
	 S0abqmN4PaYtz6PcU2qYIbmRHSlLt2yqQSkuwl9w2m1G2g35YwPyTmUFdzzIFle+6N
	 T8BAzObBVI7B5039kJsdnt9HAfgIEsMt0aaQd34heFRw6oPV2UBkpFZs65uywUzha3
	 Hf+cRftvCtkHw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3649F80EFF;
	Mon, 14 Dec 2026 13:39:22 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id F1B06372
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:07:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D7D90401F4
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:07:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ledJZh-0dRpa for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 11:07:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7F36E401D5
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.123
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.123;
 helo=smtp-relay-internal-1.canonical.com;
 envelope-from=aristo.chen@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=nZDy9jo1
Received: from smtp-relay-internal-1.canonical.com
 (smtp-relay-internal-1.canonical.com [185.125.188.123])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7F36E401D5
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:07:13 +0000 (UTC)
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 891C23F4D6
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:07:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1797246431;
 bh=bU2zJZDE5P0KJpFB1HKuAj+eDYKAxEW3XaWeiOHSba8=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
 MIME-Version;
 b=nZDy9jo1eC8FP9WBZ9q/fNDv9nW9na5mkcvX1rrsk/5F+kzbep1tWjmoA7ISGcaGU
 hoh0Q2QbfDM4rsP9WLVEnbagYrkH78/OfUGei5hZB2VZBD6C1zbPLjeuJDogPnrOf7
 zdBrcVi9uObuxxuDHFZ8sMcrwzgqvDSO0O9W896jhrsmkno3ls3R0HGgeW4FhmUmsR
 z8ZfjeiI9559FX1O0W9fTXRF0GvBgQxTZtFKuF2z3h12wvF9qsyabxWLexO8v/TCWB
 V/JfiUwzaFLbbOYaB+nBMMDu2Vh0ZEoGz3nGNtVSYqVNqXH99g4ENRLorvl0mQOQcF
 9rHCGj3eH298ubzfKXtTdLsrp32iuU6H8cPhzAAV34cq19TYiNnj8AHni6PrrVBWmf
 STGnqqvNORn2o1snMNF4hsEyGHhfpk5ffryGPTCW3Nit5zQxbDbHlVBV3RRwvgTdsj
 /OfUUV34RvLgU4EU/5NPUkA+TfwJsiUkykKo/rwgba7aQMeSpnnBow9ZED7HUT8f4z
 j/BXcNcm/XaUKckwqKp60uOtA6p+CZ+s2yX0j6JsHSJfReDb0ANRkm0YunajOOKE3H
 updHxh+IK+eVZjS78tWnGtay7v3NMUPhPblfbo2/zUavJm1UJTKkRbDSV6ANW1RbqH
 wAcF5LUcsO6a3LGdq2kVqE7g=
Received: by mail-pl1-f198.google.com with SMTP id
 d9443c01a7336-2f03a137f6aso33422505ad.3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 03:07:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797246430; x=1797851230;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=bU2zJZDE5P0KJpFB1HKuAj+eDYKAxEW3XaWeiOHSba8=;
 b=cpV6gVjG8h1E63hCzkC/tkmNER50kCu2c469bDr+Mq1ZxDzlHDRzFqU1R3aQuj2cdZ
 l/0WF2F9vfNcKjAvLiKgno5efjz9MYSjmtpRZaW5cvX8UC1KPe6m0HML6bHpxwlZdUuN
 AcgsFkzTDaOwwV6GRBSfXXtsPfwRZ/NF5IcR+UcrGBfbq9w6dGDXCc5MCCPu2/pf/PP/
 aW7FpQjMQU/rZ6vQoboXFjYIsaio0bCTkAJlYG64bAR9pr/jobEA1n3zEpFqADzBRmXz
 m4IBszoA6/uo0LH9pTj1czez8Y6mjkCMmzO6ohjTit+HNuC8pkP4wzGBnhjpkiXcFtyi
 PKAw==
X-Gm-Message-State: AB4q+uFx3sFCZdyhK8URsRF8t8RC9Q1RGoz2oovBrWuWsT9fv2u9d/4y
 u6o9jhQ/LdT5eRRkqBsDSZN4MRQ9jiXLtf6BPqe2zJ4KD2BJ/DUXyytuefPBpCq5C7cbCC/r9L0
 8k7SqZrenqQ6ODSHQ/FicRPAhL2CAM4ha8+fq6AmTnGxZdZtEYS3SdkKlbF2zLBYF0ve09MI7Du
 gfeaNNSYINMGVA7/prRg==
X-Gm-Gg: AZFdTZd5BMb36a2Gquf4HenbJw014OtRzZ72RTrrfN3QJ2pSeJtdlQbEANn5wnbnnn2
 DSqRe9ReQaV/I7cofvLMxpDvDfFGGNsFB+rukoL9Zb5SS4pBsXAHztjILJff27Yvo2AWLd+EBLF
 rJcTqCYLqeIqz8hP+2YLwvDdgMYpCOCD5Q64z2agB9D/zlQjZRIzGvTOe77YFAkDl8B53V3Bny7
 opC/hYKitcV6QaY6M8GTc0NP/Ys5swlhQ3ELLBH++kdDgdRIT8719eWqRsIkzoFiAVOiMvuUA9a
 oVLj6KydJslBM3/EJSTNbZ23y4UmsaHh1BJ+2qC9AAcUq7Eos3HIa1DPHQJD7GkGUT7LJ9CGnys
 7wSRomh0sMLIBSZuNiAzN6+3JxZUaWgBz/3wfgtPS86Q9qXNygDu2wpI0PJ5uha8O/y5sy16RzM
 +ZKMOBvd4VrAJguslSp+/uqINkIZtNm5NCZN14vOYMBK6WSoDGBygUCKBXb4u0Xg==
X-Received: by 2002:a17:903:244f:b0:2f4:984d:5746 with SMTP id
 d9443c01a7336-2f4a91f5406mr48102825ad.8.1797246429785; 
 Mon, 14 Dec 2026 03:07:09 -0800 (PST)
X-Received: by 2002:a17:903:244f:b0:2f4:984d:5746 with SMTP id
 d9443c01a7336-2f4a91f5406mr48102485ad.8.1797246429220; 
 Mon, 14 Dec 2026 03:07:09 -0800 (PST)
Received: from noble-uboot.lxd
 (2001-b011-3808-be6e-17b5-cbb3-cd12-603c.dynamic-ip6.hinet.net.
 [2001:b011:3808:be6e:17b5:cbb3:cd12:603c])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f4b30b328fsm39323725ad.32.2026.12.14.03.07.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 03:07:08 -0800 (PST)
From: Aristo Chen <aristo.chen@canonical.com>
To: u-boot@lists.u-boot-project.org
Cc: Rasmus Villemoes <ravi@prevas.dk>, Tom Rini <trini@konsulko.com>,
 Aristo Chen <aristo.chen@canonical.com>
Subject: [PATCH v1 3/3] test: slre: check long regexes and leading quantifiers
Date: Sun, 13 Dec 2026 12:31:14 +0000
Message-ID: <20261214105815.720604-4-aristo.chen@canonical.com>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Compile regexes made of 230 to 269 dots, each of which takes one byte
of code, followed by a '|', by a '*', by a group that holds a '|' or by
a literal and a '*'. The shorter ones fit in the 256 bytes of code[]
and the longer ones do not, so relocate() is called with all the room
it needs for these operators, with part of it and with none, and
quantifier() finds the op of the literal complete, cut short and
missing.

For each regex check that slre_compile() succeeds if and only if the
regex fits, that code_size stays within code[] and that data[] holds
the literal, if the regex has one, and otherwise the bytes that it was
filled with. Check also that a regex which compiles matches all of a
string that has as many characters as the regex has dots.

Compile a regex in which quantifiers have nothing in front of them into
a struct slre filled with the op for a literal and into one filled with
another value, and check that the code is the same.

Add two rows to the existing table as well, in which a quantifier
follows a literal of two characters. Nothing covered that path of
quantifier(), which now depends on one more condition.

Without the check in relocate(), the long regexes fail for 251 dots and
a '|', where code_size ends up as 257. Without the condition on the
look that quantifier() takes at the previous op, they fail for 252 dots
and "x*", where data[] is changed, and the two compiles of the same
regex give 15 and 21 bytes of code.

Signed-off-by: Aristo Chen <aristo.chen@canonical.com>
---
 test/lib/slre.c | 88 +++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 88 insertions(+)

diff --git a/test/lib/slre.c b/test/lib/slre.c
index ff2386d614a..097f196c555 100644
--- a/test/lib/slre.c
+++ b/test/lib/slre.c
@@ -37,6 +37,9 @@ static const struct re_test re_test[] = {
 	{ "U-Boot", "^[^0-9]*$", 1 },
 	{ "U-Boot", "^[^0-9<->]*$", 1 },
 	{ "U-Boot", "^[^0-9<\\->]*$", 0 },
+	/* A quantifier applies to the last character of a literal */
+	{ "abb", "^ab*$", 1 },
+	{ "abab", "^ab*$", 0 },
 	{}
 };
 
@@ -56,3 +59,88 @@ static int lib_slre(struct unit_test_state *uts)
 	return 0;
 }
 LIB_TEST(lib_slre, 0);
+
+struct re_long {
+	const char *tail;
+	int code_len;
+	int data_len;
+};
+
+/*
+ * What a regex with each of these tails takes in slre.code, besides one byte
+ * for each of its leading dots, and what it takes in slre.data
+ */
+static const struct re_long re_long[] = {
+	{ "|", 10, 0 },
+	{ "*", 8, 0 },
+	{ "(|)", 14, 0 },
+	{ "x*", 11, 1 },
+};
+
+/*
+ * Check regexes which are about as long as struct slre can hold. A '.' takes
+ * one byte of code and no data, so the number of dots sets how much room is
+ * left for what follows them. Only the 'x' of the last tail may end up in
+ * slre.data.
+ */
+static int lib_slre_long(struct unit_test_state *uts)
+{
+	const struct re_long *t;
+	char re[280], str[280];
+	struct cap caps[2];
+	struct slre slre;
+	int i, n, ret, fits;
+
+	memset(str, 'x', sizeof(str));
+
+	for (i = 0; i < ARRAY_SIZE(re_long); i++) {
+		t = &re_long[i];
+		for (n = 230; n < 270; n++) {
+			memset(re, '.', n);
+			strcpy(re + n, t->tail);
+
+			memset(&slre, 0xa5, sizeof(slre));
+			ret = slre_compile(&slre, re);
+
+			ut_assertf(slre.code_size <= (int)sizeof(slre.code),
+				   "%d dots and '%s': code size %d\n", n,
+				   t->tail, slre.code_size);
+			ut_assertf(!memcmp(slre.data, "x", t->data_len) &&
+				   !memchr_inv(slre.data + t->data_len, 0xa5,
+					       sizeof(slre.data) - t->data_len),
+				   "%d dots and '%s' changed the data\n", n,
+				   t->tail);
+			fits = n + t->code_len <= (int)sizeof(slre.code);
+			ut_assertf(ret == fits, "%d dots and '%s' %s\n", n,
+				   t->tail,
+				   ret ? "compiled" : "did not compile");
+			if (ret)
+				ut_assertf(slre_match(&slre, str, n, caps) &&
+					   caps[0].len == n,
+					   "%d dots and '%s' did not match\n",
+					   n, t->tail);
+		}
+	}
+
+	return 0;
+}
+LIB_TEST(lib_slre_long, 0);
+
+/*
+ * Check that a quantifier with nothing in front of it does not make the result
+ * depend on what struct slre held before. 3 is the op for a literal, which
+ * quantifier() looks for in front of it.
+ */
+static int lib_slre_fill(struct unit_test_state *uts)
+{
+	struct slre a, b;
+
+	memset(&a, 0xa5, sizeof(a));
+	memset(&b, 3, sizeof(b));
+	ut_asserteq(slre_compile(&a, "*(*)"), slre_compile(&b, "*(*)"));
+	ut_asserteq(a.code_size, b.code_size);
+	ut_asserteq_mem(a.code, b.code, a.code_size);
+
+	return 0;
+}
+LIB_TEST(lib_slre_fill, 0);
-- 
2.43.0

