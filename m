Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E1F5606A32F
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 21:11:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QGN74r6z;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GYmfP38k
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8A401810DD;
	Wed, 16 Dec 2026 21:11:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vM5vZB3Oxg-v; Wed, 16 Dec 2026 21:11:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E23CB8107D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797455507;
	b=nnVLxEcp/bmypTAFjMfEUyZSa6mRHVzSu/+mhe3TUVUezCXEj4T3XmF1qGLN8AhRnNbV
	 c/f3d98g4SIX0RlNCv+u988FnIuouPtbwXXNCJOQUj0fzm4wP7ZN+GWqzUZTAREiFiMFs
	 QHYLt/KTsLpItN17TGsnVNpQjHa90Sfk3gDIKOf4d6avjTqVfDIubxZ6eV1Hin2iXcPHH
	 i9z0wAUsI0OiBSRbAAuFVS0esqIWUHhF7Xql1M4IcozsXFPfoHVtlMhDtSIM6HfiXX8HJ
	 apz9F/syVaUheN3hEoAa4G4ZPgt7KkwCmxrrJMYJXzErkhQkkvNQPx84Q+SfwV0gJ5w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797455507;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Virus-Scanned:X-Virus-Status:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=JBrUIVpjFnEbLuLFDf6vKIWdmrlTJId333BtJ+5lhog=;
	b=lUZn5VULU6VAo8eZLbg2PYWV2FsM1Gy5qAqYG6vvZDJrme6P87obKYOTmY+PxKuGS/Mm
	 7wn68H5drYfNtLM5OQx054cfmmvJYAU3DGCDYaluUN3aqKmIkdPx+n16IKWfL6xVilAeO
	 yOJiJDxeAw7v+2I4cJg6OAyDOErUZSn6VbhjbtD6U7674w9Roy2KOXKAk93oO6cJeykZa
	 OeGOi1d/46jqZdiNEdOIuOPAuZ+t1qDltqdI29mGK6bYTIPCecNFX0wuT/JQmBRk3Dpk7
	 43XTE2Fmp/JmasFpa7LSCPWx/L0u4Sc0ZyN0fzWK6cWg0M24M/sDEsIELPlnPd7s6IQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797455507;
	bh=JBrUIVpjFnEbLuLFDf6vKIWdmrlTJId333BtJ+5lhog=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=QGN74r6zddoEga/aoUpJiZywJ0sTum7ibMgYShs9/3FC2M2BCdMSgU8jxZWB13c8i
	 TUIoxWlVKK5b7WG9CU6sn7RLkEEklLKe5tfomv4DtWF+CCiUeQF2yH6dgHzmIgyree
	 GqyIiEifLLZxyp6ob2gpnqAAIrO5W+lNpCvMUx7B5BN+/YzylL5rvUbhDGvMBRRihI
	 krln2GxFBa+ym1IDYBJ3CR4TQIO9l2OIKdNZvOkMHTC+IgQWvGjR23Y/SALxbdshUq
	 7u1LbuOeuMZmAJVek5vkYUqk2Tld6M+CpKF850bkCkSm4ME4+KyMuDlapp1m4wvFKL
	 5a0gkXZ85qi0g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E23CB8107D;
	Wed, 16 Dec 2026 21:11:46 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 429D21BF
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 19:30:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2F4CB402E4
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 19:30:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id trIKUpEbimiC for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 19:30:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 420DB400D7
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=85.214.62.61
X-Comment: SPF check N/A for local connections - client-ip=85.214.62.61;
 helo=phobos.denx.de; envelope-from=rw@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; spf=fail smtp.mailfrom=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=GYmfP38k
Received: from phobos.denx.de (phobos.denx.de [85.214.62.61])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 420DB400D7
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 19:30:15 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 63E1E84119; Wed, 16 Dec 2026 20:30:13 +0100 (CET)
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 644B18056B
 for <u-boot@lists.denx.de>; Wed, 16 Dec 2026 20:30:06 +0100 (CET)
Authentication-Results: phobos.denx.de; dmarc=fail (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: phobos.denx.de; spf=pass smtp.mailfrom=rw@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7C66442E81;
 Wed, 16 Dec 2026 19:30:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A3DF1F00936;
 Wed, 16 Dec 2026 19:30:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797449404;
 bh=JBrUIVpjFnEbLuLFDf6vKIWdmrlTJId333BtJ+5lhog=;
 h=From:To:Cc:Subject:Date;
 b=GYmfP38kV5O9s0KDaUhKdgha36KtOYkEPQ3WB6l9Cvgk+ZC9YGk42ZtaHpWOhvAK8
 Jt38RK7Sgw0SBHDvOqbHyKe9mByJc5NDPaXS65IpchDnNRSuBxoBElYZDxiwiksP6F
 /8pv0fUrCG/awjmYzkhvpI5Woy9Qudu8TRYj+rcrDsLCCS7bg8/tfCju1CFsluaYeq
 oqYGF/LJPGXcG6xBqO9dLBeKI4rPQsnpChqXZjzXCK18yzmKRAlWXt8itTjIR1pfFG
 5nE6V6mpJ21XbJIc7ps5PLL27SRtiA7hVwyzdRlDRaGELxMep5lvu5zGRyWnSKmbHx
 uFyMy64E/fKNQ==
From: "Richard Weinberger (sigma star gmbh)" <rw@kernel.org>
To: u-boot@lists.denx.de
Cc: paul.henrys_ext@softathome.com, trini@konsulko.com,
 alpernebiyasak@gmail.com, sjg@chromium.org, upstream-uboot@sigma-star.at,
 Richard Weinberger <richard@nod.at>
Subject: [PATCH] binman: Allow RSA 3076 keys for pre-load signing
Date: Wed, 16 Dec 2026 20:29:55 +0100
Message-ID: <20261216192955.239456-1-rw@kernel.org>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-Mailman-Approved-At: Wed, 16 Dec 2026 21:11:45 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Richard Weinberger <richard@nod.at>

There is no reason to now allow it.
So, let's add it to the allow list.

Signed-off-by: Richard Weinberger <richard@nod.at>
---
 tools/binman/etype/pre_load.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/binman/etype/pre_load.py b/tools/binman/etype/pre_load.py
index 0d953cb258e..656e5519c02 100644
--- a/tools/binman/etype/pre_load.py
+++ b/tools/binman/etype/pre_load.py
@@ -24,6 +24,7 @@ PRE_LOAD_MAGIC = b'UBSH'
 RSAS = {
     'rsa1024': 1024 / 8,
     'rsa2048': 2048 / 8,
+    'rsa3072': 3072 / 8,
     'rsa4096': 4096 / 8
 }
 
-- 
2.55.0

