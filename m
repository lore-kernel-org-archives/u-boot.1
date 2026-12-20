Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FC9F606A325
	for <u-boot@archiver.kernel.org>; Sun, 20 Dec 2026 16:50:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0sXmXxzo;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=cpr+V8sc
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C7840606E7;
	Sun, 20 Dec 2026 16:50:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OJMTlzCPVknS; Sun, 20 Dec 2026 16:50:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D0A7B606C9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797785417;
	b=JPBKZD5pU8yZ5EH+TGFu2kip6nbEKMvjaRa2ima+6FvSJqA56KaoercrPyOsL9N0qLIP
	 7b/qVTlz1kEDP3VgJAQRiim3n6t6O8Ax0ArIsrUmZ6Vm0uFJ21vvOrwtv2XtO9PSAq+uw
	 7PDanQZ6JHFSf2siBUdNAyIKMlSYRHbdRTDJsqOQe7xFbuS6+WDUrn3TfzhzLgLSue+Im
	 ZMovNQGYprRtF6gLFbNkWygnKW/K+RFAKqO0DUlJVxIEWADtqm3yrKppEJVR8Q1nmX/7s
	 V2LseRjoh2wcNbka4MjLw8sSMCNDKerK1SMGTieg9TfKmjOjw76W/jeys4v31uJKWjg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797785417;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=PEtBLTiwyHjVggtu7XPtb4Zcd53T+/qh5indeCxVifA=;
	b=s0hgs/V6rPTpaq/xn/g1hPzuofE8UHs4ssqZ0UAMcI0iIoItdanw8P7lMXXLEi6/rWdd
	 D/wtqmDaKw25tVbYU0f7i8FsPSE7Sm6MGz21Ux6wsk3whYxV4cnSg2tZZq8Z9hUTrP2Wp
	 0BWTGXoP8DY/j8vZG2HhWkw10Ga7OgkjekRDjnCixwBpY7qfxLk9nJnPN5V+YIY5Qd3pz
	 AAKaotpJab3+WqGJ480235+JW4gIZIg93jWlAKHlOaNrsP6PgRIM2aFe/tHCo3/S/Fm/L
	 axMU8QncXhs/LlzgiWC7jozNdeBmg4dGEagyXOEPwwBTqFGUbQwuN+NLKdproJENAPA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797785417;
	bh=PEtBLTiwyHjVggtu7XPtb4Zcd53T+/qh5indeCxVifA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0sXmXxzot16TgbUNHwYfc/X071Kad5Hg2VMtyoRZiIJz7yrPrpr1cKSM8KkfCbHB1
	 1vXKRKA9CnAR8WedYCtkPc5tTFbJc9uKbdbDUn16ehHw+fGpW8OtAaFWTWFrDpVwUK
	 uUDr6+xjQkXPxLxPTOjGTjHWnjhLKkidAfJJnZtCRpbSVwlfwe7SJQWAtRboqc03ny
	 m/jIM4+999vZUY40V2BHCGq9KMezXn2mxq3ZG8tcvtBg7EuIgYGDY6A+RL/BVck/97
	 Qem4acAOpYd/q1P6vBvewqGIldp41eBIqvEqr3PQ7nKiIwVxs/4naHwCdkWUwCDacl
	 feir1VojD+IuA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D0A7B606C9;
	Sun, 20 Dec 2026 16:50:16 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 188EA6C
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 00:25:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0A87A4008C
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 00:25:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3EFDHc6hWGKr for <u-boot@lists.u-boot-project.org>;
 Sun, 20 Dec 2026 00:25:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 35AA14007B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.123
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.123;
 helo=smtp-relay-internal-1.canonical.com;
 envelope-from=aristo.chen@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=cpr+V8sc
