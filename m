Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D14EC606A325
	for <u-boot@archiver.kernel.org>; Sun, 20 Dec 2026 16:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=UC9qq+hA;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=mkfvJftL
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AF3826063F;
	Sun, 20 Dec 2026 16:50:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VUenuV_I2Y3i; Sun, 20 Dec 2026 16:50:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BAFDB60681
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797785412;
	b=tWMwpuR2djRfi8pkorP4j32iq0UUJXdbQynHOL3VJERlYyfzitKyT1AB60h2HpgUcmoC
	 uj9iAALxc/vVXGbWslYmwyoOAouCSEaRVKLcKwlewNNJ/9JcaaqkmL6AUH41PL1vNhW0U
	 4pnCgLr0RRWwomw+Sf0csEroJfQea9g8SRhGx0fq5+6DHlSU22zBo0QQk2Zfj4C1Kw6c3
	 MjnGWEzaNirSJpxlhQ5u4EVt97J+ZJzMFFpV916SzR7KkPi09QLI9tzC5ovJKChiJ/M4P
	 2vVb6zr3n6oSCi1bg5J0oQg8jf2fyDktA7uaqUgkEYro8zNa6JQbPdmxxXH/XbcFAdA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797785412;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=a7bYFvLibDxIePhy7cnRhesme+UPGJ9tSiEW4qnIxIQ=;
	b=KQazjFRHaV91OL8ebreXvPZLpjax4Y/SivJJ4xK63aZF4ruX2nY5PBXwztK/qrIwogQ8
	 JLmf4oH1QeUSOY8mUzi++gdqW8EFnxdpjyJofwbX/QdQXzvF4Lz/IEcq57IKDPqizFpg1
	 lmqdjjWl0BnxxDBo5q6mNuxa4WqrqzN5l5AqYP9hDA9UdssqDEGmuxxm0YwlOGwcchX9Q
	 gfFnbLx1yonu3OXuqzx98A8R/XrpEXhutDWDuoBi2sOt1fZIZilDg2xyDZoipjz54CrwK
	 peldM0y2N1KRcTGg1U3cD+cIp6ivQ9G+JM+mNUjg7IOlpK8nBPfAkp544qNbDEUvixw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797785412;
	bh=a7bYFvLibDxIePhy7cnRhesme+UPGJ9tSiEW4qnIxIQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UC9qq+hArqU6CYAIS3yhTaSzlZ+EBYMt2tjTk436/492BeiGcSdKNJClTOG84Hvfi
	 u2wPLdKZvAUmdktkgKjvTL+4dU4Z+OLsZCOmlbfttPCwcmsFAuLgq/94LtaGWyAxV7
	 HeUvSIl9qsaynKd9ku10PMWoCpLwuW/kltk/9h7HP5DpNpfIw5DClfhbkkUFUewBeB
	 XEBC/+Mlasco2Idprr/1BVuESJN8G0Z9mkuq3CZ4x2VcKnmTJaRPlPXBHyQI9qTgkX
	 2f+BCmUiA49uFM9kgT6YIfwkcT6VdInaWnXySTgLwoztNDA96QnLe1BUjXqy6aM3tX
	 L8seKyou5ggqA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BAFDB60681;
	Sun, 20 Dec 2026 16:50:12 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id D95321A6
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 00:25:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BF8B74008C
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 00:25:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id btDyAAIPcN9D for <u-boot@lists.u-boot-project.org>;
 Sun, 20 Dec 2026 00:25:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org DAE0A4007B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.122
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.122;
 helo=smtp-relay-internal-0.canonical.com;
 envelope-from=aristo.chen@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=mkfvJftL
