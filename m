Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2B86606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 02:26:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZJGNBhlV;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=k7MkQhzd
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 89DD2605D8;
	Wed, 30 Dec 2026 02:26:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eUl0PtQtdXxD; Wed, 30 Dec 2026 02:26:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A192460680
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798597563;
	b=ZUn9KR9Gb4v3d6mk9RM9foKwwmx1+5fFkWeO7B7WF+UlqAj2GLVNXxnIB7QRMifRO93Y
	 6hzyltuRackgxBJtVsDE8AyX5fcoKWZlGibO65PsL0dEWfGzCP2i9p3+LaZXxmn6ZKGwl
	 wAxAhdHRB+vcW0v2iqjGzJGA2doWS+g5Isn+yUHQ9KLSVCWSPBC3veFzGFzMco42D7m+s
	 a5a9g9M2A5EXE35cs21aVPsHey9p0kmtXfha4fgXeenYdd1A0iV65Or2+1EdFmk1KlFqy
	 RUnm3iIHZWv0u4fCMn50S3VPmrDXdptsAbU+mTFC7QswYfCpDR5zeLQOysYGpfc43mw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798597563;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Qx6RtTO1SexERJ+cX37T+vjdNCfDRI4SUBY3kKRPNiA=;
	b=aNJlqCgV9Ro6eopa+WIVu1vkdGptJC6ODBcBd/D7+HRJxna2NU8nP9Bm+1kq6XPjA1hZ
	 Zp7upHtDHU2s7XvqQ+MoYq7+XXXLLdiNiZFoatbMRkPHdyYuvT9yq1DTNNREsSVpOdKgI
	 SDdKsivaAzdq8TbmgR7cGje+x3Hen98vBRbf3YahChglCtjahaiRGAyN4nciq/DNE3K7a
	 3Oz/1R5tr63GvCk8IN0vxFEsdtgWiNKuSvfCo5pr9MvohUtCcHLevVztq7HJefNS6w/uH
	 fG2f9LKPfMRrxb8SelPztZBKJkLrA3SsKNLgU6Qcy44dtpxFaYys+3f7hdbz94CctOw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798597563;
	bh=Qx6RtTO1SexERJ+cX37T+vjdNCfDRI4SUBY3kKRPNiA=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ZJGNBhlV4A2vytiofnU9F5+6MfTee02XyFoCiv95ojVjXNTGcZOj8HjWRSLvpHVGU
	 +VFRQ7hbrdfzeMQzhMHK+Ssz6HxBnIHhtJ+Nhr6qwpdQ9E5rQQOCNb0VgLx9mnrrYj
	 He9SEQ75wnZoP4AQHh/RnWhHYl/ok9WVhDS/ilaf+EsVMn/uf/kQ4melowZN/0e+Mq
	 mRBYDR9x5bKBaTEjlzo3tqRCJLEtSLj06Tj7vfLdOh/KNtAECickzJWMvALmMRimxd
	 pAgkIzdKwL2mBbR1f6JaZWZU2hGQHDu4pA8QHGjfzSniMlPYAuG8jpkMX5WKIzumUn
	 kNcgvBNmQKGvA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A192460680;
	Wed, 30 Dec 2026 02:26:03 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id DBD141A6
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 02:19:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C1DEB4043A
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 02:19:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Kj8LnmccidJh for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 02:19:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 62C6840433
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.123
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.123;
 helo=smtp-relay-internal-1.canonical.com;
 envelope-from=aristo.chen@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=k7MkQhzd
