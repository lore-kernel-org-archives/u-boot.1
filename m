Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C91F606A335
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 18:08:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=iU8gw67c;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256 header.s=zmail header.b=pAt2ta7+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 489B040763;
	Mon,  7 Dec 2026 18:08:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lTSp4D8Y_ffN; Mon,  7 Dec 2026 18:08:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1920840750
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796666930;
	b=HkD7cDloE0QoI5JV9KhW7FPXweb/eFQdYnkUGQeInF9dlA439eRD5IyiYZMUsMtlM9LP
	 Zqj64kxHXYAbco6cryi62VVVocKN+wcXYInW7pd6m+K3zRr7RSktDfnyRf6CM2Lr6nzDD
	 O7iHXPZvXlJRn22K24G62O2LAvcJgL2AhdAm45gXqrdpHgt/7OYd4OKS9Yd6YBnrUe6Um
	 QzGICH5XZBP/9CcttYl9mQiCloO2wn4UF2Li4BLB16UgjngM+UdFoowj8kyGCH+kKp1zY
	 zQ1yWuxf93KwroXkORMM8RUHOw2lX4JnEPzCOVWWNxvFJxyWl+1vkuKGmvDi1D/+yCA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796666930;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=sbgF7+Pns7F77tVPpxMJ37RO9bTDAekap75eVx9+MzQ=;
	b=qX9AtxBWTEDTN2Ha7dPp31IV3IHnP8ax9mnegTZGxf6NYnDtg64v6Zjzr6IOLa56BwV7
	 6jNTW3QmbpxIpJlZUarqo9AL0eAMWfXPuyAW0IYP4pOG+zgOTU/t70fgVBfAxh4wh7Bkg
	 vektJuIVokhLtPZ4MAFzJxzlZqpxueWjFq5W5s87scUVrP9velsh76X18sEZ2gUq3PtDK
	 1MnjDPWcxrM9DT5B28/DDWswsjBL/9CbARTdLhbExPH66eWm76J9GdIkZh5+GCEUkRe9b
	 NK/GXA3K0n69QQsT2XMJ4NaYR8TRBl+ZkCO98aqS8u7P3VCbAv0ThWC/bkjQP2QusxQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796666930;
	bh=sbgF7+Pns7F77tVPpxMJ37RO9bTDAekap75eVx9+MzQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iU8gw67c//58U+LB9VK+62i8+Q4Qs4wH/nOqk7x5BjQoPf3YJKETrSQvudIrEuw7H
	 4dvK0dvXOpHFM7//yPHlvmLlY9CsjZg8TKvSw8818EQUTYrPVWW5Er3FxzkwEyoEfZ
	 3kOrrPFOCCen37wqm9C2HWc307uglb0kGE7NtE0AHnaq1PW3aN3EtqxXRkek59oawK
	 vihrfSXU54HzXnZV/javSB/HU2FRmwRiD4+5FX2wm4fp0cJj7esXmP9CxGPL73m6aU
	 UTeW9k+hZMRawIri56fKRdDi368W/xoEj7XhoJZg43e/m6HLsQ2tka9itS4+Z0/qQL
	 B2ZfW4XeSf08Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1920840750;
	Mon,  7 Dec 2026 18:08:50 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id C951925C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:08:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B00F080BE5
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:08:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b-oE1HGQlt3h for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 18:08:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1212080998
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.182.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.182.15;
 helo=sender5-op-o15.zoho.com; envelope-from=me@ziyao.cc; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=ziyao.cc
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=ziyao.cc header.i=@ziyao.cc
 header.a=rsa-sha256 header.s=zmail header.b=pAt2ta7+
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com
 [165.173.182.15])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1212080998
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:08:42 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=pAt2ta7+G35sE+LExzqZZ6kM5I4vs+JeUTFurua/QEtANsk+PqmrCw2mWsuDuGH5/zWXax3NL9GPEQItGZ/o8DhOIuZzkNqZxRvlTmmoDlc5hrLalvxG6VRfJAAIzVhLOqF+k5t26/YLSw3paTKr/A+JcxLmveZlPna8ZHAJ3aM=;
 c=relaxed/relaxed; s=zmail; d=ziyao.cc; v=1;
 bh=sbgF7+Pns7F77tVPpxMJ37RO9bTDAekap75eVx9+MzQ=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796666914228463.60047896192486; 
 Mon, 7 Dec 2026 10:08:34 -0800 (PST)
From: Yao Zi <me@ziyao.cc>
To: Tom Rini <trini@konsulko.com>, Jiaxun Yang <jiaxun.yang@flygoat.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>,
 Simon Glass <sjg@chromium.org>
Subject: [PATCH v8 04/20] elf: Define LoongArch bits
Date: Mon,  7 Dec 2026 18:07:44 +0000
Message-ID: <20261207180800.860744-5-me@ziyao.cc>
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jiaxun Yang <jiaxun.yang@flygoat.com>

They all come from glibc's elf.h

Signed-off-by: Jiaxun Yang <jiaxun.yang@flygoat.com>
Signed-off-by: Yao Zi <me@ziyao.cc>
Reviewed-by: Heinrich Schuchardt <xypron.glpk@gmx.de>
Reviewed-by: Simon Glass <sjg@chromium.org>
---

No changes since v5

Changed since v4
- Add back the accidentally-removed EM_NUM

No changes since v3

Changed from v2
- Collect tags
- Drop a redundant blank line between /* Version */ comment and
  EM_LOONGARCH definition

Changed from v1
- Re-title to "elf: Define LoongArch bits" (with the semicolon)
- No function changes involved
---
 include/elf.h | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/include/elf.h b/include/elf.h
index b88e6cf4032b..23157f5d6b4c 100644
--- a/include/elf.h
+++ b/include/elf.h
@@ -225,7 +225,8 @@ typedef struct {
 #define EM_MN10300	89		/* Matsushita MN10200 */
 #define EM_MN10200	90		/* Matsushita MN10200 */
 #define EM_PJ		91		/* picoJava */
-#define EM_NUM		92		/* number of machine types */
+#define EM_LOONGARCH	258		/* LoongArch */
+#define EM_NUM		259
 
 /* Version */
 #define EV_NONE		0		/* Invalid */
@@ -705,6 +706,12 @@ unsigned long elf_hash(const unsigned char *name);
 #define R_RISCV_64		2
 #define R_RISCV_RELATIVE	3
 
+/* LoongArch Relocations */
+#define R_LARCH_NONE				0
+#define R_LARCH_32				1
+#define R_LARCH_64				2
+#define R_LARCH_RELATIVE			3
+
 #ifndef __ASSEMBLY__
 unsigned long bootelf_exec(ulong (*entry)(int, char * const[]),
 			   int argc, char *const argv[]);
-- 
2.56.0