Received: from smtp-relay-internal-1.canonical.com
 (smtp-relay-internal-1.canonical.com [185.125.188.123])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 35AA14007B
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 00:25:21 +0000 (UTC)
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id C6D4E3F332
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 00:25:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1797726319;
 bh=PEtBLTiwyHjVggtu7XPtb4Zcd53T+/qh5indeCxVifA=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
 MIME-Version;
 b=cpr+V8sc4kjj2XyIh4uSCw7t5skDVbX95224o0YwHfnnT4EoHXJ9/QCeoXl3Lta+K
 i0XVETfda6xmvoEG3BttBz2jkrJzuoCE/KSIQtJ2Nc9i/ewmYlDsKGn37JpSWohXkt
 37svZ07+j6l42qCLM7Dz8IUSu89sdBcdIpvq1AujkYFAQt0JgQddLljRMl0IrGDnB4
 Nc2+woE3IVpnQUtiuD22bl547uTWQyNKk6MtSuT9TyDgug+d63dXVoyEs0bTtvGfzC
 5Q8xSh9sc3i6GWNZhtAaNCIqUmnEpc5kuFDlxZC8Tu5C/dWjjF/c05OvUrwpItQ8gg
 oPk2aK2s/+UHLVQWxLhVuRsyCELYFdZ1A0oRp9HM66tqXAjS31Uk0/2drrw+RqkdUJ
 ce/VFq8Ta/hZ4ehUFkji0qCZUfjiyGFDugsjOYMB0rVr7G2HYMZjV5tmHIlcEJ/3U0
 wlXsdzgautflN66G6IoiQbXxXA+JhButWe3EwE7bYVAHp9KaANSB7QGHlTtmry6BlB
 LYjp8+bB878UxqFQLRTh9bO5uLLe7khGEc9EFc+xVvUi3gN6aktSgc+tNMnKAuZ+gd
 0ap2gxj1Cyn59exAhPrYtPUwefRwIchqfoRfhOm41bnBUefz3/vYyVsdO0/8KmiTN1
 f4Glt0KmyMaxEL0ym9YT8ANY=
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b92ffca1d0so2825624a91.1
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 16:25:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797726318; x=1798331118;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=PEtBLTiwyHjVggtu7XPtb4Zcd53T+/qh5indeCxVifA=;
 b=NpxIRk7JSAew/1Y1g0fE7fX6pE+zmF+1L5YnwqDgWhIv7aRM5fcbYDeOXpldj7kwKd
 v9WfKTKgB9yZ7BB61JdZ1uZ48MknDxnJV7zbNm91ZfY6Bnuy7B196LXXl7W2DS1cpNA2
 Q/xitNiFD6+FDvdJNoVT2EBlmHzTcIp2xYCqpJ7KdOSR5KRHhK6qfqhEwok8tl2j92fm
 Bpy72iJoTH9S8TL0iTuLlupZvbsnQwFUtJIHbsx6SUg4oz9y8K56XfcWoFuWIT2Niy53
 Tk3YQznxtBffL+iwgSoJmbYWPqIzsZSIo3qDKbhN1VKYbRbjqpkXpffXdSwU5PsJHIZi
 4jsw==
X-Gm-Message-State: AB4q+uFmhA0NLEPWd9Is2VspyotP5oC8prkZM8jPGwR8acKXcLqMLotW
 t+ghgxFSDHwUTRjzd0PWGFt4kWyQvuNHeeKN9PSCBcvaaVcCsUe7XNRWsc8UTP4H9CBW6EZgwZL
 S8hbb+d5H8i1XSRUHGQdqINo87d4+jeWseme01/8CJsXup8nutGtuueFpm6TZLwA2n71spV8saq
 1v2E/P4d56a4Slj5Ut9A==