Received: from smtp-relay-internal-1.canonical.com
 (smtp-relay-internal-1.canonical.com [185.125.188.123])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 62C6840433
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 02:19:10 +0000 (UTC)
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com
 [209.85.210.199])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id A030B3F6EC
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 02:19:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1798597147;
 bh=Qx6RtTO1SexERJ+cX37T+vjdNCfDRI4SUBY3kKRPNiA=;
 h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
 b=k7MkQhzd730HbOQjFyNvHtINVpMfAXvBT64lHiYRSJzt7hO6mMdmmm7Yhd7eyEDAJ
 x1cQy47JnKsZ7Qwp6xNM9lkr9b1tsvL0wtEW5FrTrA/ptBcbu5qzhU59w1AlqSIuLG
 uMtqmO4DZ30JblEbL/uKY6SlcVJJg9jEjjAJn3FbwX9unQ8hLTTF/XZzdADBsZAyMX
 80l0eNdNrkm+RjJnYM2yyX28BR/DIbW58yx5QfS8paHf0MFrIDiK0em4+AzS4Gd7pf
 8uA+IqjBzLu8iYO0ozVimT9fYkdduUVECg/KZ+4dCDLNadC3tGvN4JCPSkOVdKG+rx
 ZtAMiDK/JDBbrxou6XjJffCQXHJIRRNksfWqWSHKTMjaIEddE066GT6EkdEEc4ecCv
 Y2BJw/c779gCekFLauWGACX73OrtRfb642Jb/qSESG2A2bLBbBTEQNXFikbGlm09Fu
 JXW6eikjcPoDqZAtycfaWjivrowRIQc906LuuRnafUYJr0uafUmQ+cX2U0NRAAySSm
 3TgmTdm3+z5qNM5NY+UJ1Y+5s8IoJdIM0+92ndmaxHS0wqsUTujixDRrZYlkiGBPpo
 QHASqYKAoro28vrvMQyzOVq2q9zy9TnpEimvFqkmdmZDelzoJGONTaq/KSSKOI8cZH
 q7YSaC1uWu44lMeQnIC8B3F4=
Received: by mail-pf1-f199.google.com with SMTP id
 d2e1a72fcca58-8f24b1c3349so4073260b3a.2
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 18:19:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798597146; x=1799201946;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Qx6RtTO1SexERJ+cX37T+vjdNCfDRI4SUBY3kKRPNiA=;
 b=pjmT++5qIepGPHSMFWpz/+FKW4h0dINyi0aBFvW9XCXs6xUzm2+Nbg63mGCT9fyJGC
 7sY1ts7vz7bwF2AgggE5g6ZHY3MaMmGIGD41iCf/lexAhICSmj/jvJ3UhV6PmlMbVHte
 HwgvZF9EGpq+O8iAtoFXhPAj5BbDlhBVN5cLsm0HAMGvm3bDlQaEBPwi5tY1DzpODObM
 uwcTacrq2giBYDEBpKtAl5gogzSc4n8q2UeADvfdBzFaV5MHCojvopYLx3f/ADOUoSvw
 DBoNfzi8OkHfY1R+rUq2w2t7fGpipxbom9jqZMGm/8ZPb3ietJJOkL5r7IaX1d7zO3Gn
 Jidw==
X-Gm-Message-State: AB4q+uGiIAZmxaue4knAb4MiWq92Nls9MdHuw6/dXvs3jZcgcN55bf5D
 v7tv+Mqb3QaVc4GEJy63cIGQtvGO+A3dzEBEDalf4x6Ym7tNLMOVFJA/hEvd38Ig97v+g5iIenA
 krbkbvRA5kh5mbZiQCadLrNhwO7WzDbQ/xudWkSe0Zp5Eja8xIIN26q7jYPRnTGwe6mbCiFZeJ/
 CIP2jtOq/VRGfYRoPK1Q==
X-Gm-Gg: AZFdTZdKORYxmltbrU/tMm5ADllvBs5eDI1+K366A61V0kZgivwDM2ayOLkGalIyo7c
 t9c/aI/5hAd/duuIMj7NNKzgnaSe78Xjx+u0bvqopq8PWyOl6V+6lNzsA2bd9JT43/i8DqqO3Qj
 AjW5Xt7GkeqCF2d8KxJ5Jzev6JQViZChyjXjHr4crlUisNMjvZzAeuMExqwkwfUv2ocmhXGyTnw
 w1YzBnFBpC+RuxMV50UgYMQSumVivwb4WeLNWbVoZLVwn7J62ALbUBB+NtFCe9R7byV/P3XLAO1
 DTJX5SpXGqmkP2wn/C8P0PImFkdrqachEUxmLZmtu6wgk7YkvkhmAIWoo6sUY0kf+xaOpEDokl4
 n1tv09fzXUYvrW1Nm0Yt4lOqX8e3gyAOvizWaStADQl8lfC5Vn1Be7IITLdNe8tt9UCG2q+Aq+q
 An93JIv11qw+J+BUQDWZ+GT5upYaBWqss6Wb9IJ9VfZzRCygLaAIP37LNJmnoxc1JsOCCAgAq8q
 bwQwI+fvkUMESHVcgQ=
