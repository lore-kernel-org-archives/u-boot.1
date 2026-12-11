Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C98B2606A681
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 15:52:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rnGURpDr;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=f+4CP7WO
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8170C40BFC;
	Fri, 11 Dec 2026 15:52:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7Oq0wEe90Dwc; Fri, 11 Dec 2026 15:52:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C9EA140BA7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797004329;
	b=DHLxy8LhhmxOJ6GHzOSGPWzpOR9NyOehIusLOvf6waf2/LM95v0t+NFnYI18flaLx9Sr
	 Lxu2x6tduQLGIIqj+qyrqr6DM/3YmtWPn98b7hKiSt1Kbs6pHJ95MRluGjjZ0wmEwUqr0
	 HsbZGyw7OiuRkRVcKIsYOq6S5G/agvHo8+yQmyc8jR14qL/BeNdqVgpajNcNYC28D+CGo
	 ypbDPWcvZYHMxURtTMjtwvwjk9+rnK3Yjfwnsi0lC1BVDz32ptgWSwWaOeEkx/bReEDHt
	 57Gl2n6zedt6EBGcIb0KBCVMLSBmAan4p6pBnhlaVOrsuomd1I8Hyv7UHJCWKsyRt/Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797004329;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Last-TLS-Session-Version:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=BNIO57pzEK1tRsWjSIDOlWw8ZbRtuCx/tqeyUDzEc5o=;
	b=L3Hkt1av/5VFFNLAQYcB29ICjOokOX9wMyI2CAxMmWIQhFhDGLwfPJg6rKQlduPAyA1d
	 4EycbR5PvnDeC33XasWdXcckFl6ul6zrLig+3dQfYYNL8LxOtkss4UtmMRlm6SGGNWGe5
	 L160jhXN3FEC85mGlY5kYpBnMR5ji7T6Gqpb1DxN1XPiuTlIus1OQa8zLS/VSDwt07Qi6
	 RC/7YSpS8zJ6aZ/NdsobCfhyEjU32Xh4y+hgvVkhBHdDDSoAMa0xkoqdLYY7H1yQKJ8Lp
	 F2vtyQN1iRwCtRqihW09FqYcDQsYKD2pfQxKykS47NJ0JbCODNgMBH+cg4i1uyO93ng==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797004328;
	bh=BNIO57pzEK1tRsWjSIDOlWw8ZbRtuCx/tqeyUDzEc5o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rnGURpDrMVqqBMj/qljdGtxw3nfNfk3Gnf3ICXfxPye3gDB1xcAdWtQqqTyM6mAxq
	 5B3/y9lH2GIqn89dgXuhSYqQL1wbnGbLsz6YyQ5OzczV23ZKL0Hhq0xNMLbAwJc3Lg
	 anCYrCYX7LAjFLfoKVn31qphAM8FJOuocsPU97ugNOm7XFQRNLUIHWlpzymE2y3446
	 g9SlH2LdCQXYdGK6qMgo5CvEpIxpX+32wZu0qkMx/MZVO29VFUz6sKPYya+3+mEsJO
	 ziQFOvG1wAFrcUNomLk5ZCPEdeV/fbNZ0QK41/4VTTGIqn/1xTelqbJqFcBecuJOHL
	 jL/+lo4k+qbRg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C9EA140BA7;
	Fri, 11 Dec 2026 15:52:08 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 97B11762
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 15:52:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7DA25406C5
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 15:52:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ITXxLIeYnxxo for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 15:52:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2F661406C2
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=185.246.84.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.bonnefille@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=f+4CP7WO
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2F661406C2
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 15:52:02 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id F07321A1A51;
 Fri, 11 Dec 2026 15:52:00 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id BFD7660223;
 Fri, 11 Dec 2026 15:52:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 0AA2311ED0B6A; Fri, 11 Dec 2026 16:51:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797004320; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=BNIO57pzEK1tRsWjSIDOlWw8ZbRtuCx/tqeyUDzEc5o=;
 b=f+4CP7WOLvl3aYQMpGf7rv2Nf+SCPVknKc7yiEwrzIHGc4CKORwxd0sKKFwLajxKyox/S6
 IB9uQ+3T6h72PS8mR1C9CEwP0wxyaXAqS8jlha3tNmhHKYId6D1431y4NCU+FrnwiBAjvh
 6ODsTNxYzI6BMBjQW0FzRaEZXArXIlWQHkVHb07Bzlb/ecjTB152YNQ4//5Kgpg/Bo+CYw
 oQlRd7eF09G44CsjnjPcJVdHqzcePqwpDlOAkg/VdOoxtXaxrakcdkdlmcpmT/WLNqWTSF
 nqBUrCtFvaLJZDHPg05WUKvuVa9ddO76OYmHY8QXBE+Jdthey+N/nI0dXbOrMQ==