X-Gm-Gg: AZFdTZdDhNkqnvs11AZHvl4pKOsPe7JjXhZG2R6/EO17mGaoOa98b+ogPL7nu7GiPK7
 3iZRgt++XCY7QqdFTlHnd+BnMy8a0T1FTTs+X+vs0k4pL2Lz61SZFc2pTuAb0OlsvbIgO/hqoVk
 WVzvrdET/bCJowmNkhXxQZanKp7wfVe/rwu3ZBmv16IDeMgQFPg/hAuZlroQUR+dHoE+RFFMHl1
 YlpPmRrcvOECa8xrupKEXzzCWBa9CMIn69o7yBTsUyCmB9OabXXFjkPFtv6USIhVfJD9OqrQvg2
 9I30aSwbQVo86l+kSW+dO3D1nNpD0vxBpJIppr/TrSfUz75eINPe64sfp81jA1/CnPyt45tQd57
 lFSQIJzQLSdagV7VUTWeoFDGjmmxL5I8BG34HoEDnfUWguMbzWmiamIS+21PZrF47x5IhfXcazK
 jSXo8oNEf/bt3/FcdfD91BnjMJ6p8ucXZR9YBOqC+OOVtsOeVTAG04/yQrHF1vXD6YV5qkc6mz
X-Received: by 2002:a17:90b:48:b0:3b9:bd48:3322 with SMTP id
 98e67ed59e1d1-3b9bd483456mr1486803a91.51.1797726318312; 
 Sat, 19 Dec 2026 16:25:18 -0800 (PST)
X-Received: by 2002:a17:90b:48:b0:3b9:bd48:3322 with SMTP id
 98e67ed59e1d1-3b9bd483456mr1486794a91.51.1797726317908; 
 Sat, 19 Dec 2026 16:25:17 -0800 (PST)
Received: from noble-uboot.lxd
 (2001-b011-3808-d077-d008-542f-2e85-3fd8.dynamic-ip6.hinet.net.
 [2001:b011:3808:d077:d008:542f:2e85:3fd8])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24628eef4sm2030303b3a.46.2026.12.19.16.25.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 16:25:17 -0800 (PST)
From: Aristo Chen <aristo.chen@canonical.com>
To: u-boot@lists.u-boot-project.org
Cc: Rasmus Villemoes <ravi@prevas.dk>, Tom Rini <trini@konsulko.com>,
 Aristo Chen <aristo.chen@canonical.com>
Subject: [PATCH v2 5/5] test: slre: check brackets that do not pair up
Date: Sun, 20 Dec 2026 00:13:10 +0000
Message-ID: <20261220001359.3326-6-aristo.chen@canonical.com>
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

Compile two regexes with a ')' that has no '(' and one with a '(' that
is not closed, and check that slre_compile() refuses each of them with
the message for that error.

The regex with the '(' that is not closed has a 'b' after its
terminator. Check that the 'b' is not compiled, by the number of bytes
in data[].

Without the check of the error in slre_compile(), the 'b' is compiled
and data[] holds two bytes. The test fails there and does not get to
the two regexes with a ')' too many, for which slre_compile() would not
return.

Signed-off-by: Aristo Chen <aristo.chen@canonical.com>
---
v2: new patch

 test/lib/slre.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/test/lib/slre.c b/test/lib/slre.c
index 097f196c555..31b502db664 100644
--- a/test/lib/slre.c
+++ b/test/lib/slre.c
@@ -144,3 +144,27 @@ static int lib_slre_fill(struct unit_test_state *uts)
 	return 0;
 }
 LIB_TEST(lib_slre_fill, 0);
+
+/*
+ * Check that brackets which do not pair up are an error. The first regex ends
+ * at the NUL in the literal, and the 'b' behind that must not be compiled: only
+ * the 'a' may be in slre.data. This comes first because the check fails if
+ * slre_compile() goes on after an error, whereas with the two other regexes
+ * it would not return.
+ */
+static int lib_slre_brackets(struct unit_test_state *uts)
+{
+	struct slre slre;
+
+	ut_assert(!slre_compile(&slre, "(a\0b"));
+	ut_asserteq_str("No closing bracket", slre.err_str);
+	ut_asserteq(1, slre.data_size);
+
+	ut_assert(!slre_compile(&slre, "a)"));
+	ut_asserteq_str("Unbalanced brackets", slre.err_str);
+	ut_assert(!slre_compile(&slre, "(a))"));
+	ut_asserteq_str("Unbalanced brackets", slre.err_str);
+
+	return 0;
+}
+LIB_TEST(lib_slre_brackets, 0);
-- 
2.43.0

