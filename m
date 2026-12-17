Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E758606A323
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 22:27:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=I+M5iW7c;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wC1NvwvH
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 05B6661060;
	Thu, 17 Dec 2026 22:27:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZrVAsK-JJv49; Thu, 17 Dec 2026 22:27:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2E5EB6105E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797546431;
	b=ivHOF+1nfcNaRxkkZX1vaSs8mW3/gFQzmLqf4kw+D5Kf9mXf4AAaQ0ScZDGbCE7Qx9TR
	 SBJjpumwwc3iSYDDTiIfvYmuAcvS8NhsYRBRhYNA7O6CUm230ZsBrNSc8ycl+cVdISuql
	 j4o8GFmqWlIuxfys5NVZe92vjnsYbjsB3wF6rs/MhTKpDY4j9bXirRb0S9JpbnL0qim4M
	 vvx9cLVgomMtep3UaFCS5O7toABkV94zHWJj9mW2oqIDBZc5RM0o9vj3t6zNggpRxS4gN
	 3o0PvNr1GA6UA39V2CrP5w5Pt07CogIEuVhp2X3NrQL+6E9H3F6ha4LoMQ4ehpVQ8tw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797546431;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=atNTNZr5lVlKLhupLDQIW9siuj0YcRz63V12z0jz3Yk=;
	b=jcdTUo3tCbVz7FQh9WJXqhzAjqHsPS5LA5/Daf0w4oTe82cLxlSToU+uSxz2hFXHaEbj
	 yvJ6wQmpbvT68cH2+NwxrdsWgSnyZ7pfIqx1u6FhHC5RXi4KjI7u13IKAMhIjwcNwDGzA
	 DxPMI8SxolS1Cmk+7tvmxambfd2YL5htJmZc/BFfEgW0gf9xMmO9sfWCyiET8n8cfdCyJ
	 F7lnlr9JkoIELR8in3SxA5nFTzQeu314CJXxeHolWLASzoYe2jHc+tC3gz1v4sPdqcyfF
	 eN8fN7eRxD9Lbz46Bo9tIKcn+bchDbHlBkTI9aygz+aaFXd6uG8wXjysoJySNGlmAKA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797546431;
	bh=atNTNZr5lVlKLhupLDQIW9siuj0YcRz63V12z0jz3Yk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=I+M5iW7cqArgsx28hu/fa5E9uDTuEtl5J3Q20AJ7t2mK1l9/706VrL9dBstzlERkG
	 hMqIXY+AYiVDUk3OnwwypVSQ6UnhpjkG/OYGuUmK/xVtDuOQ5qxrnjRW2zJkP4uOJY
	 Bcxx82YuDxdI1hPFfXKlK0CmJz5EvN8TNv0AvhCnd6+sauKmGjSmJriJCFPllBE+Kn
	 ivcCvdPkCS3D1JE5uumbpVjbM4J7mzy98ucLSOtbw9WQ3LFT93Yvv28V38mrisoyl+
	 4hk9DW4BfxWcc0MdNgNV26WfCwB3OUGpw7ONenZrK/8KDq1WY/Hcj6+NImSkA/YzmS
	 Pr7YX+R9VCe0A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2E5EB6105E;
	Thu, 17 Dec 2026 22:27:11 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id BB7A6F3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:27:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id ACC49822B8
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:27:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HaAQ0ERLvjAc for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 22:27:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0109B82281
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::732"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::732; helo=mail-qk1-x732.google.com;
 envelope-from=raymondmaoca@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=wC1NvwvH
Received: from mail-qk1-x732.google.com (mail-qk1-x732.google.com
 [IPv6:2607:f8b0:4864:20::732])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0109B82281
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:27:08 +0000 (UTC)
Received: by mail-qk1-x732.google.com with SMTP id
 af79cd13be357-94960131b30so120721185a.0
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:27:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797546427; x=1798151227;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=atNTNZr5lVlKLhupLDQIW9siuj0YcRz63V12z0jz3Yk=;
 b=wC1NvwvH81PYfqBOtY9cp+p8MFmVbVVhQlte2Ck2xtfCtsuAS8arlVcy/d3LghUAVX
 se86dKw31V3b3EruP7JC3YnwVnjYmZhc3OF2AcA+Nnw0oYlS7HUSB6B8zjGRpTpAV3e0
 R41sPymu5lERkjlD2rnEgILn1yoRJe3HL3Uk9iVgk6mVWCiNiki4R684xVt9CKHZAe41
 pQ0yJaiiKyce7lL94Oy4NvzWjluEzZJWFhO/f/Ez30f3TFr3AWUAEGptziTWIndOiUnE
 uNcYQwJyaFFzYyr+mnCerj9SJ3QCvFTEcl08rQ+5+y3T8hn1SbLqqO7ltLVShCpRe5ku
 UxUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797546427; x=1798151227;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=atNTNZr5lVlKLhupLDQIW9siuj0YcRz63V12z0jz3Yk=;
 b=K36o3v3Rp3Yzkk30gTG+P3Fi+8ZUcQchbS00cRR3oPo32lbhgNmbj6fVdKlxNKup2T
 jzmoJsPFaIth+1o5cTJA77T8pSG6VoMq/7k5juWaBeLZGN1KJ7npH7m+Cn3LmsQqJNbg
 vILNum29yS1sWzRKv5sWDu+kqCluR9V8IWk/eUX9mTLo/oePpWFuu52+LJ2fACl2o1QQ
 T/jCC/g+o89XLj+RL0E6InVKF5Qgc55mgSkDs+dIs+m/8EjHoRQregy0BtlvzDxStshG
 +LmRCuJ72Z3e8AuAjAX9Wtd8RVwFS8hPdEqyj1z9Il81JgjYbO8V/g7gI9Or4R07NXbN
 SqRw==