X-Received: by 2002:a17:90b:3b8e:b0:3b8:ade8:7e33 with SMTP id
 98e67ed59e1d1-3bbbb48d154mr19543165a91.26.1798597145667; 
 Tue, 29 Dec 2026 18:19:05 -0800 (PST)
X-Received: by 2002:a17:90b:3b8e:b0:3b8:ade8:7e33 with SMTP id
 98e67ed59e1d1-3bbbb48d154mr19543158a91.26.1798597145217; 
 Tue, 29 Dec 2026 18:19:05 -0800 (PST)
Received: from noble-uboot.tail872496.ts.net
 (2001-b011-3808-dee5-288a-331c-9741-5a56.dynamic-ip6.hinet.net.
 [2001:b011:3808:dee5:288a:331c:9741:5a56])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bbbae813c7sm42751103a91.8.2026.12.29.18.19.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 18:19:04 -0800 (PST)
From: Aristo Chen <aristo.chen@canonical.com>
To: u-boot@lists.u-boot-project.org
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Aristo Chen <aristo.chen@canonical.com>,
 "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
 Tom Rini <trini@konsulko.com>,
 Patrick Delaunay <patrick.delaunay@foss.st.com>
Subject: [PATCH v1] lib: optee: fix the link without OF_CONTROL
Date: Wed, 30 Dec 2026 02:15:50 +0000
Message-ID: <20261230021655.1522187-1-aristo.chen@canonical.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 30 Dec 2026 02:26:02 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

optee_copy_fdt_nodes() reads the OP-TEE nodes of the U-Boot device tree
with the ofnode functions, and drivers/core/ofnode.c is only built with
CONFIG_OF_CONTROL. The function itself is built whenever CONFIG_OPTEE_LIB
and CONFIG_OF_LIBFDT are enabled. So without CONFIG_OF_CONTROL the link
fails, unless the linker discards the function because nothing calls it.
For integratorcp_cm926ejs with CONFIG_OPTEE_LIB=y:

  arm-linux-gnueabihf-ld: lib/optee/optee.o: in function
  `optee_copy_fdt_nodes':
  lib/optee/optee.c:122:(.text.optee_copy_fdt_nodes+0x2c): undefined
  reference to `ofnode_path'

Without CONFIG_OF_CONTROL there is no U-Boot device tree to copy the
nodes from. Return early in that case, with 0 like the stub for a build
without the library. The compiler then drops the rest of the function
and with it the ofnode calls.

Fixes: a2535243e011 ("lib: optee: migration optee_copy_fdt_nodes for OF_LIVE support")
Signed-off-by: Aristo Chen <aristo.chen@canonical.com>
---
No defconfig in the tree is affected: the 70 that enable CONFIG_OPTEE_LIB
all have CONFIG_OF_CONTROL.

Testing, with gcc 13.3:

- The eight Integrator defconfigs, which have no CONFIG_OF_CONTROL, with
  CONFIG_OPTEE_LIB=y added: the link fails without this patch and works
  with it.
- lib/optee/optee.o disassembles the same with and without this patch
  for those 70 defconfigs (the 51 with CONFIG_LTO compiled with
  -fno-lto).
- The patch passed CI on my fork.
- Not run on hardware.

 lib/optee/optee.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/lib/optee/optee.c b/lib/optee/optee.c
index c643fd8fea0..850dacf39ae 100644
--- a/lib/optee/optee.c
+++ b/lib/optee/optee.c
@@ -115,6 +115,10 @@ int optee_copy_fdt_nodes(void *new_blob)
 	int ret;
 	struct resource res;
 
+	/* without a U-Boot device tree there is nothing to copy */
+	if (!IS_ENABLED(CONFIG_OF_CONTROL))
+		return 0;
+
 	if (fdt_check_header(new_blob))
 		return -EINVAL;
 

base-commit: af98660d5964864feb70e7a7b5d963725e11c1fd
-- 
2.43.0

