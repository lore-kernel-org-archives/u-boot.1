Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15BE0606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 18:11:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SwrFi2ed;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256 header.s=zmail header.b=fO4xee67
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E2BA3408FA;
	Mon,  7 Dec 2026 18:11:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z9iQAXK9b6es; Mon,  7 Dec 2026 18:11:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AC6C0408ED
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796667071;
	b=KW3RTJLdj0qrpgHE8H7YC/m0HYJOPmVlLGLsX4igt3sK+hr5zVKRN3jUaYuCsO/aUFen
	 /hewuigpPE8B4Q8airwsrQJoJ6pQV+Zl2C88HqJMgNXgmfKtt29Rq2LqmlMNGmVpjNZwG
	 FzRMb8hgkB1D4UE03jsiMtrHMwJSLdnyfTLYxCubRmsCKxDRpw9nLk/XIv+HeDvtzkHim
	 lQCd93+8EPG83B2ZhKhy6/F+5NnHrQMWr9WHw1/2lHHVeW+d0zF3sC5P+aUH4rM7gwzKF
	 sEu2OBuEp3rRJA87UYb554B3s89tzbAc8kqGvxxD6dmdRivYG7P0iyRaoF33v5w+5iA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796667071;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=W7nwl1cs+5uqCq4QgkWddd4QRrYzMa9M65TZJjDsYBE=;
	b=iDKGve8HUFjl5AgU30gnFujYDpVmthRZfmQDOASEvpT3XW0zHgXcXWM/gv6CdMD521md
	 4v91i8xVEXCCiFc9KEK06WkMRwk8OcA4ebOwjgmRgzt/2Aj2WTw4Kcp6bKinvW3UgDHBS
	 rYw6xr5MLzQC8oyimzcrzd07UT9WTDTZDCNbeAEFVm25rHDKZrKmiYGvWNzWoTatJoGf9
	 t7nOib4PAHaFnuihllH4IqeCQRqQC5WaEbMoOCdS/JVcsZXxa9H7s4vFiG1XGDJIiMTxl
	 AxoPmJoOKqbHRNsdx15LTEixVoEOfn8jJucRna15ONzJNoZLq4+RUrTLY1xCWSZFS1g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796667071;
	bh=W7nwl1cs+5uqCq4QgkWddd4QRrYzMa9M65TZJjDsYBE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SwrFi2edeEfVat2yblPIOXchl6NKlT7uFOaPJhXTUOqDSpVs4TfTOyidZfX0I2jMH
	 guULrswwPl+42awQ8PF4blZ02WdcyvF1N2f+GsEmoUGUMS64qmEk50NHBr/YlKx/zv
	 g9msyPOiOcgUqbS5F+Fyun2TnIM6xV4AtFFbej6I4rgWJnq9XNqrDUfNJ/mnt8hvbc
	 znHICKwo84guz7PFAeif6byFgFui2TaN3tlb1x/4sRaYGofmy8+O5gt0nh7/wtjruV
	 BfQ4Dq+fLiQ9cdrg/tue082NznPxguX5HIZ25XAxrcFaMY+MffZJgKNNFD0O8Olnxm
	 8F8UYIMrMXfqg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AC6C0408ED;
	Mon,  7 Dec 2026 18:11:11 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2AC69B6C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:11:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1096B40085
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:11:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cRaMyLdcA5qJ for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 18:11:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4D96940012
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.182.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.182.15;
 helo=sender5-op-o15.zoho.com; envelope-from=me@ziyao.cc; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=ziyao.cc
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=ziyao.cc header.i=@ziyao.cc
 header.a=rsa-sha256 header.s=zmail header.b=fO4xee67
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com
 [165.173.182.15])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4D96940012
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:11:08 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=fO4xee67jxaZ1rYJTobQz+084artVA+3PNei7IrTdasmwy35hOTGuxAErOGc7sw9vdAlmyndOH85CsF7+JaFn4mDaXYy8i06mM0w20jXyQe0aeYsa20DBPwQmig5jCDe7KqV7x8upUfAte9cDp93zcpglUp63zw0V9HQkN/+p1E=;
 c=relaxed/relaxed; s=zmail; d=ziyao.cc; v=1;
 bh=W7nwl1cs+5uqCq4QgkWddd4QRrYzMa9M65TZJjDsYBE=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796667059303471.19467584110896; 
 Mon, 7 Dec 2026 10:10:59 -0800 (PST)
From: Yao Zi <me@ziyao.cc>
To: Tom Rini <trini@konsulko.com>, Jiaxun Yang <jiaxun.yang@flygoat.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>,
 Simon Glass <sjg@chromium.org>
Subject: [PATCH v8 19/20] MAINTAINERS: Add entry for LoongArch
Date: Mon,  7 Dec 2026 18:07:59 +0000
Message-ID: <20261207180800.860744-20-me@ziyao.cc>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207180800.860744-1-me@ziyao.cc>
References: <20261207180800.860744-1-me@ziyao.cc>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add an entry for LoongArch-specific code and documentation. Jiaxun and I
will maintain the LoongArch port.

Signed-off-by: Yao Zi <me@ziyao.cc>
Reviewed-by: Simon Glass <sjg@chromium.org>
---

New patch, no changes since v3
---
 MAINTAINERS | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 82a5384b69bd..324c0465acd3 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1171,6 +1171,17 @@ F:	lib/getopt.c
 F:	test/log/
 F:	test/py/tests/test_log.py
 
+LOONGARCH
+M:	Jiaxun Yang <jiaxun.yang@flygoat.com>
+M:	Yao Zi <me@ziyao.cc>
+S:	Maintained
+T:	git https://git.u-boot-project.org/u-boot/custodians/u-boot-loongarch.git
+F:	arch/loongarch
+F:	doc/arch/loongarch.rst
+F:	drivers/cpu/loongarch_cpu.c
+F:	drivers/timer/loongarch_timer.c
+N:	loongarch
+
 M680X0 ARCHITECTURE
 M:	Kuan-Wei Chiu <visitorckw@gmail.com>
 S:	Maintained
-- 
2.56.0

