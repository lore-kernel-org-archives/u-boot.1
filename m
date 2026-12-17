Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17CA4606A323
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:15:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rl+wrtzp;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wZHpgrN/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4E70341056;
	Thu, 17 Dec 2026 13:15:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iNHTDlJuASKE; Thu, 17 Dec 2026 13:15:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 26E5E4107E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797513344;
	b=CAuaEVcMsLFSuf1qUkQbAAmJnCjdAP8FjDVqcGDFoKJl0kk3C9uy1M7HfTnVag1m7m1t
	 Yy2gNra5ltQ6aRCkqncTfTMV7C5wxbb5Ov1DEi55nMHqU3tnky5HdjHYyZqjBlIffoMEg
	 pxMf+bPYU16dIq6JaBaWHi7YKilG5lsyI2uWeOSYbtTVlhXFvaU8qn6cdkrwA2fUdiHtA
	 rwzbdb2xaFvcx79b35s4O/v4OhcR54lHJbG2Q8hU+gnHYT9jb9SF1iAKyp6kvaUdDKIyW
	 gWlqDZ5kJZ/HKUTIDHWf20sxy6nl1lZKutuySAPKEMrxZKKShFmB1xJogRy+h5kDrRA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797513344;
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
	b=VM+xohEzDW3zWoKYtbGJL89nJPxpMgpR/phGXGt5anvzD2TrbkcMhNnMCHnWCkJAjMWp
	 AXJd7YgP/1/OiiRtjLSZV2JVuATI1Ro+/IYL5fdvQnC7yjAdsc3Xi7CAMXH0ya61VlfNe
	 wkI09EJLf6Q/DMNtp3e0VptHVIpyob0Ag3HooO3AQlVlWU5HaUNTBLT6t1zz3zgm2m1N7
	 FNEcfvuvNRWNfvl7MWQ/WU01WV1bmBuEx+Pz9PPiTq+ckNukNam8ozKJ/slHXB0r+DD8t
	 GCMtbZDPMwI6omDPT3qvvFhnOmuTV4ybZWqruKIyuJgONr4/KisB4GWZ7DyISdaXxdA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="wZHpgrN/";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797513344;
	bh=BNIO57pzEK1tRsWjSIDOlWw8ZbRtuCx/tqeyUDzEc5o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rl+wrtzpTAYb1wNl+I1nOZ8cwIDBD6Tr24rduDmoISPezY6JqEExciBohDWVNI7fS
	 hOvwaTIQWtwb/tkhoGn8IETq6wj1x7PUQs7Uc0olJZIcgXJ5lCTcFBb+wnDEsG5rqg
	 nYj+6J/LxxfuH2gnbjPo5e7vA/Jzg98NeNnbr19OOjPIQ6xJPwSYGY5ao0owW5oQSO
	 vNY9tpBDM8yzUcpObzccIw9IZE6TNSaN1WtMoV4t88iQGWEGIevl58C0mxiT9e3sq7
	 hJYA/92i6A58WHpPCLF05rYYP8KW41Iaa6WzgtgngCbXNXipfdxHw7ONdVKz2FTJpL
	 5VjGAuoCgyqLQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 26E5E4107E;
	Thu, 17 Dec 2026 13:15:44 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4BC39D3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 13:15:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3D8B641065
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 13:15:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NaOMfkmgO8zU for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 13:15:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BEA6741052
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=185.171.202.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.bonnefille@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com
 header.a=rsa-sha256 header.s=dkim header.b=wZHpgrN/
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id BEA6741052
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 13:15:38 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 4AEAFC072A5;
 Thu, 17 Dec 2026 13:15:53 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id B9D37604ED;
 Thu, 17 Dec 2026 13:15:35 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 2A389103C10EA; Thu, 17 Dec 2026 14:15:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797513335; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=BNIO57pzEK1tRsWjSIDOlWw8ZbRtuCx/tqeyUDzEc5o=;
 b=wZHpgrN/NxSKu1oDdF1gtXO+R0suGzMZ3YIAVr5XedwDDKOFlkPcIxdxdhzeXVw+T6Z3Mv
 pG4e808fLNPDJ95sY3aKtv0+Jv2YMw7ePsl9dLhRFnGtCgquSjyz0NoE7nmgXMibymDQf3
 6lskB2KXmwoPws0oUdeh5AVTbFQ0g9zJVtP3CxRoZH/7rsSR2vqTy6LT0UByWTAoYup2LP
 v2hbp3XHw8WY3KuduQdp6qbDa91RSLBaKMqaqIWegRSW7diOJbCcdw+JlvNp2SiMwV/MrB
 YMvK/cKJuahdkmF10qR5DlTPeuSqm1qlk7uUCNWWcleRr5jLuuFAdzOumemaFg==
From: Thomas Bonnefille <thomas.bonnefille@bootlin.com>
Date: Thu, 17 Dec 2026 14:15:13 +0100
Subject: [PATCH v2 1/4] binman: etype: xilinx-bootgen: fix host triplet parsing
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-zynq7000-signature-v2-1-1a6a1e1db0fc@bootlin.com>
References: <20261217-zynq7000-signature-v2-0-1a6a1e1db0fc@bootlin.com>
In-Reply-To: <20261217-zynq7000-signature-v2-0-1a6a1e1db0fc@bootlin.com>
To: u-boot@lists.u-boot-project.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Miqu=C3=A8l_Raynal?= <miquel.raynal@bootlin.com>, 
 =?utf-8?q?K=C3=B6ry_Maicent?= <kory.maincent@bootlin.com>, 
 =?utf-8?q?J=C3=A9r=C3=A9mie_Dautheribes?= <jeremie.dautheribes@bootlin.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 Michal Simek <michal.simek@amd.com>, Tom Rini <trini@konsulko.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Thomas Bonnefille <thomas.bonnefille@bootlin.com>, 
 Marek Vasut <marex@nabladev.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1304;
 i=thomas.bonnefille@bootlin.com; h=from:subject:message-id;
 bh=1bB0tO8Zf7G+v7Lo0BCcABiB/MOZkmTdo/OZ/6aeb3s=;
 b=kA0DAAoW3LHwSSOzxDoByyZiAGsj4G2jfcly7Ip0PW2yckQ5wrHbU4zGlIxeogRE1bNqcx5Ef
 Ih1BAAWCgAdFiEE0E9ldBCjyDNkZ1aR3LHwSSOzxDoFAmsj4G0ACgkQ3LHwSSOzxDojLwD9HTS9
 Z8bSwbH113qUZTw2Q39XtkX8Y6XEugP4GqTo26wBAPUtoUSzzNM+MuG/lVbpBG91aorVY6F4e1T
 aDAUEU80E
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