From: Thomas Bonnefille <thomas.bonnefille@bootlin.com>
Date: Fri, 11 Dec 2026 16:51:53 +0100
Subject: [PATCH 1/3] binman: etype: xilinx-bootgen: fix host triplet
 parsing
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-zynq7000-signature-v1-1-bc41c11c41fa@bootlin.com>
References: <20261211-zynq7000-signature-v1-0-bc41c11c41fa@bootlin.com>
In-Reply-To: <20261211-zynq7000-signature-v1-0-bc41c11c41fa@bootlin.com>
To: u-boot@lists.u-boot-project.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Miqu=C3=A8l_Raynal?= <miquel.raynal@bootlin.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 Michal Simek <michal.simek@amd.com>, Tom Rini <trini@konsulko.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Thomas Bonnefille <thomas.bonnefille@bootlin.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1304;
 i=thomas.bonnefille@bootlin.com; h=from:subject:message-id;
 bh=1bB0tO8Zf7G+v7Lo0BCcABiB/MOZkmTdo/OZ/6aeb3s=;
 b=owGbwMvMwCV2Z+MHT+XNR6wYT6slMWTLyEjrrlNbuH+6asEfuXfscd43nkxaP7WX+6TtWZFSe
 /voaQ/ndpSyMIhxMciKKbJc8E8tEVh8wjglPWwizBxWJpAhDFycAjART25GhpUGqr0WJ1uYk5d+
 3rKJI/ygdpD6l+er78/3mbDDa59U2HNGhrWKelvfaOXpNDx8f+xhtt2bkPO3WLOYaoXfb076Pkd
 VixMA
X-Developer-Key: i=thomas.bonnefille@bootlin.com; a=openpgp;
 fpr=D04F657410A3C83364675691DCB1F04923B3C43A
X-Last-TLS-Session-Version: TLSv1.3
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

_ToElf() assumes `cc -dumpmachine` command will always return a 3 part
machine name but many cross-compiler can generate longer machine names.
However a common component is that the first part is always the name of
the architecture.
Recover the name of the architecture using the first part of an N part
machine name.

Signed-off-by: Thomas Bonnefille <thomas.bonnefille@bootlin.com>
---
 tools/binman/etype/xilinx_bootgen.py | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/tools/binman/etype/xilinx_bootgen.py b/tools/binman/etype/xilinx_bootgen.py
index 70a4b2e2429..3fe1eeea5d6 100644
--- a/tools/binman/etype/xilinx_bootgen.py
+++ b/tools/binman/etype/xilinx_bootgen.py
@@ -143,8 +143,9 @@ class Entry_xilinx_bootgen(Entry_section):
         gcc, args = tools.get_target_compile_tool('cc')
         args += ['-dumpmachine']
         stdout = command.output(gcc, *args)
-        # split target machine triplet (arch, vendor, os)
-        arch, _, _ = stdout.split('-')
+        # Split the target machine tuple and use the leading field as the
+        # architecture of the target.
+        arch = stdout.split('-')[0]
 
         spl_elf = elf.DecodeElf(tools.read_file(
             tools.get_input_filename('spl/u-boot-spl')), 0)

-- 
2.56.1