Received: from smtp-relay-internal-0.canonical.com
 (smtp-relay-internal-0.canonical.com [185.125.188.122])
 by smtp2.osuosl.org (Postfix) with ESMTPS id DAE0A4007B
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 00:25:18 +0000 (UTC)
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id E4F053F31C
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 00:25:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1797726316;
 bh=a7bYFvLibDxIePhy7cnRhesme+UPGJ9tSiEW4qnIxIQ=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
 MIME-Version;
 b=mkfvJftLd7kmmxk7nbNqiGkYE/XNIYfFN71dOrDbVPa9HoK/Jrg+s9F9mRdMrd4J7
 y/6CL9Bax5flpdgbtwM+EsYTpyVmc3yUCv06ST1vQAmlKvpHRA/WXKeJdUBfT39cJt
 h4jYadBsKobES1TbBkm8U9GBYy1lNhDiVMbR7ePkSvJpD9VV9gQsy21fcE2PBZPfV4
 hYY76BHFjviHbNGrEyS6tEaGy7BMgqwlUgUhQg5ZZ37KD2qdb1kZSu+AUc24Vgs0f2
 oogUFEzg/1hB45pB4Anl7kfGgo/zf9WoQ871SUfPLs9VvNoroIQidhoVC0uZ7rBnlw
 bmmAYDCIxrEyno9Vd/9QVKPgH/gGwkoryVXknj2zdCQMdBLR5jqH5nMHvVyrEuzwa8
 Tz4RTiVnEcnOB32pP08QxtoiQN70NSyrrcc2FwtIVDm/bshuwWyuLNIsfYvBTHYDlj
 ommPVTXu50PLIrPssJlxPyIROoy91MB8VGOHrGcHp8pUiayG3m8H/myi74DkKA+afP
 I+TxH7cT5CPEB63PuaWrKXMf+4WjwPMw3+/6FDEyFlc0OuENy5fOrfAPHxWRb/i0JG
 10lnTpfzsh7Tx+oHorBhIy2DqUDTCyQKR0xTkU8ulq+cJeyHK95gQXd+YuQOFTpgP1
 0aH8crKwpRvTYkK9imEd3eQk=
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b57ee0749fso2945440a91.1
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 16:25:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797726315; x=1798331115;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=a7bYFvLibDxIePhy7cnRhesme+UPGJ9tSiEW4qnIxIQ=;
 b=dJzv8IWGJY62Pi1zoJ3ZL2mldcnOHeHpMYHaTsm8HMHTkNe/qotSaQsuLGXnDlEgbq
 2JRdZu1MfFNJ4Zq/n7JJjE+Y4H5foa5MNixMVfqJ8LId/oP/9dnsMPBrOMeD97Mbh63k
 6HGdtUZ9yuMuErYCiw4Qxr88JxMdwCpC+OQM+ISV/IY7aEDM2567gpzCFtAoA4qbSrVz
 EqnfWgZcekhUCFjCCQrKL+2i1XSJljVHIKa1W6NDVCWxrlhxxvcO1B6Ryb/z/sKIujr0
 XIT8+BWQ6Blo47KLYoUY7JjzyOlZxFnjj+MLGdF1W0qtJ0d+N/3iCUbdym2WIMIXuN9g
 KATw==
X-Gm-Message-State: AB4q+uF7WuFcIkddf0JZWYZ7vUtrgAeB1AjHh1imDqF0kYH4k0f+Z/E2
 vXKjpcynfrc+fSw72L5q4eJUwJ/H2bGAdkf20HHpqI0cwVQDuPdDV8MuK62/kwfgA5+YU9Qy/tN
 yXcdgmSY0fAUolxiw7VtQrcRjhY+6cHZzjyI/l+2SGWAPH3uSF4lVlKt1IY6zGzdH8DbxJ/WtVR
 H0BKinRELAA8rqi9+c6g==
X-Gm-Gg: AZFdTZf5g7w2NDJWrciKLPTer8MUVvGgrZdU13vlDJ7PHzKgSCQD2LWWfU/d2YSxY0N
 SLhO8oGEBXLDIxki3CItyOWgpKmNks1clPkrPFWLW+CkX1zY3pWuY4pHA1rjQW4h8P0kNmNuw09
 Ox6Q6yJp0m+elAZyx7SGF5NNguNcPW7zvt4OTyULgoZzw+F8I3n6VJCASPraEPAWJJJMqrhL55a
 wxidTU13MLLIxAPqrPMauXeB+5pydRO5wQGERfE/ubb8POgGBAQjdBjXwwc+/zO/mMJaG291sRB
 PEGWLqbO1rgN+8UOjzxxG1vynHg+sFmFf5KCXuvih4ySLUGC1TdBP4npn26ANu9L0Z1gHkQazxf
 4Ftu4Taogv5KAhJOm2f18utW3UDgsZYiGDdq29RQtVaeh+lKaiQhKnBjZwk9aSxyuPO/GdMKCat
 aWKOEG5SxY5U/J0AN/gcJYnzVp4mBhv7JMnDHJVjgVF5O5/FrTtjML82EvtwTULtsjutQTQIE1
X-Received: by 2002:a17:90b:4a4d:b0:3b9:48ed:199e with SMTP id
 98e67ed59e1d1-3b9b694b786mr1905837a91.44.1797726315047; 
 Sat, 19 Dec 2026 16:25:15 -0800 (PST)
X-Received: by 2002:a17:90b:4a4d:b0:3b9:48ed:199e with SMTP id
 98e67ed59e1d1-3b9b694b786mr1905823a91.44.1797726314541; 
 Sat, 19 Dec 2026 16:25:14 -0800 (PST)
Received: from noble-uboot.lxd
 (2001-b011-3808-d077-d008-542f-2e85-3fd8.dynamic-ip6.hinet.net.
 [2001:b011:3808:d077:d008:542f:2e85:3fd8])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24628eef4sm2030303b3a.46.2026.12.19.16.25.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 16:25:13 -0800 (PST)
From: Aristo Chen <aristo.chen@canonical.com>
To: u-boot@lists.u-boot-project.org
Cc: Rasmus Villemoes <ravi@prevas.dk>, Tom Rini <trini@konsulko.com>,
 Aristo Chen <aristo.chen@canonical.com>
Subject: [PATCH v2 3/5] test: slre: check long regexes and leading quantifiers
Date: Sun, 20 Dec 2026 00:13:08 +0000
Message-ID: <20261220001359.3326-4-aristo.chen@canonical.com>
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
v2: no change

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