X-Gm-Message-State: AB4q+uG3/VUs+VtumuaF96NonNPCIS6n0fpeZE/5rUHupLdmDAavoSFq
 7IFnI52mP+gr34AiFpyNKC5/Yv7nu3NAVn4G54G/JJTOEEENPsaW5AoTq62kyQ==
X-Gm-Gg: AZFdTZfHXc7xXyxIRwhTJOwKeSiNJmcBubN50BAH6y7IBv+mOIsGxSL2wH9SeX8M0M7
 yt/RvnAWi6xYAgSVsqCC1vyUvbW0gxo2HJepuxuM7G+aTTOE0xJUT8aJEWyVeWj2H4d0jk8uwjw
 MZuW2e7HjIR3Lzfiqcj0TwZd5J3uxxTookNvpLh9FQS1n9N8g3ZaYoluLZx11FBFnDpNvSjJJ/z
 G5pB+vT9fVSsvBLBkS9p+vD+YEbConVXB2onTw64cKPK19W/MftM2R28ocX3EKMmhmjRWIWQ07Q
 8ldyoRo0+ohR7llSABGUjWzhxUB8befrUM6b2aBhgs+9v5enLaKoHiufw3b1912IugPlIg7Bl3e
 PQzPc62E0RLcr8CS+bhHNRhzJnXn6kfaKTrSfv/uueGMyMiJ357sLDohOEtV8Fsju25knahQAJu
 slFnF+cFwLtmu2/SPqIAKV9EAlbvSPLj4keJsPT12O7YoWxLMeIUuwVnmznEu55AqW/fYB+E3qY
 +nSPM7qFL55xUH5ah/Hw/Ecs1EOvmj7/ALc+U3bTZFJQIO5KxJsR1ekw5PzrycfNt8hIbrW/fKm
 SZ8u8bIkMMbIlDM5Dwg4UqD9xF2kGYT+JmFNnHpRxDUFzospR519tj2phv6x0uHH4isHaQ==
X-Received: by 2002:a05:620a:40c1:b0:94c:9233:ed54 with SMTP id
 af79cd13be357-94f12c9c633mr597038485a.76.1797546427548; 
 Thu, 17 Dec 2026 14:27:07 -0800 (PST)
Received: from ubuntu.localdomain ([65.95.109.35])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d82361c3csm464831585a.39.2026.12.17.14.27.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 14:27:07 -0800 (PST)
From: Raymond Mao <raymondmaoca@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Raymond Mao <raymondmaoca@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>, Tom Rini <trini@konsulko.com>,
 Naveen Kumar Chaudhary <naveen.osdev@gmail.com>
Subject: [PATCH 24/25] cmd: lwip: map the CA certificate address before parsing
Date: Thu, 17 Dec 2026 17:24:21 -0500
Message-Id: <20261217222424.834621-25-raymondmaoca@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261217222424.834621-1-raymondmaoca@gmail.com>
References: <20261217222424.834621-1-raymondmaoca@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The wget cacert command takes a system address. Dereferencing it
directly faults on sandbox before the X.509 parser can run. Map the
input while copying it and keep the 0 0 command for clearing the CA.

Tested on sandbox64_lwip with WGET_HTTPS and WGET_CACERT. A valid DER
certificate is accepted and a truncated certificate is rejected.

Signed-off-by: Raymond Mao <raymondmaoca@gmail.com>
---
 cmd/lwip/wget.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/cmd/lwip/wget.c b/cmd/lwip/wget.c
index 09ab06ed65f..00606b3425b 100644
--- a/cmd/lwip/wget.c
+++ b/cmd/lwip/wget.c
@@ -4,6 +4,7 @@
 #include <command.h>
 #include <env.h>
 #include <image.h>
+#include <mapmem.h>
 #include <net.h>
 #include <lwip/altcp_tls.h>
 
@@ -101,11 +102,23 @@ static int set_auth(enum auth_mode auth)
 static int set_cacert(char * const saddr, char * const ssz)
 {
 	ulong addr, sz;
+	void *cert;
+	int ret;
 
 	addr = hextoul(saddr, NULL);
 	sz = hextoul(ssz, NULL);
 
-	return _set_cacert((void *)addr, sz);
+	if (!addr && !sz)
+		return _set_cacert(NULL, 0);
+
+	cert = map_sysmem(addr, sz);
+	if (!cert)
+		return CMD_RET_FAILURE;
+
+	ret = _set_cacert(cert, sz);
+	unmap_sysmem(cert);
+
+	return ret;
 }
 #endif
 
-- 
2.25.1

